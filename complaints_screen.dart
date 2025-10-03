import 'package:flutter/material.dart';

class ComplaintsScreen extends StatelessWidget {
  final TextEditingController messageController = TextEditingController();

  final List<Map<String,String>> messages = [
    {"from":"user","text":"المنتج مكسور"},
    {"from":"seller","text":"سوف نرسل بديلًا"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("الشكاوى والدعم")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: messages.length,
              itemBuilder: (context,index){
                var m = messages[index];
                return Align(
                  alignment: m['from']=='user'?Alignment.centerRight:Alignment.centerLeft,
                  child: Card(
                    color: m['from']=='user'?Colors.pink[100]:Colors.grey[300],
                    child: Padding(
                      padding: EdgeInsets.all(10),
                      child: Text(m['text']!),
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: EdgeInsets.all(10),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: messageController,
                    decoration: InputDecoration(hintText: "اكتب رسالتك"),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.send),
                  onPressed: (){
                    // أضف الرسالة هنا إلى Firebase لاحقًا
                    messageController.clear();
                  },
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}