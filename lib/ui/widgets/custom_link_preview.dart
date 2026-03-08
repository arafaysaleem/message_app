import 'package:any_link_preview/any_link_preview.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../helper/utils.dart';

class CustomLinkPreview extends StatefulWidget {
  final String previewPath;

  const CustomLinkPreview({super.key, required this.previewPath});

  @override
  _CustomLinkPreviewState createState() => _CustomLinkPreviewState();
}

class _CustomLinkPreviewState extends State<CustomLinkPreview> {
  late bool isFetched;

  @override
  void initState() {
    isFetched = false;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return isFetched
        ? InkWell(
          onTap: () {
            Utils.launchURL(widget.previewPath);
          },
          splashColor: Colors.grey[100],
          highlightColor: Colors.grey[100],
          child: AnyLinkPreview(
            link: widget.previewPath,
            displayDirection: UIDirection.uiDirectionHorizontal,
            showMultimedia: true,
            bodyMaxLines: 3,
            titleStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
            bodyStyle: const TextStyle(fontSize: 14),
          ),
        )
        : InkWell(
            child: buildPreviewReload(),
            onTap: () {
              setState(() {
                isFetched = true;
              });
            },
          );
  }

  List<Widget> buildPreviewImage(String image) {
    return [
      const SizedBox(height: 8),
      CachedNetworkImage(
        imageUrl: image,
        fit: BoxFit.contain,
      ),
    ];
  }

  Widget buildPreviewDescription(String description) {
    return Row(
      children: [
        Expanded(
          child: Text(
            description,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 12, letterSpacing: 0.2),
          ),
        ),
      ],
    );
  }

  Widget buildPreviewReload() {
    return Column(
      children: [
        Icon(Icons.refresh),
        SizedBox(height: 5),
        Text(
          "Tap to load preview",
        )
      ],
    );
  }

  Widget buildPreviewTitle(String title) {
    return Text(
      title,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontWeight: FontWeight.w500,
        fontFamily: 'Poppins',
      ),
    );
  }

  Widget buildPreviewIcon(String icon) {
    return Column(
      children: [
        Image.network(
          icon ?? "",
          fit: BoxFit.contain,
          width: 25,
          height: 25,
          errorBuilder: (context, error, stackTrace) {
            return const Icon(Icons.link);
          },
        ),
        SizedBox(height: 5),
        Container(
          margin: const EdgeInsets.only(left: 1),
          color: Colors.grey[400],
          height: 32,
          width: 2,
        )
      ],
    );
  }
}
