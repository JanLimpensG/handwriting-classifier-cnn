import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:image_gallery_saver/image_gallery_saver.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:external_path/external_path.dart';
import 'package:external_path/external_path.dart';
import 'package:http/http.dart' as http;

class WordPreviewPage extends StatelessWidget {
  final Uint8List? signature;
  const WordPreviewPage({
    Key? key,
    required this.signature,
  }) : super (key : key);

  @override
  Widget build(BuildContext context) => Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        leading: const CloseButton(),
        title: const Text('Preview input'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () => storeSignature(context), 
            icon: const Icon(Icons.done),)
        ],
      ),
      body: Center(
        child: Image.memory(signature!),
      ),
  );
  
  Future storeSignature(BuildContext context) async {
    final status = await Permission.storage.status;
    if(!status.isGranted) {
      await Permission.storage.request();
    }

    final time = DateTime.now().toIso8601String().replaceAll('.', ':').replaceAll(':', '-');
    final name = 'word_$time';

    final result = await ImageGallerySaver.saveImage(signature!, name: name);
    final isSuccess = result['isSuccess'];
    var imagePath= await ExternalPath.getExternalStoragePublicDirectory(ExternalPath.DIRECTORY_PICTURES);

    if (isSuccess){
      var request = http.MultipartRequest('POST', Uri.parse("http://192.168.1.68/images/upload/"));
      request.files.add(
        await http.MultipartFile.fromPath(
          'file_uploaded',
          "$imagePath/$name.jpg"
        )
      );
    var res = await request.send();
    var response = await http.Response.fromStream(res);
    var arr = response.body.split('[');
    var result = arr[2].split(']');
    var long2 = double.parse(result[0]);
    print(long2);
    if(long2 >= 148 && long2 <= 165){
      print("Es user");
       return showDialog<void>(
    context: context,
    barrierDismissible: false, // user must tap button!
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text('SUCCESS'),
        content: SingleChildScrollView(
          child: ListBody(
            children: const <Widget>[
              Text('You have been authenticated correctly'),
              Text('Welcome'),
            ],
          ),
        ),
        actions: <Widget>[
          TextButton(
            child: const Text('Ok'),
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.pop(context);
            },
          ),
        ],
      );
    },
  );
      
    } else {
      print("No es user");
      return showDialog<void>(
    context: context,
    barrierDismissible: false, // user must tap button!
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text('ERROR'),
        content: SingleChildScrollView(
          child: ListBody(
            children: const <Widget>[
              Text('Your authentication word was not recognized'),
              Text('Try again'),
            ],
          ),
        ),
        actions: <Widget>[
          TextButton(
            child: const Text('Ok'),
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.pop(context);
            },
          ),
        ],
      );
    },
  );
    }
     /* var request = http.MultipartRequest(
       "POST", Uri.parse("http://192.168.1.68/images/upload/"));
        request.files.add(await http.MultipartFile.fromPath("media", imagePath+"/"+name+".jpg")); 
          //pass image path as a parameter. correct parameter_name should be passed to access image on server side
       final response = await request.send();*/
    }
  }
}