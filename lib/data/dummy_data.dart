// lib/data/dummy_data.dart

// Categories for each brand with images
final Map<String, List<Map<String, String>>> brandCategories = {
  'Boat': [
    {
      'name': 'AvanteBar',
      'image':
          'https://www.boat-lifestyle.com/cdn/shop/files/Artboard1_f0155a96-dc7d-4600-916a-2c7ca850b4be.png?v=1698222938',
    },
    {
      'name': 'Rockerz',
      'image':
          'https://www.boat-lifestyle.com/cdn/shop/files/R255Pro_-FI_Black01.png?v=1713177293',
    },
    {
      'name': 'Airdopes',
      'image':
          'https://media-ik.croma.com/prod/https://media.croma.com/image/upload/v1742384998/Croma%20Assets/Entertainment/Headphones%20and%20Earphones/Images/310619_0_m7oijk.png',
    },
    {
      'name': 'Bassheads',
      'image':
          'https://www.boat-lifestyle.com/cdn/shop/products/1blk_1e9b4fdc-7607-4024-ad0a-2da2ecbe9755.png?v=1592544753',
    },
    {
      'name': 'Accessories',
      'image':
          'https://e2sauctions.excess2sell.com/assets/images/product/65422cc72d9bc1698835655.png',
    },
  ],
  'Noise': [
    {
      'name': 'Smartwatches',
      'image':
          'https://www.gonoise.com/cdn/shop/files/Carousel-500x500-1_5079e67e-c1ae-48f3-bf9a-d8a4c6a57e74.png?v=1697711374',
    },
    {
      'name': 'Airdopes',
      'image':
          'https://gonoise.us/cdn/shop/files/1_87e94c2f-5c5c-474c-ab00-1d85cbd42513.webp?v=1716287247',
    },
    {
      'name': 'Neckbands',
      'image':
          'https://www.gonoise.com/cdn/shop/products/Artboard1_f25c5842-36c2-4588-a9b3-f6482b5e28c1.png?v=1627585694',
    },
  ],
  'Firebolt': [
    {
      'name': 'Smartwatches',
      'image':
          'https://www.fireboltt.com/cdn/shop/files/Oracle_PNG.1156_1080x.png?v=1721466513',
    },
  ],
  'Boult': [
    {
      'name': 'Neckbands',
      'image':
          'https://www.boultaudio.com/cdn/shop/files/MicrosoftTeams-image_24_ed5f3b5c-fb32-48c3-88c5-962e7e6ef830_700x700.png?v=1680763068',
    },
    {
      'name': 'TWS',
      'image':
          'https://media.croma.com/image/upload/v1682594804/Croma%20Assets/Entertainment/Headphones%20and%20Earphones/Images/268306_0_ov0eo3.png',
    },
    {
      'name': 'Power Bank',
      'image':
          'https://www.boultaudio.com/cdn/shop/files/MiniLargeCMF.2199.png?v=1749479184&width=800',
    },
  ],
  'Oraimo': [
    {
      'name': 'Accessories',
      'image':
          'https://cdn.dotpe.in/longtail/store-items/1079527/W2ZjRf5q.jpeg',
    },
    {
      'name': 'Neckbands',
      'image':
          'https://cdn-img.oraimo.com/fit-in/360x360/MA/product/2024/03/19/OEB-311.png',
    },
    {
      'name': 'Earphones',
      'image':
          'https://images.meesho.com/images/products/267528868/eiiwx_512.webp',
    },
  ],
  'Sony': [
    {
      'name': 'Soundbars',
      'image':
          'https://www.sony.co.in/image/7fc14e756300807519fde2f4c9996b9f?fmt=png-alpha&wid=660&hei=660',
    },
    {
      'name': 'Headphones',
      'image':
          'https://media-ik.croma.com/prod/https://media.croma.com/image/upload/v1682587116/Croma%20Assets/Entertainment/Headphones%20and%20Earphones/Images/271047_0_yaama6.png?tr=w-600',
    },
    {
      'name': 'Speakers',
      'image':
          'https://media.croma.com/image/upload/v1675866077/Croma%20Assets/Entertainment/Speakers%20and%20Media%20Players/Images/228565_0_puyto6.png',
    },
  ],
  'Samsung': [
    {
      'name': 'Cables',
      'image':
          'https://images.samsung.com/is/image/samsung/in-c-to-c-cable-da705b-ep-da705bbegin-frontblack-182246144?/684_547_PNG/',
    },
    {
      'name': 'Adapters',
      'image':
          'https://media-ik.croma.com/prod/https://media.croma.com/image/upload/v1675862328/Croma%20Assets/Communication/Chargers%20and%20Batteries/Images/193990_0_u2kncq.png',
    },
  ],
  'Amazon': [
    {
      'name': 'Cables',
      'image':
          'https://images.samsung.com/is/image/samsung/in-c-to-c-cable-da705b-ep-da705bbegin-frontblack-182246144?/684_547_PNG/',
    },
    {
      'name': 'Adapters',
      'image':
          'https://media-ik.croma.com/prod/https://media.croma.com/image/upload/v1675862328/Croma%20Assets/Communication/Chargers%20and%20Batteries/Images/193990_0_u2kncq.png',
    },
  ],
};

// Returns all categories (names only)
List<String> getAllCategories() {
  return brandCategories.values
      .expand((catList) => catList.map((c) => c['name'] ?? ''))
      .toSet()
      .toList();
}

final Map<String, List<Map<String, String>>> categoryProducts = {
  'Boat|AvanteBar': [
    {
      'name': 'AvanteBar 2000',
      'image':
          'https://www.boat-lifestyle.com/cdn/shop/files/AB_2000_combined.png?v=1687943983',
      'price': '₹2,499',
    },
    {
      'name': 'AvanteBar Pro',
      'image':
          'https://rukminim2.flixcart.com/image/850/1000/xif0q/speaker/4/t/1/-original-imah3g4y8yswz2u4.jpeg?q=90&crop=false',
      'price': '₹3,999',
    },
  ],
  'Boat|Rockerz': [
    {
      'name': 'Rockerz 255',
      'image': 'https://m.media-amazon.com/images/I/61+SW9nDTEL.jpg',
      'price': '₹1,499',
    },
  ],
  'Boat|Smartwatch': [
    {
      'name': 'Boat Smartwatch X',
      'image': 'https://m.media-amazon.com/images/I/61YMlC-F3OL.jpg',
      'price': '₹2,999',
    },
  ],
  'Boat|Airdopes': [
    {
      'name': 'Boat Airdopes 141',
      'image': 'https://m.media-amazon.com/images/I/61kReoWGtHL.jpg',
      'price': '₹1,299',
    },
    {
      'name': 'Boat Airdopes 441',
      'image': 'https://m.media-amazon.com/images/I/61DRIWg+rNL.jpg',
      'price': '₹1,799',
    },
  ],
  'Boat|Bassheads': [
    {
      'name': 'Boat Bassheads 122 ANC',
      'image': 'https://m.media-amazon.com/images/I/51NmRTCx21L.jpg',
      'price': '₹1,299',
    },
    {
      'name': 'Boat Bassheads 100',
      'image': 'https://m.media-amazon.com/images/I/513ugd16C6L.jpg',
      'price': '₹1,799',
    },
  ],
  'Boat|Accessories': [
    {
      'name': 'Power Bank',
      'image':
          'https://cdn.shopify.com/s/files/1/0057/8938/4802/files/LR_1_fc2fa9e9-b160-453d-b996-79def6dd50ab.png?v=1745477898',
      'price': '₹1,299',
    },
    {
      'name': 'Boat Bassheads 100',
      'image': 'https://m.media-amazon.com/images/I/513ugd16C6L.jpg',
      'price': '₹1,799',
    },
  ],
  'Noise|Smartwatches': [
    {
      'name': 'Noise Smart X',
      'image':
          'https://www.gonoise.com/cdn/shop/products/Artboard6_883de223-a8d3-47a1-999d-9d7fe9f23aa0.png?v=1659099169',
      'price': '₹1,499',
    },
  ],
  'Noise|Airdopes': [
    {
      'name': 'Noise Buds VS104',
      'image':
          'https://www.gonoise.com/cdn/shop/products/Airbuds2.1508.png?v=1671099505',
      'price': '₹1,499',
    },
  ],
  'Noise|Neckbands': [
    {
      'name': 'Noise Buds VS104',
      'image':
          'https://www.gonoise.com/cdn/shop/products/Black_5.png?v=1655378780',
      'price': '₹1,499',
    },
  ],
  'Firebolt|Smartwatches': [
    {
      'name': 'Firebolt Dream Wrist phone ',
      'image': 'https://www.fireboltt.com/cdn/shop/files/1_8.png?v=1704875687',
      'price': '₹1,499',
    },
  ],

  'Boult|Neckbands': [
    {
      'name': 'Boult Probass Curve',
      'image':
          'https://www.boultaudio.com/cdn/shop/files/MicrosoftTeams-image_24_ed5f3b5c-fb32-48c3-88c5-962e7e6ef830_700x700.png?v=1680763068',
      'price': '₹1,499',
    },
  ],
  'Boult|TWS': [
    {
      'name': 'Boult Audio X10 Pro',
      'image':
          'https://media-ik.croma.com/prod/https://media.croma.com/image/upload/v1730274095/Croma%20Assets/Entertainment/Wireless%20Earbuds/Images/274902_0_xbqj3k.png',
      'price': '₹1,499',
    },
  ],
  'Boult|Power Bank': [
    {
      'name': 'Boult PowerBank 10000mAh',
      'image':
          'https://www.boultaudio.com/cdn/shop/files/MiniLargeCMF.2199.png?v=1749479184&width=800',
      'price': '₹1,499',
    },
  ],
  'Oraimo|Accessories': [
    {
      'name': 'Earphones',
      'image':
          'https://cdn.dotpe.in/longtail/store-items/1079527/W2ZjRf5q.jpeg',
      'price': '₹1,499',
    },
  ],
  'Oraimo|Neckbands': [
    {
      'name': 'Neckband',
      'image': 'https://sathya.in/media/91275/catalog/ear001.jpg',
      'price': '₹1,499',
    },
  ],
  'Oraimo|Earphones': [
    {
      'name': 'Wired Earphones',
      'image':
          'https://images.meesho.com/images/products/267528868/eiiwx_512.webp',
      'price': '₹1,499',
    },
  ],
  'Sony|Soundbars': [
    {
      'name': 'Bar 550',
      'image':
          'https://www.sony.co.in/image/7fc14e756300807519fde2f4c9996b9f?fmt=png-alpha&wid=660&hei=660',
      'price': '₹1,499',
    },
  ],
  'Sony|Headphones': [
    {
      'name': 'Headphones 550',
      'image':
          'https://media-ik.croma.com/prod/https://media.croma.com/image/upload/v1682587116/Croma%20Assets/Entertainment/Headphones%20and%20Earphones/Images/271047_0_yaama6.png?tr=w-600',
      'price': '₹1,499',
    },
  ],
  'Sony|Speakers': [
    {
      'name': 'Speaker 500',
      'image':
          'https://media.croma.com/image/upload/v1675866077/Croma%20Assets/Entertainment/Speakers%20and%20Media%20Players/Images/228565_0_puyto6.png',
      'price': '₹1,499',
    },
  ],
  'Samsung|Cables': [
    {
      'name': 'Wired Cables C to C',
      'image':
          'https://www.bbassets.com/media/uploads/p/l/40329875_2-samsung-type-c-to-type-c-32-feet-1m-cable-2-mbps-data-speed-white.jpg',
      'price': '₹1,499',
    },
  ],
  'Samsung|Adapters': [
    {
      'name': 'Adapter',
      'image':
          'https://media-ik.croma.com/prod/https://media.croma.com/image/upload/v1675862328/Croma%20Assets/Communication/Chargers%20and%20Batteries/Images/193990_0_u2kncq.png',
      'price': '₹1,499',
    },
  ],
  // Add more categories and products similarly...
};
