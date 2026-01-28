import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Image.network(
            'https://img.freepik.com/free-photo/summer-daisy-beauty-petal-close-up-purple-outdoors-generative-ai_188544-8633.jpg',
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return loadingProgress.expectedTotalBytes != null
                  ? Center(
                    child: CircularProgressIndicator(
                      value:
                          loadingProgress.cumulativeBytesLoaded /
                          loadingProgress.cumulativeBytesLoaded,
                    ),
                  )
                  : child;
            },
            errorBuilder:
                (context, error, stackTrace) =>
                    Text(error.toString(), style: TextStyle(color: Colors.red)),
            opacity: AlwaysStoppedAnimation(0.7),
          ),

          Image.asset('assets/images/pic.jpg', width: 130),
          CircleAvatar(
            radius: 40,
            backgroundImage: AssetImage('assets/images/pic.jpg'),
            backgroundColor: Colors.yellow[200],
            child: Text('Marwa'),
          ),
          SvgPicture.network(
            'https://raw.githubusercontent.com/dnfield/flutter_svg/7d374d7107561cbd906d7c0ca26fef02cc01e7c8/example/assets/flutter_logo.svg?sanitize=true',
          ),
        ],
      ),
    );
  }
}
