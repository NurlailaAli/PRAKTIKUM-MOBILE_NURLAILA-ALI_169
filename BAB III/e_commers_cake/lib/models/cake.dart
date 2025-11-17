class Cake {
  final String imageUrl;  // URL gambar kue
  final String name;      // Nama kue
  final double price;     // Harga kue
  final double rating;    // Rating kue

  // Konstruktor untuk Cake
  Cake({
    required this.imageUrl,
    required this.name,
    required this.price,
    required this.rating,
  });
}

// Data kue yang akan digunakan di seluruh aplikasi

// Promo Cakes
List<Cake> promoCakes = [
  Cake(
    imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQrVMEAh-NCvZLFKmU5jdDYuuZxpH056qc0rA&s',
    name: 'Promo Cake 1',
    price: 85000,
    rating: 4.9,
  ),
  Cake(
    imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRVeqG3oqolSQCjmYDFVHzBcpKcEWVsDmuWYg&s',
    name: 'Promo Cake 2',
    price: 95000,
    rating: 4.8,
  ),
  Cake(
    imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTeTwL5kPbIWOellYm-dg_823HTyOvQ2AvVyg&s',
    name: 'Promo Cake 3',
    price: 105000,
    rating: 4.7,
  ),
];

// Top Rated Cakes
List<Cake> topRatedCakes = [
  Cake(
    imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQrVMEAh-NCvZLFKmU5jdDYuuZxpH056qc0rA&s',
    name: 'Top Rated Cake 1',
    price: 90000,
    rating: 5.0,
  ),
  Cake(
    imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS0o7ngXW2qNBWuFFXGkVWSMfsPHQG-dazMsQ&s',
    name: 'Top Rated Cake 2',
    price: 95000,
    rating: 4.9,
  ),
  Cake(
    imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTeTwL5kPbIWOellYm-dg_823HTyOvQ2AvVyg&s',
    name: 'Top Rated Cake 3',
    price: 100000,
    rating: 4.8,
  ),
];

// Cake Designs
List<Cake> cakeDesigns = [
  Cake(
    imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSftbIfovzQ3Uq3O72dV0wwnxJ_wy6HHKwvzihkGvUOUqlWFEy1vDNndhrQKQ&s',
    name: 'Cake Design 1',
    price: 110000,
    rating: 4.9,
  ),
  Cake(
    imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS0o7ngXW2qNBWuFFXGkVWSMfsPHQG-dazMsQ&s',
    name: 'Cake Design 2',
    price: 120000,
    rating: 4.7,
  ),
  Cake(
    imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcShPo0CLaAzbnkcqqcIzkIRZi10N8ewAgfYsA&s',
    name: 'Cake Design 3',
    price: 100000,
    rating: 4.8,
  ),
];

// Featured Cakes
List<Cake> featuredCakes = [
  Cake(
    imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRv4n_zA7jSEsczyx-0aO80HzHWRRDL9jGZvcMI7oEB2gWiLZyqZ8rbsQ&s',
    name: 'Featured Cake 1',
    price: 95000,
    rating: 5.0,
  ),
  Cake(
    imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRlvBX88rU_GvHlOMxhwWsARlY9Epbzck7DL2l9XTcc91twF9URbxt1DToH1cQ&s',
    name: 'Featured Cake 2',
    price: 98000,
    rating: 4.9,
  ),
  Cake(
    imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcShPo0CLaAzbnkcqqcIzkIRZi10N8ewAgfYsA&s',
    name: 'Featured Cake 3',
    price: 105000,
    rating: 4.8,
  ),
];

// Recommended Cakes
List<Cake> recommendedCakes = [
  Cake(
    imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTeTwL5kPbIWOellYm-dg_823HTyOvQ2AvVyg&s',
    name: 'Recommended Cake 1',
    price: 85000,
    rating: 4.9,
  ),
  Cake(
    imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTeTwL5kPbIWOellYm-dg_823HTyOvQ2AvVyg&s',
    name: 'Recommended Cake 2',
    price: 90000,
    rating: 4.8,
  ),
  Cake(
    imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRVeqG3oqolSQCjmYDFVHzBcpKcEWVsDmuWYg&s',
    name: 'Recommended Cake 3',
    price: 95000,
    rating: 4.7,
  ),
];

// Seasonal Cakes
List<Cake> seasonalCakes = [
  Cake(
    imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQrVMEAh-NCvZLFKmU5jdDYuuZxpH056qc0rA&s',
    name: 'Seasonal Cake 1',
    price: 85000,
    rating: 4.9,
  ),
  Cake(
    imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSftbIfovzQ3Uq3O72dV0wwnxJ_wy6HHKwvzihkGvUOUqlWFEy1vDNndhrQKQ&s',
    name: 'Seasonal Cake 2',
    price: 95000,
    rating: 4.8,
  ),
  Cake(
    imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTeTwL5kPbIWOellYm-dg_823HTyOvQ2AvVyg&s',
    name: 'Seasonal Cake 3',
    price: 105000,
    rating: 4.7,
  ),
  Cake(
    imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRv4n_zA7jSEsczyx-0aO80HzHWRRDL9jGZvcMI7oEB2gWiLZyqZ8rbsQ&s',
    name: 'Seasonal Cake 4',
    price: 110000,
    rating: 5.0,
  ),
  Cake(
    imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSYp583oubOAJ-y8CZmCbx7nbe0O51zpzIVrQ&s',
    name: 'Seasonal Cake 5',
    price: 115000,
    rating: 4.9,
  ),
];
