import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:permission_handler/permission_handler.dart';

class UserChatPage extends StatefulWidget {
  final String contactName;
  final String contactImage;

  const UserChatPage({
    super.key,
    this.contactName = "Contractor Name",
    this.contactImage = "assets/userprofile.jpeg",
  });

  @override
  State<UserChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<UserChatPage> {
  final List<Map<String, dynamic>> messages = [
    {
      'text': 'Hello! I need help with landscaping.',
      'sent': false,
      'time': '10:00 AM',
    },
    {'text': 'Sure! I can assist you.', 'sent': true, 'time': '10:01 AM'},
    {'text': 'When can we start?', 'sent': false, 'time': '10:02 AM'},
  ];

  final TextEditingController _messageController = TextEditingController();

  final ImagePicker _picker = ImagePicker();

  FlutterSoundRecorder? _recorder;
  bool _isRecording = false;

  @override
  void initState() {
    super.initState();
    _recorder = FlutterSoundRecorder();
    _openRecorder();
  }

  Future<void> _openRecorder() async {
    await _recorder!.openRecorder();
    await Permission.microphone.request();
  }

  @override
  void dispose() {
    _messageController.dispose();
    _recorder!.closeRecorder();
    _recorder = null;
    super.dispose();
  }

  void _sendMessage({String? text}) {
    final msgText = text ?? _messageController.text.trim();
    if (msgText.isEmpty) return;

    setState(() {
      messages.add({'text': msgText, 'sent': true, 'time': 'Now'});
      _messageController.clear();
    });
  }

  Future<void> _pickImage() async {
    final XFile? pickedFile = await _picker.pickImage(
      source: ImageSource.gallery,
    );
    if (pickedFile != null) {
      _sendMessage(text: "📷 Image: ${pickedFile.name}");
    }
  }

  Future<void> _pickAttachment() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles();
    if (result != null) {
      _sendMessage(text: "📎 File: ${result.files.single.name}");
    }
  }

  Future<void> _recordVoice() async {
    if (_isRecording) {
      final path = await _recorder!.stopRecorder();
      setState(() => _isRecording = false);
      if (path != null) _sendMessage(text: "🎤 Voice Message: $path");
    } else {
      await _recorder!.startRecorder(toFile: 'audio${DateTime.now()}.aac');
      setState(() => _isRecording = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final double fontSize = MediaQuery.of(context).size.width > 380 ? 18 : 16;
    final double smallFontSize = MediaQuery.of(context).size.width > 380
        ? 12
        : 10;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.green.shade600,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            CircleAvatar(
              backgroundImage: NetworkImage(widget.contactImage),
              radius: 18,
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                widget.contactName,
                style: const TextStyle(fontSize: 18),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Chat Messages
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: messages.length,
                itemBuilder: (context, index) {
                  final msg = messages[index];
                  return Align(
                    alignment: msg['sent']
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      constraints: BoxConstraints(
                        maxWidth: MediaQuery.of(context).size.width * 0.74,
                      ),
                      decoration: BoxDecoration(
                        color: msg['sent']
                            ? Colors.green.shade300
                            : Colors.grey.shade100,
                        borderRadius: BorderRadius.only(
                          topLeft: const Radius.circular(14),
                          topRight: const Radius.circular(14),
                          bottomLeft: Radius.circular(msg['sent'] ? 14 : 0),
                          bottomRight: Radius.circular(msg['sent'] ? 0 : 14),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 2,
                            offset: const Offset(1, 1),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            msg['text'],
                            style: TextStyle(
                              color: Colors.black87,
                              fontSize: fontSize,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            msg['time'],
                            style: TextStyle(
                              color: Colors.black45,
                              fontSize: smallFontSize,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            // Input Area
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              color: Colors.green.shade50,
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.image_outlined, color: Colors.green),
                    onPressed: _pickImage,
                  ),
                  IconButton(
                    icon: const Icon(Icons.attach_file, color: Colors.green),
                    onPressed: _pickAttachment,
                  ),
                  IconButton(
                    icon: Icon(
                      _isRecording ? Icons.stop : Icons.mic_none,
                      color: Colors.green,
                    ),
                    onPressed: _recordVoice,
                  ),
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      style: TextStyle(fontSize: fontSize),
                      decoration: InputDecoration(
                        hintText: 'Type a message...',
                        hintStyle: TextStyle(fontSize: fontSize - 1),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 9,
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(25),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: _sendMessage,
                    child: CircleAvatar(
                      backgroundColor: Colors.green.shade600,
                      child: const Icon(Icons.send, color: Colors.white),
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
