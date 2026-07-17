import '../models/post.dart';

class DummyData {
  DummyData._();

  static const List<Post> posts = [
    Post(
      title: 'Summer Glow Collection',
      caption:
          'Experience the elegance of Oriflame\'s fragrance collection.\n\nPerfect for every occasion. This summer, shine bright with our new range.\n\n#Oriflame #SummerGlow #Beauty',
      productName: 'Giordani Gold Lipstick',
      profileName: 'Ananya',
      community: 'High-converting in Oriflame Community',
      recommendation: 'Recommended: Red Hot Ruby',
      imageIndex: 0,
    ),
    Post(
      title: 'Midnight Elegance',
      caption:
          'Discover the magic of midnight with our exclusive perfume range.\n\nEnchanting, mysterious, and utterly captivating.\n\n#MidnightElegance #Perfume #Oriflame',
      productName: 'Midnight Bloom Eau de Parfum',
      profileName: 'Priya',
      community: 'Top sellers in Beauty Community',
      recommendation: 'Recommended: Night Orchid',
      imageIndex: 1,
    ),
    Post(
      title: 'Radiant Skin Essentials',
      caption:
          'Your skin deserves the best care. Our new skincare line is here!\n\nInfused with natural ingredients for a radiant glow.\n\n#Skincare #Radiant #Oriflame',
      productName: 'NovAge Ultimate Renewal',
      profileName: 'Meera',
      community: 'Rising Star in Wellness Community',
      recommendation: 'Recommended: Skin Reset Serum',
      imageIndex: 2,
    ),
  ];
}
