import 'package:flutter/material.dart';
import 'package:palette_generator/palette_generator.dart' show PaletteGenerator;
import 'package:spotify_ui/domain/ui_helper.dart';

class MyCompactMusicPlayerWidget extends StatefulWidget {
  String songTitle;
  String albumTitle;
  String thumbnailPath;
  bool isBluetooth;
  String bluetoothName;
  double mHeight;
  Color bgColor;

  MyCompactMusicPlayerWidget({
    required this.albumTitle,
    required this.songTitle,
    this.isBluetooth = false,
    this.bluetoothName = "",
    this.mHeight = 65,
    required this.bgColor,
    required this.thumbnailPath,
  });

  @override
  State<MyCompactMusicPlayerWidget> createState() =>
      _MyCompactMusicPlayerWidgetState();
}

class _MyCompactMusicPlayerWidgetState
    extends State<MyCompactMusicPlayerWidget> {
  PaletteGenerator? paletteGenerator;

  @override
  void initState() {
    super.initState();
    initializeColorPalette();
  }

  initializeColorPalette() async {
    paletteGenerator = await getColorPalette(widget.thumbnailPath);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10),
      height: widget.mHeight,

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(11),
        color: paletteGenerator != null
            ? paletteGenerator!.dominantColor!.color.withOpacity(0.4)
            : widget.bgColor,
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 8.0, right: 8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 8.0, left: 4.0),
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(11),
                      image: DecorationImage(
                        image: AssetImage(widget.thumbnailPath),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 14, width: 10),

                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            widget.songTitle,
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),

                          Expanded(
                            child: Text(
                              " |${widget.albumTitle}",
                              style: TextStyle(
                                color: Colors.grey,

                                fontSize: 10,
                                overflow: TextOverflow.fade,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 5),

                      widget.isBluetooth
                          ? Row(
                              children: [
                                Icon(
                                  Icons.bluetooth,
                                  color: Color(0XFF17B54E),
                                  size: 14,
                                ),
                                SizedBox(width: 2),
                                Text(
                                  widget.bluetoothName,
                                  style: TextStyle(
                                    color: Color(0XFF17B54E),
                                    fontSize: 12,
                                    fontWeight: FontWeight.normal,
                                  ),
                                ),
                              ],
                            )
                          : Container(),
                    ],
                  ),
                ),

                Icon(
                  widget.isBluetooth ? Icons.bluetooth : Icons.devices,
                  color: Colors.green,
                  size: 20,
                ),

                Icon(Icons.pause, color: Colors.white, size: 20),
              ],
            ),
            SizedBox(height: 10),

            LinearProgressIndicator(
              value: 0.5,
              valueColor: AlwaysStoppedAnimation<Color>(
                paletteGenerator != null
                    ? paletteGenerator!.colors.toList()[1]
                    : Colors.grey,
              ),
              backgroundColor: Colors.white.withOpacity(0.5),
              borderRadius: BorderRadius.circular(11),
            ),
          ],
        ),
      ),
    );
  }
}
