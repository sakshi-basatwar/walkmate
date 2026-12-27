import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:video_player/video_player.dart';
import 'package:walkmate/color/app_color.dart';
import 'package:walkmate/controller/casual_evening_controller.dart';
import 'package:walkmate/screens/tabs.dart';

class CasualEvening extends StatefulWidget {
  final String name;
  final int age;
  final double weight;
  final double height;

  const CasualEvening({
    super.key,
    required this.name,
    required this.age,
    required this.weight,
    required this.height,
  });

  @override
  State<CasualEvening> createState() => _CasualEveningState();
}

class _CasualEveningState extends State<CasualEvening> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset('assets/videos/eveningboy.mp4')
      ..initialize().then((_) {
        _controller.setLooping(true);
        _controller.play();
        setState(() {});
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) {
        final provider = CasualEveningController(
          name: widget.name,
          age: widget.age,
          weight: widget.weight,
          height: widget.height,
        );
        provider.calculateValues();
        return provider;
      },
      child: Scaffold(
        backgroundColor: AppColor.third,
        body: SafeArea(
          child: Consumer<CasualEveningController>(
            builder: (context, ctrl, child) {
              return Column(
                children: [
                  Expanded(
                    child: Stack(
                      children: [
                        _controller.value.isInitialized
                            ? SizedBox.expand(
                                child: FittedBox(
                                  fit: BoxFit.cover,
                                  child: SizedBox(
                                    width: _controller.value.size.width,
                                    height: _controller.value.size.height,
                                    child: VideoPlayer(_controller),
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
                                    "${ctrl.calories} \ncalories",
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
                                    "${ctrl.steps} \nsteps",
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
                                    "${ctrl.hours} \nhours",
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
                          bottom: 170,
                          left: 20,
                          child: const Text(
                            "Evening Casual Walk",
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
                                    'assets/images/evening.jpeg',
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
                                      "6:30 PM",
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const Text(
                                      " Walk",
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      "${ctrl.steps} steps, ${ctrl.hours} hrs",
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
              );
            },
          ),
        ),
      ),
    );
  }
}
