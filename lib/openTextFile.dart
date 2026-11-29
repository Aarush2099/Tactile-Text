import 'package:material_ui/material_ui.dart';

class OpenFile extends StatefulWidget {
  const OpenFile({super.key});

  @override
  State<OpenFile> createState() => _OpenFileState();
}

class _OpenFileState extends State<OpenFile> {
  final nameController = TextEditingController();
  final TextController = TextEditingController();
  Map<String, String> nameAndText = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Give a Name to Text File"),
        centerTitle: true,
      ),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Flexible(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Flexible(
                    child: TextField(
                      controller: nameController,
                      decoration: InputDecoration(
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.black, width: 5),
                        ),
                        hintText: 'Enter File Name',
                      ),
                    ),
                  ),
                  Flexible(
                    child: TextField(
                      controller: TextController,
                      decoration: InputDecoration(
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.black, width: 5),
                        ),
                        hintText: 'Enter Text Data',
                      ),
                    ),
                  ),
                  Flexible(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        elevation: 20,
                        overlayColor: Colors.teal,
                      ),
                      child: Text('Save .txt File'),
                      onPressed: () {
                        nameAndText = {
                          nameController.text: TextController.text,
                        };
                        Navigator.pop(context, nameAndText);
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
