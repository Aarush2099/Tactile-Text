import 'azure_env.dart';

import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:http/http.dart' as http;

import 'package:material_ui/material_ui.dart';
import 'package:image_picker/image_picker.dart';

import 'azure_tts.dart';

class ocr with ChangeNotifier {}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String Binary = '';
  late TTSAzure _ttsazure;
  final TextEditingController _controller = TextEditingController();
  final String _lang = 'en-GB';
  // en-GB-HazelRUS (a standard voice) was retired by Azure in 2024.
  final String _shortName = 'en-GB-SoniaNeural';
  Map<String, String> headers = {
    'Ocp-Apim-Subscription-Key': AzureEnv.visionKey,
    'Content-Type': 'multipart/form-data',
  };

  var url = Uri.parse(AzureEnv.visionEndpoint);
  var req = http.MultipartRequest('POST', Uri.parse(AzureEnv.visionEndpoint));

  Future<Uint8List>? payload;
  File? _image;

  Future getImagefromcamera() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.camera);
    if (picked == null) return;
    final image = File(picked.path);
    await uploadImage(image.path, AzureEnv.visionEndpoint);

    setState(() {
      _image = image;
    });
  }

  Future getImagefromGallery() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked == null) return;
    final image = File(picked.path);
    await uploadImage(image.path, AzureEnv.visionEndpoint);

    setState(() {
      _image = image;
    });
  }

  @override
  void initState() {
    _ttsazure = TTSAzure(AzureEnv.ttsKey, AzureEnv.speechRegion);
    _controller.text = "Test";
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Flutter Image Picker Example")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Center(
            child: Text(
              "Image Picker Example in Flutter",
              style: TextStyle(fontSize: 20),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SizedBox(
              width: MediaQuery.of(context).size.width,
              height: 200.0,
              child: Center(
                child: _image == null
                    ? Text("No Image is picked")
                    : Image.file(_image!),
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: <Widget>[
              FloatingActionButton(
                onPressed: getImagefromcamera,
                tooltip: "pickImage",
                child: Icon(Icons.add_a_photo),
              ),
              FloatingActionButton(
                onPressed: getImagefromGallery,
                tooltip: "Pick Image",
                child: Icon(Icons.camera_alt),
              ),
            ],
          ),
        ],
      ),
    );
  }

  List brailles = [
    '⠀',
    '⠮',
    '⠐',
    '⠼',
    '⠫',
    '⠩',
    '⠯',
    '⠄',
    '⠷',
    '⠾',
    '⠡',
    '⠬',
    '⠠',
    '⠤',
    '⠨',
    '⠌',
    '⠴',
    '⠂',
    '⠆',
    '⠒',
    '⠲',
    '⠢',
    '⠖',
    '⠶',
    '⠦',
    '⠔',
    '⠱',
    '⠰',
    '⠣',
    '⠿',
    '⠜',
    '⠹',
    '⠈',
    '⠁',
    '⠃',
    '⠉',
    '⠙',
    '⠑',
    '⠋',
    '⠛',
    '⠓',
    '⠊',
    '⠚',
    '⠅',
    '⠇',
    '⠍',
    '⠝',
    '⠕',
    '⠏',
    '⠟',
    '⠗',
    '⠎',
    '⠞',
    '⠥',
    '⠧',
    '⠺',
    '⠭',
    '⠽',
    '⠵',
    '⠪',
    '⠳',
    '⠻',
    '⠘',
    '⠸',
  ];
  List asciicodes = [
    ' ',
    '!',
    '"',
    '#',
    '\$',
    '%',
    '&',
    '',
    '(',
    ')',
    '*',
    '+',
    ',',
    '-',
    '.',
    '/',
    '0',
    '1',
    '2',
    '3',
    '4',
    '5',
    '6',
    '7',
    '8',
    '9',
    ':',
    ';',
    '<',
    '=',
    '>',
    '?',
    '@',
    'a',
    'b',
    'c',
    'd',
    'e',
    'f',
    'g',
    'h',
    'i',
    'j',
    'k',
    'l',
    'm',
    'n',
    'o',
    'p',
    'q',
    'r',
    's',
    't',
    'u',
    'v',
    'w',
    'x',
    'y',
    'z',
    '[',
    '\\',
    ']',
    '^',
    '_',
  ];
  List dotcodes = [
    '',
    '2346',
    '5',
    '3456',
    '1246',
    '146',
    '12346',
    '3',
    '12356',
    '23456',
    '16',
    '346',
    '6',
    '36',
    '46',
    '34',
    '356',
    '2',
    '23',
    '25',
    '256',
    '26',
    '235',
    '2356',
    '236',
    '35',
    '156',
    '56',
    '126',
    '123456',
    '345',
    '1456',
    '4',
    '1',
    '12',
    '14',
    '145',
    '15',
    '124',
    '1245',
    '125',
    '24',
    '245',
    '13',
    '123',
    '134',
    '1345',
    '135',
    '1234',
    '12345',
    '1235',
    '234',
    '2345',
    '136',
    '1236',
    '2456',
    '1346',
    '13456',
    '1356',
    '246',
    '1256',
    '12456',
    '45',
    '456',
  ];

  Future<void> uploadImage(String filename, String url) async {
    var request = http.MultipartRequest('POST', Uri.parse(url));
    request.headers.addAll(headers);

    request.files.add(
      http.MultipartFile(
        'picture',
        File(filename).readAsBytes().asStream(),
        File(filename).lengthSync(),
        filename: filename.split("/").last,
      ),
    );
    var res = await request.send();
    final respStr = await res.stream.bytesToString();
    var myMap = jsonDecode(respStr);

    //myMap = Map.from(JASON);

    var userr = jsonDecode(respStr)['regions'];

    int len = userr.length;

    for (int i = 0; i < len; i++) {
      //print(userr[i].toString());

      //JASON[i] = userr[i].toString();
    }
    int j = 0;
    String tex = '';
    String myString = myMap.toString();
    RegExp exp = RegExp(r"text:(.+?(?=}))");
    Iterable<Match> texx = exp.allMatches(myString);
    print("allMatches : ${exp.allMatches(myString)}");
    for (int i = 0; i < myString.length; i++) {
      if (myString[i] == 't') {
        if (myString[i + 1] == 'e') {
          if (myString[i + 2] == 'x') {
            if (myString[i + 3] == 't') {
              if (myString[i + 4] == ':') {
                j = i + 5;
                while (myString[j] != '}') {
                  tex = tex + myString[j];
                  j++;
                }
              }
            }
          }
        }
      }
    }

    List WordsToSend = [];
    String wordstosend = '';
    for (Match m in texx) {
      String match = m[0]!;
      int idx = match.indexOf(':') + 1;

      WordsToSend.add(match.substring(idx).toString());
      wordstosend += (match.substring(idx).toString());
      _ttsazure.speak(wordstosend, _lang, _shortName);

      //print(match.substring(idx));
    }
    print(wordstosend);

    // ignore: unused_element
    void BinaryBraille(int indexofcodes) {
      String Sequence = dotcodes[indexofcodes].toString();
      Binary = '';

      if (Sequence.isEmpty) {
        //print(Binary);
      } else {
        try {
          for (int i = 0; i < 8; i++) {
            if (Sequence.contains(i.toString())) {
              Binary += '1';
            } else {
              Binary += '0';
            }
          }
          //print(Binary);
        } catch (e) {
          //print("Braille To Binary Error = $e");
        }
      }
    }

    void SendToDevice() {
      for (int i = 0; i < WordsToSend.length; i++) {
        String sendWord = WordsToSend[i].toString();
        //print(WordsToSend[i].toString());
        for (int j = 0; j < sendWord.length; j++) {
          try {
            // ignore: unused_local_variable
            int indexofcodes = asciicodes.indexOf(sendWord[j].toString());
            //print(brailles[indexofcodes].toString());
            //print(dotcodes[indexofcodes].toString());
            //BinaryBraille(indexofcodes);
          } catch (e) {
            print(e.toString());
          }

          //print(sendWord[j].toString());
          //
        }
      }
    }

    SendToDevice();
    //print(WordsToSend);
    // print('$match');
    //print(tex);
    //print('Howdy, ${user['regions'][1]['lines']}!');

    //print('Howdy, ${userr['lines']}!');
    //print(c);
    //JASON = (user['regions']['lines']);
    //print('We sent the verification link to ${user['email']}.');
  }
}
