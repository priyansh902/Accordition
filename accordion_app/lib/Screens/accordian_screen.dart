// import 'package:accordion_app/widget/collection_card.dart';
// import 'package:flutter/material.dart';

// class AccordionScreen extends StatefulWidget {
//   const AccordionScreen({super.key});

//   @override
//   State<AccordionScreen> createState() => _AccordionScreenState();
// }

// class _AccordionScreenState extends State<AccordionScreen> {

//   // This controls which card is open
//   int expandedIndex = -1;

//   final List<Map<String, dynamic>> collections = [
//     {
//       "title": "Collection 1",
//       "images": [
//         "https://picsum.photos/300/200?1",
//         "https://picsum.photos/300/200?2",
//         "https://picsum.photos/300/200?3",
//         "https://picsum.photos/300/200?4",
//         "https://picsum.photos/300/200?5",
//       ]
//     },
//     {
//       "title": "Collection 2",
//       "images": [
//         "https://picsum.photos/300/200?6",
//         "https://picsum.photos/300/200?7",
//         "https://picsum.photos/300/200?8",
//       ]
//     },
//     {
//       "title": "Collection 3",
//       "images": [
//         "https://picsum.photos/300/200?9",
//         "https://picsum.photos/300/200?10",
//         "https://picsum.photos/300/200?11",
//         "https://picsum.photos/300/200?12",
//       ]
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Product Collections"),
//       ),

//       body: ListView.builder(
//         padding: const EdgeInsets.all(12),
//         itemCount: collections.length,
//         itemBuilder: (context, index) {

//           return CollectionCard(
//             title: collections[index]["title"],
//             images: collections[index]["images"],
//             isExpanded: expandedIndex == index,

//             onTap: () {
//               setState(() {
//                 // Only one open at a time
//                 expandedIndex =
//                     expandedIndex == index ? -1 : index;
//               });
//             },
//           );
//         },
//       ),
//     );
//   }
// }

import 'package:accordion_app/widget/collection_card.dart';
import 'package:flutter/material.dart';

class AccordionScreen extends StatefulWidget {
  const AccordionScreen({super.key});

  @override
  State<AccordionScreen> createState() => _AccordionScreenState();
}

class _AccordionScreenState extends State<AccordionScreen> {

  int expandedIndex = -1;

  final List<Map<String, dynamic>> collections = [
    {
      "title": "Collection 1",
      "images": [
        "https://picsum.photos/400/300?1",
        "https://picsum.photos/400/300?2",
        "https://picsum.photos/400/300?3",
        "https://picsum.photos/400/300?4",
        "https://picsum.photos/400/300?5",
      ]
    },
    {
      "title": "Collection 2",
      "images": [
        "https://picsum.photos/400/300?6",
        "https://picsum.photos/400/300?7",
        "https://picsum.photos/400/300?8",
      ]
    },
    {
      "title": "Collection 3",
      "images": [
        "https://picsum.photos/400/300?9",
        "https://picsum.photos/400/300?10",
        "https://picsum.photos/400/300?11",
        "https://picsum.photos/400/300?12",
      ]
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Product Collections"),
        centerTitle: true,
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(14),
        itemCount: collections.length,

        itemBuilder: (context, index) {

          return CollectionCard(
            title: collections[index]["title"],
            images: collections[index]["images"],
            isExpanded: expandedIndex == index,

            onTap: () {
              setState(() {
                expandedIndex =
                    expandedIndex == index ? -1 : index;
              });
            },
          );
        },
      ),
    );
  }
}
