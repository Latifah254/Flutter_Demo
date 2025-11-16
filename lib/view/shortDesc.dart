import 'package:flutter/material.dart';

class ShortenedDescriptionWidget extends StatefulWidget {
  final String description;
  final int characterLimit; // Batas karakter 

  const ShortenedDescriptionWidget({
    Key? key,
    required this.description,
    this.characterLimit = 50, // 
  }) : super(key: key);

  @override
  _ShortenedDescriptionWidgetState createState() => _ShortenedDescriptionWidgetState();
}

class _ShortenedDescriptionWidgetState extends State<ShortenedDescriptionWidget> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final bool isLongDescription = widget.description.length > widget.characterLimit;

    String displayedText;
    if (_isExpanded || !isLongDescription) {
      displayedText = widget.description;
    } else {
      displayedText = widget.description.substring(0, widget.characterLimit) + '...';
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        Text(
          displayedText,
          style: const TextStyle(fontSize: 14.0, color: Colors.black87),
          textAlign: TextAlign.center,
        ),
        
        if (isLongDescription)
          GestureDetector(
            onTap: () {
              setState(() {
                _isExpanded = !_isExpanded;
              });
            },
            child: Padding(
              padding: const EdgeInsets.only(top: 4.0),
              child: Text(
                _isExpanded ? 'Read Less' : 'Read More',
                style: TextStyle(
                  color: Theme.of(context).primaryColor, 
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
      ],
    );
  }
}