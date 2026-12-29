import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../../core/widgets/demo_card.dart';

class MediaScreen extends StatefulWidget {
  const MediaScreen({super.key});

  @override
  State<MediaScreen> createState() => _MediaScreenState();
}

class _MediaScreenState extends State<MediaScreen> {
  static const _url = 'https://picsum.photos/240/120';

  ui.Image? _image;
  Uint8List? _bytes;

  @override
  void initState() {
    super.initState();
    _createImage();
  }

  /// Draws a small image in memory, so no file is read or written.
  Future<void> _createImage() async {
    final recorder = ui.PictureRecorder();
    Canvas(
      recorder,
    ).drawCircle(const Offset(40, 40), 40, Paint()..color = Colors.indigo);
    final picture = recorder.endRecording();
    final image = await picture.toImage(80, 80);
    picture.dispose();
    final data = await image.toByteData(format: ui.ImageByteFormat.png);

    if (!mounted) {
      image.dispose();
      return;
    }
    setState(() {
      _image = image;
      _bytes = data?.buffer.asUint8List();
    });
  }

  @override
  void dispose() {
    _image?.dispose();
    super.dispose();
  }

  Widget _error(BuildContext context, Object error, StackTrace? stack) =>
      const Icon(Icons.broken_image, size: 48);

  @override
  Widget build(BuildContext context) {
    final bytes = _bytes;
    const loading = CircularProgressIndicator();

    return Scaffold(
      appBar: AppBar(title: const Text('Image & Media')),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          DemoCard(
            title: 'Image.asset',
            use:
                'Image bundled with the app. Shows a broken icon until you '
                'add assets/images/sample.webp.',
            interview: 'Declare assets in pubspec.yaml.',
            child: Image.asset(
              'assets/images/sample.webp',
              height: 100,
              errorBuilder: _error,
            ),
          ),
          DemoCard(
            title: 'Image.network',
            use: 'Load an image from a URL.',
            interview: 'Handle failures with errorBuilder.',
            child: Image.network(_url, height: 120, errorBuilder: _error),
          ),
          const DemoCard(
            title: 'Image.file',
            use: 'Show a file on the device, for example a picked photo.',
            interview: 'It needs dart:io and is not supported on web.',
            child: SelectableText('Image.file(File(pickedPath))'),
          ),
          DemoCard(
            title: 'Image.memory',
            use: 'Show image bytes held in memory.',
            interview: 'Useful for bytes from an API or a database.',
            child: bytes == null ? loading : Image.memory(bytes),
          ),
          DemoCard(
            title: 'RawImage',
            use: 'Paint an already decoded dart:ui Image.',
            interview: 'Dispose a dart:ui Image you create.',
            child: _image == null ? loading : RawImage(image: _image),
          ),
          DemoCard(
            title: 'FadeInImage',
            use: 'Fade from a placeholder to the loaded image.',
            interview: 'The placeholder should be local and small.',
            child: bytes == null
                ? loading
                : FadeInImage(
                    placeholder: MemoryImage(bytes),
                    image: const NetworkImage('$_url?grayscale'),
                    height: 120,
                    imageErrorBuilder: _error,
                  ),
          ),
          const DemoCard(
            title: 'Icon & IconTheme',
            use: 'IconTheme styles all icons below it.',
            interview: 'Set semanticLabel on meaningful icons.',
            child: IconTheme(
              data: IconThemeData(color: Colors.teal, size: 36),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [Icon(Icons.home), Icon(Icons.star)],
              ),
            ),
          ),
          const DemoCard(
            title: 'CircleAvatar',
            use: 'Profile picture or initials.',
            interview: 'backgroundImage takes an ImageProvider.',
            child: CircleAvatar(radius: 30, child: Text('CR')),
          ),
          const DemoCard(
            title: 'FlutterLogo',
            use: 'Handy placeholder while designing.',
            interview: 'It is drawn by code, so no asset is needed.',
            child: FlutterLogo(size: 72),
          ),
          const DemoCard(
            title: 'VideoPlayer (video_player package)',
            use: 'Play video using VideoPlayerController.',
            interview: 'Call initialize() before showing, and dispose() after.',
            child: Icon(Icons.play_circle, size: 56),
          ),
          const DemoCard(
            title: 'CameraPreview (camera package)',
            use: 'Show the live camera feed using CameraController.',
            interview: 'Needs permission and lifecycle handling.',
            child: Icon(Icons.photo_camera, size: 56),
          ),
        ],
      ),
    );
  }
}
