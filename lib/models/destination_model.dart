class Destination {
  final String id;
  final String name;
  final String location;
  final String imageUrl;
  final double rating;
  final int reviews;
  final String duration;
  final String weather;
  final double price;
  final String description;
  final List<String> tags;

  Destination({
    required this.id,
    required this.name,
    required this.location,
    required this.imageUrl,
    required this.rating,
    required this.reviews,
    required this.duration,
    required this.weather,
    required this.price,
    required this.description,
    required this.tags,
  });
}

final List<Destination> mockDestinations = [
  Destination(
    id: '1',
    name: 'Santorini',
    location: 'Aegean Sea, Greece',
    imageUrl: 'https://images.unsplash.com/photo-1613395877344-13d4a8e0d49e?q=80&w=1000&auto=format&fit=crop',
    rating: 4.9,
    reviews: 1240,
    duration: '5 Days',
    weather: '28°C',
    price: 1450.0,
    description: 'Experience the breathtaking sunsets and iconic blue-domed architecture. A perfect getaway offering a blend of world-class luxury, pristine beaches, and exquisite Mediterranean cuisine.',
    tags: ['Luxury', 'Romance', 'Sea'],
  ),
  Destination(
    id: '2',
    name: 'Dubai',
    location: 'Emirate of Dubai, UAE',
    imageUrl: 'https://images.unsplash.com/photo-1512453979798-5ea266f8880c?q=80&w=1000&auto=format&fit=crop',
    rating: 4.8,
    reviews: 3200,
    duration: '4 Days',
    weather: '35°C',
    price: 2100.0,
    description: 'The ultimate premium hub for business and leisure. Discover world-class luxury hotels, ultra-modern architecture, and high-end shopping destinations that redefine the elite lifestyle.',
    tags: ['Premium', 'Hub', 'Shopping'],
  ),
  Destination(
    id: '3',
    name: 'Swiss Alps',
    location: 'Zermatt, Switzerland',
    imageUrl: 'https://images.unsplash.com/photo-1486870591958-9b9d0d1dda99?q=80&w=1000&auto=format&fit=crop',
    rating: 4.9,
    reviews: 890,
    duration: '7 Days',
    weather: '-5°C',
    price: 3200.0,
    description: 'Immerse yourself in the majestic snow-capped peaks. Enjoy exclusive ski resorts, warm chalets, and a truly high-end winter wonderland experience.',
    tags: ['Snow', 'Ski', 'Nature'],
  ),
  Destination(
    id: '4',
    name: 'Paris',
    location: 'Île-de-France, France',
    imageUrl: 'https://images.unsplash.com/photo-1499856871958-5b9627545d1a?q=80&w=1000&auto=format&fit=crop',
    rating: 4.7,
    reviews: 4500,
    duration: '6 Days',
    weather: '18°C',
    price: 1850.0,
    description: 'The global capital of fashion, art, and premium beauty cosmetics. Stroll down the Champs-Élysées, dine at Michelin-starred restaurants, and soak in the timeless elegance.',
    tags: ['Culture', 'Beauty', 'City'],
  ),
  Destination(
    id: '5',
    name: 'Kyoto',
    location: 'Kansai, Japan',
    imageUrl: 'https://images.unsplash.com/photo-1493976040374-85c8e12f0c0e?q=80&w=1000&auto=format&fit=crop',
    rating: 4.8,
    reviews: 2100,
    duration: '8 Days',
    weather: '22°C',
    price: 2600.0,
    description: 'Step back in time in this tranquil city of temples and gardens. Experience the authentic tea ceremonies, stunning bamboo forests, and unparalleled peacefulness.',
    tags: ['Zen', 'Heritage', 'Nature'],
  ),
  Destination(
    id: '6',
    name: 'Maldives',
    location: 'Indian Ocean',
    imageUrl: 'https://images.unsplash.com/photo-1514282401047-d79a71a590e8?q=80&w=1000&auto=format&fit=crop',
    rating: 5.0,
    reviews: 1560,
    duration: '6 Days',
    weather: '30°C',
    price: 4500.0,
    description: 'An ultra-premium escape featuring private overwater villas, crystal-clear turquoise waters, and world-class spa treatments. The absolute pinnacle of relaxation.',
    tags: ['VIP', 'Island', 'Relax'],
  ),
];