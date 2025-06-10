import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:tic_tac_toe/pages/login_page.dart';
import 'package:tic_tac_toe/pages/offline_board.dart';
import 'package:tic_tac_toe/pages/profile_page.dart';
import 'package:tic_tac_toe/services/provider.dart';
import 'package:tic_tac_toe/services/sound_service.dart';
import 'package:tic_tac_toe/widgets/logo.dart';
import 'package:tic_tac_toe/widgets/btn.dart';

class StartPage extends StatefulWidget {
  const StartPage({super.key});

  @override
  State<StartPage> createState() => _StartPageState();
}

class _StartPageState extends State<StartPage> {
  final soundService = locator<SoundService>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    // SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky, overlays: []);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
          child: Stack(
            children: [
              Positioned.fill(
                child: Image.asset(
                  "assets/background/xo.gif",
                  fit: BoxFit.cover, // Covers the entire screen
                ),
              ),
              Positioned.fill(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 7, sigmaY: 7), // Adjust blur strength
                  child: Container(
                    color: Colors.black.withValues(alpha: 0.2), // Adjust opacity here
                  ),
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.max,
                children: <Widget>[
                  Flexible(
                    flex: 1,
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Text(
                          "Tic Tac Toe",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 65,
                            fontWeight: FontWeight.w700,
                            fontFamily: 'DancingScript',
                          ),
                        ),
                        Logo(),
                      ],
                    ),
                  ),
                  Flexible(
                    flex: 1,
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Btn(
                          onTap: () {
                            // boardService.gameMode$.add(GameMode.Solo);
                            soundService.playSound('click');
          
                            Navigator.push(
                              context,
                              CupertinoPageRoute(builder: (context) => LoginPage())
                            );
                          },
                          height: 40,
                          width: 250,
                          borderRadius: 250,
                          color: Colors.white.withValues(alpha: 0.9),
                          child: Text(
                            "online".toUpperCase(),
                            style: TextStyle(
                              color: Colors.black.withOpacity(.8),
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        SizedBox(
                          height: MediaQuery.of(context).size.height*0.038,
                        ),
                        Btn(
                          onTap: () {
                            // boardService.gameMode$.add(GameMode.Multi);
                            soundService.playSound('click');
                            Navigator.push(
                              context,
                              CupertinoPageRoute(
                                builder: (context) => OfflineBoard(),
                              ),
                            );
                          },
                          color: Colors.white.withValues(alpha: 0.9),
                          height: 40,
                          width: 250,
                          borderRadius: 250,
                          child: Text(
                            "offline".toUpperCase(),
                            style: TextStyle(
                              color: Colors.black.withOpacity(.8),
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        SizedBox(height: MediaQuery.of(context).size.height*0.078,),
                        Btn(
                          onTap: () {
                            soundService.playSound('click');
                            Navigator.push(
                              context,
                              CupertinoPageRoute(
                                fullscreenDialog: true,
                                builder: (context) => ProfilePage(),
                              ),
                            );
                          },
                          color: Colors.white,
                          height: 50,
                          width: 200,
                          borderRadius: 200,
                          child: Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.person),
                                SizedBox(width: 8), // Small gap between icon and text
                                Expanded(
                                  child: Text(
                                    "UserNameOverflowTest",
                                    style: TextStyle(fontFamily: 'Poppins'),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
  }
}
