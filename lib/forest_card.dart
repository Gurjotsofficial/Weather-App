import 'package:flutter/material.dart';

class ForecastCard extends StatelessWidget {

  final String time;
  final IconData icon;
  final String temperature;

  const ForecastCard({
    super.key,
    required this.time,
    required this.icon,
    required this.temperature,
    });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
                    width: 180,
                    child: Card(
                      elevation: 10,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(30.0),
                        child: Column(
                          children: [
                            Text(
                              time,
                              style: TextStyle(
                                fontSize: 30,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
          
                            SizedBox(height: 8,),
                        
                            Icon(
                              icon,
                              size: 50,
                            ),
                        
                            Text(
                              temperature,
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w100,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
  }
}