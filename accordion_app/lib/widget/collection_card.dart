// import 'package:flutter/material.dart';

// class CollectionCard extends StatelessWidget {

//   final String title;
//   final List images;
//   final bool isExpanded;
//   final VoidCallback onTap;

//   const CollectionCard({
//     super.key,
//     required this.title,
//     required this.images,
//     required this.isExpanded,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {

//     // Show only 3 images in horizontal preview
//     int previewCount = images.length > 3 ? 3 : images.length;
//     int extraCount = images.length - previewCount;

//     return AnimatedContainer(
//       duration: const Duration(milliseconds: 300),
//       margin: const EdgeInsets.only(bottom: 14),

//       child: Card(
//         elevation: 5,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(18),
//         ),

//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [

//             // ================= HEADER =================

//             ListTile(
//               title: Text(
//                 title,
//                 style: const TextStyle(
//                     fontWeight: FontWeight.bold,
//                     fontSize: 18),
//               ),

//               trailing: Icon(
//                 isExpanded
//                     ? Icons.keyboard_arrow_up
//                     : Icons.keyboard_arrow_down,
//                 size: 28,
//               ),

//               onTap: onTap,
//             ),

//             // ================= HORIZONTAL IMAGES =================

//             SizedBox(
//               height: 95,

//               child: ListView.builder(
//                 scrollDirection: Axis.horizontal,
//                 padding: const EdgeInsets.symmetric(horizontal: 12),
//                 itemCount: previewCount,

//                 itemBuilder: (context, index) {

//                   bool showOverlay =
//                       index == previewCount - 1 && extraCount > 0;

//                   return Stack(
//                     children: [

//                       Container(
//                         width: 85,
//                         margin: const EdgeInsets.only(right: 10),

//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(14),
//                           image: DecorationImage(
//                             image: NetworkImage(images[index]),
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       ),

//                       // +N Overlay
//                       if (showOverlay)
//                         Container(
//                           width: 85,
//                           margin: const EdgeInsets.only(right: 10),

//                           decoration: BoxDecoration(
//                             color: Colors.black.withOpacity(0.6),
//                             borderRadius: BorderRadius.circular(14),
//                           ),

//                           child: Center(
//                             child: Text(
//                               "+$extraCount",
//                               style: const TextStyle(
//                                   color: Colors.white,
//                                   fontSize: 22,
//                                   fontWeight: FontWeight.bold),
//                             ),
//                           ),
//                         ),
//                     ],
//                   );
//                 },
//               ),
//             ),

//             // ================= EXPANDED VERTICAL IMAGES =================

//             AnimatedCrossFade(

//               duration: const Duration(milliseconds: 300),

//               crossFadeState: isExpanded
//                   ? CrossFadeState.showSecond
//                   : CrossFadeState.showFirst,

//               firstChild: const SizedBox(),

//               secondChild: Column(
//                 children: images.map((img) {

//                   return Padding(
//                     padding: const EdgeInsets.all(10),

//                     child: ClipRRect(
//                       borderRadius: BorderRadius.circular(14),

//                       child: Image.network(
//                         img,
//                         height: 180,
//                         width: double.infinity,
//                         fit: BoxFit.cover,
//                       ),
//                     ),
//                   );
//                 }).toList(),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class CollectionCard extends StatelessWidget {

  final String title;
  final List images;
  final bool isExpanded;
  final VoidCallback onTap;

  const CollectionCard({
    super.key,
    required this.title,
    required this.images,
    required this.isExpanded,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    final double screenWidth = MediaQuery.of(context).size.width;

    int previewCount = images.length > 3 ? 3 : images.length;
    int extraCount = images.length - previewCount;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 350),
      margin: const EdgeInsets.only(bottom: 16),

      child: Card(
        color: Colors.grey.shade50,
        elevation: 6,

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ================= HEADER =================

            ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 18),

              title: Text(
                title,
                style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600),
              ),

              trailing: Icon(
                isExpanded
                    ? Icons.keyboard_arrow_up_rounded
                    : Icons.keyboard_arrow_down_rounded,
                size: 30,
              ),

              onTap: onTap,
            ),

            const SizedBox(height: 6),

            // ================= HORIZONTAL PREVIEW =================

            SizedBox(
              height: 100,

              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: previewCount,

                itemBuilder: (context, index) {

                  bool showOverlay =
                      index == previewCount - 1 && extraCount > 0;

                  return Stack(
                    children: [

                      Container(
                        width: 90,
                        margin: const EdgeInsets.only(right: 12),

                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),

                          child: CachedNetworkImage(
                            imageUrl: images[index],
                            fit: BoxFit.cover,

                            placeholder: (context, url) =>
                                Container(
                                  color: Colors.grey.shade300,
                                  child: const Center(
                                      child:
                                          CircularProgressIndicator()),
                                ),
                          ),
                        ),
                      ),

                      if (showOverlay)
                        Container(
                          width: 90,
                          margin: const EdgeInsets.only(right: 12),

                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.6),
                            borderRadius: BorderRadius.circular(16),
                          ),

                          child: Center(
                            child: Text(
                              "+$extraCount",
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                    ],
                  );
                },
              ),
            ),

            const SizedBox(height: 8),

            // ================= EXPANDED SECTION =================

            AnimatedSize(
              duration: const Duration(milliseconds: 350),
              curve: Curves.easeInOut,

              child: isExpanded
                  ? Column(
                      children: images.map((img) {

                        return Padding(
                          padding: const EdgeInsets.all(12),

                          child: ClipRRect(
                            borderRadius:
                                BorderRadius.circular(18),

                            child: CachedNetworkImage(
                              imageUrl: img,
                              height: screenWidth * 0.5,
                              width: double.infinity,
                              fit: BoxFit.cover,

                              placeholder:
                                  (context, url) =>
                                      Container(
                                        height:
                                            screenWidth * 0.5,
                                        color:
                                            Colors.grey.shade300,
                                        child: const Center(
                                          child:
                                              CircularProgressIndicator(),
                                        ),
                                      ),
                            ),
                          ),
                        );
                      }).toList(),
                    )
                  : const SizedBox(),
            ),
          ],
        ),
      ),
    );
  }
}

