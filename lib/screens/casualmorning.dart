import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:video_player/video_player.dart';
import 'package:walkmate/color/app_color.dart';
import 'package:walkmate/controller/casual_morning_controller.dart';
import 'package:walkmate/screens/tabs.dart';
import 'package:walkmate/screens/video.dart';

class CasualMorning extends StatefulWidget {
  final String name;
  final int age;
  final double weight;
  final double height;

  const CasualMorning({
    super.key,
    required this.name,
    required this.age,
    required this.weight,
    required this.height,
  });

  @override
  State<CasualMorning> createState() => _CasualMorningState();
}

class _CasualMorningState extends State<CasualMorning> {
  late VideoPlayerController _videoController;

  @override
  void initState() {
    super.initState();
    _videoController =
        VideoPlayerController.asset('assets/videos/morningboy.mp4')
          ..initialize().then((_) {
            _videoController.setLooping(true);
            _videoController.play();
            setState(() {});
          });
  }

  @override
  void dispose() {
    _videoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CasualMorningController(
        name: widget.name,
        age: widget.age,
        weight: widget.weight,
        height: widget.height,
      )..calculateValues(),
      child: Consumer<CasualMorningController>(
        builder: (context, controller, child) {
          return Scaffold(
            backgroundColor: AppColor.third,
            body: SafeArea(
              child: Column(
                children: [
                  Expanded(
                    child: Stack(
                      children: [
                        _videoController.value.isInitialized
                            ? SizedBox.expand(
                                child: FittedBox(
                                  fit: BoxFit.cover,
                                  child: SizedBox(
                                    width: _videoController.value.size.width,
                                    height: _videoController.value.size.height,
                                    child: VideoPlayer(_videoController),
                                  ),
                                ),
                              )
                            : const Center(child: CircularProgressIndicator()),

                        Positioned(
                          top: 16,
                          left: 8,
                          child: GestureDetector(
                            onTap: () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => Tabs(
                                    name: widget.name,
                                    age: widget.age,
                                    weight: widget.weight,
                                    height: widget.height,
                                  ),
                                ),
                              );
                            },
                            child: const Icon(
                              Icons.arrow_back,
                              color: Colors.black,
                              size: 28,
                            ),
                          ),
                        ),

                        Positioned(
                          top: 16,
                          right: 12,
                          child: GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const VideoPage(),
                                ),
                              );
                            },
                            child: const Icon(
                              Icons.videocam,
                              color: Colors.black,
                              size: 28,
                            ),
                          ),
                        ),

                        Positioned(
                          left: 20,
                          top: MediaQuery.of(context).size.height * 0.25,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Icon(
                                    Icons.local_fire_department,
                                    color: Colors.orange,
                                    size: 28,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    "${controller.calories} \ncalories",
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.directions_walk,
                                    color: Colors.purple,
                                    size: 28,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    "${controller.steps} \nsteps",
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.nights_stay,
                                    color: Colors.lightBlue,
                                    size: 28,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    "${controller.hours} \nhours",
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        Positioned(
                          bottom: 30,
                          left: 20,
                          child: const Text(
                            "Morning Casual Walk",
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        ),

                        Positioned(
                          bottom: 20,
                          left: 12,
                          right: 12,
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.pink[100],
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.asset(
                                    'assets/images/morning.jpeg',
                                    width: 80,
                                    height: 80,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      "6:30 AM",
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const Text(
                                      "Morning Walk",
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      "${controller.steps} steps, ${controller.hours} hrs",
                                      style: const TextStyle(fontSize: 14),
                                    ),
                                  ],
                                ),
                                const Spacer(),
                                const Icon(Icons.directions_walk, size: 26),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
