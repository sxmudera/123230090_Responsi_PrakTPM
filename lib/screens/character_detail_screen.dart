// import 'package:flutter/material.dart';
// import '../models/houses_model.dart';

// class HousesDetailScreen extends StatelessWidget {
//   final HousesModel houses;
//   const HousesDetailScreen({super.key, required this.houses});

//   Widget _buildInfoRow(BuildContext context, String label, String value) {
//     final theme = Theme.of(context);
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 6),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           SizedBox(
//             width: 130,
//             child: Text(
//               label,
//               style: theme.textTheme.bodyMedium?.copyWith(
//                 color: theme.colorScheme.onSurface.withOpacity(0.6),
//               ),
//             ),
//           ),
//           Expanded(
//             child: Text(
//               value.isNotEmpty ? value : '-',
//               style: theme.textTheme.bodyMedium?.copyWith(
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Color _getHouseColor(String house) {
//     switch (house.toLowerCase()) {
//       case 'gryffindor':
//         return Colors.red;
//       case 'slytherin':
//         return Colors.green;
//       case 'ravenclaw':
//         return Colors.blue;
//       case 'hufflepuff':
//         return Colors.yellow;
//       default:
//         return Colors.purple;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     return Scaffold(
//       body: CustomScrollView(
//         slivers: [
//           SliverAppBar(
//             expandedHeight: 300,
//             pinned: true,
//             flexibleSpace: FlexibleSpaceBar(
//               title: Text(
//                 houses.house,
//                 style: const TextStyle(
//                   fontSize: 14,
//                   fontWeight: FontWeight.bold,
//                   shadows: [Shadow(blurRadius: 4, color: Colors.black54)],
//                 ),
//               ),
//               background: houses.emoji.isNotEmpty
//                   ? Image.network(
//                       houses.emoji,
//                       fit: BoxFit.cover,
//                       errorBuilder: (_, __, ___) => Container(
//                         color: theme.colorScheme.primary.withOpacity(0.2),
//                         child: Icon(Icons.person,
//                             size: 80, color: theme.colorScheme.primary),
//                       ),
//                     )
//                   : Container(
//                       color: theme.colorScheme.primary.withOpacity(0.2),
//                       child: Icon(Icons.person,
//                           size: 80, color: theme.colorScheme.primary),
//                     ),
//             ),
//           ),
//           SliverToBoxAdapter(
//             child: Padding(
//               padding: const EdgeInsets.all(20),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     houses.house,
//                     style: theme.textTheme.headlineSmall?.copyWith(
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   if (houses.house.isNotEmpty)
//                     Text(
//                       '"${houses.house}"',
//                       style: theme.textTheme.bodyLarge?.copyWith(
//                         fontStyle: FontStyle.italic,
//                         color: theme.colorScheme.primary,
//                       ),
//                     ),
//                   const SizedBox(height: 16),

//                   // House badge
//                   if (character.hogwartsHouse.isNotEmpty)
//                     Chip(
//                       label: Text(character.hogwartsHouse),
//                       backgroundColor:
//                           _getHouseColor(character.hogwartsHouse).withOpacity(0.2),
//                       side: BorderSide(
//                           color: _getHouseColor(character.hogwartsHouse)),
//                     ),

//                   const SizedBox(height: 16),
//                   const Divider(),
//                   const SizedBox(height: 12),

//                   Text(
//                     'Detail Karakter',
//                     style: theme.textTheme.titleMedium?.copyWith(
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   const SizedBox(height: 12),
//                   _buildInfoRow(context, 'Full Name', character.fullName),
//                   _buildInfoRow(context, 'Nickname', character.nickname),
//                   _buildInfoRow(context, 'Interpreted By', character.interpretedBy),
//                   _buildInfoRow(context, 'Hogwarts House', character.hogwartsHouse),
//                   _buildInfoRow(context, 'Birthdate', character.birthdate),
//                   _buildInfoRow(
//                     context,
//                     'Children',
//                     character.children.isNotEmpty
//                         ? character.children.join(', ')
//                         : '-',
//                   ),

//                   // Children list
//                   if (character.children.isNotEmpty) ...[
//                     const Divider(),
//                     const SizedBox(height: 12),
//                     Text(
//                       'Children',
//                       style: theme.textTheme.titleMedium?.copyWith(
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     const SizedBox(height: 8),
//                     ...character.children.map(
//                       (child) => Padding(
//                         padding: const EdgeInsets.symmetric(vertical: 2),
//                         child: Row(
//                           children: [
//                             const Icon(Icons.child_care, size: 16),
//                             const SizedBox(width: 8),
//                             Text(child),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ],
//                   const SizedBox(height: 40),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }