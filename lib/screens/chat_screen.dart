import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

final _firestore = FirebaseFirestore.instance;
late User signedInUser;

class ChatScreen extends StatefulWidget {
  static String screenRoutes = 'Chat_screen';

  const ChatScreen({Key? key}) : super(key: key);

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final massageTextController = TextEditingController();
  final _auth = FirebaseAuth.instance;
  String? massageText;

  @override
  void initState() {
    super.initState();
    getCurrentUser();
  }

  void getCurrentUser() {
    try {
      final user = _auth.currentUser;
      if (user != null) {
        signedInUser = user;
        print(signedInUser.email);
      }
    } catch (e) {
      print(e);
    }
  }

  void getMassages() async {
    final massages = await _firestore.collectionGroup('massages').get();
    for (var massage in massages.docs) {
      print(massage.data());
    }
  }

  // void massageStreams() async {
  //   await for (var snapshot
  //       in _firestore.collectionGroup('massages').snapshots()) {
  //     for (var massage in snapshot.docs) {
  //       print(massage.data());
  //     }
  //   }
  //   ;
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.yellow.shade900,
        title: Row(
          children: [
            Image.asset(
              "images/logo.png",
              height: 25,
            ),
            SizedBox(
              width: 10,
            ),
            Text("Massage Me")
          ],
        ),
        actions: [
          IconButton(
              onPressed: () {
                _auth.signOut();
                Navigator.pop(context);
              },
              icon: const Icon(Icons.close)),
        ],
      ),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const MassageStreamBuilder(),
            Container(
              decoration: BoxDecoration(
                  border: Border(
                top: BorderSide(color: Colors.orange, width: 2),
              )),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: TextField(
                      controller: massageTextController,
                      onChanged: (value) {
                        massageText = value;
                      },
                      decoration: InputDecoration(
                          contentPadding: EdgeInsets.symmetric(
                            vertical: 10,
                            horizontal: 20,
                          ),
                          hintText: "Write Your Massage",
                          border: InputBorder.none),
                    ),
                  ),
                  TextButton(
                      onPressed: () {
                        massageTextController.clear();
                        _firestore.collection('massages').add({
                          'text': massageText,
                          'sender': signedInUser.email,
                          'time': FieldValue.serverTimestamp()
                        });
                      },
                      child: Text(
                        "Send",
                        style: TextStyle(
                            color: Colors.blue[800],
                            fontWeight: FontWeight.bold,
                            fontSize: 18),
                      ))
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MassageStreamBuilder extends StatelessWidget {
  const MassageStreamBuilder({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      stream:
          _firestore.collectionGroup('massages').orderBy('time').snapshots(),
      builder: (context, snapshot) {
        List<MassageLine> massageWidgets = [];
        if (!snapshot.hasData) {
          return Container();
        }
        final massages = snapshot.data!.docs.reversed;
        for (var massage in massages) {
          final massgageText = massage.get('text');
          final massgageSender = massage.get('sender');
          final currentUser = signedInUser.email;

          final massgageWidget = MassageLine(
            sender: massgageSender,
            text: massgageText,
            isMe: currentUser == massgageSender,
          );
          massageWidgets.add(massgageWidget);
        }
        return Expanded(
          child: ListView(
            reverse: true,
            padding: EdgeInsets.symmetric(vertical: 20, horizontal: 10),
            children: massageWidgets,
          ),
        );
      },
    );
  }
}

class MassageLine extends StatelessWidget {
  final String? sender;
  final String? text;
  final bool isMe;

  const MassageLine({Key? key, this.sender, this.text, required this.isMe})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        crossAxisAlignment:
            isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Text(
            '$sender',
            style: TextStyle(
              fontSize: 12,
              color: Colors.yellow[900],
            ),
          ),
          Material(
              elevation: 5,
              borderRadius: isMe
                  ? BorderRadius.only(
                      topLeft: Radius.circular(30),
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30),
                    )
                  : BorderRadius.only(
                      topRight: Radius.circular(30),
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30),
                    ),
              color: isMe ? Colors.blue[800] : Colors.white,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Text('$text',
                    style: isMe
                        ? TextStyle(fontSize: 15, color: Colors.white)
                        : TextStyle(fontSize: 15, color: Colors.black45)),
              )),
        ],
      ),
    );
  }
}
