import '../models/classified_ad.dart';

class MockRepository {
  static const categories = [
    'All',
    'Jobs',
    'Property',
    'Matrimonial',
    'Education',
    'Vehicles',
    'Business',
    'Services'
  ];

  static const ads = <ClassifiedAd>[
    ClassifiedAd(
      id: '1',
      title: 'Senior Flutter Developer',
      category: 'Jobs',
      description:
          'Product company is hiring an experienced Flutter developer to build polished Android, iOS and web experiences. Strong BLoC knowledge preferred.',
      location: 'Jaipur, Rajasthan',
      date: '19 Aug 2026',
      contact: '+91 98765 43210',
      imageUrl:
          'https://images.unsplash.com/photo-1497366811353-6870744d04b2?auto=format&fit=crop&w=1000&q=80',
      price: '₹12–18 LPA',
      featured: true,
    ),
    ClassifiedAd(
      id: '2',
      title: '2 BHK Apartment near Vaishali Nagar',
      category: 'Property',
      description:
          'Bright 2 BHK apartment with parking, lift and 24x7 security. Close to schools, markets and public transport.',
      location: 'Vaishali Nagar, Jaipur',
      date: '18 Aug 2026',
      contact: '+91 98290 11223',
      imageUrl:
          'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?auto=format&fit=crop&w=1000&q=80',
      price: '₹42 Lakh',
      featured: true,
    ),
    ClassifiedAd(
      id: '3',
      title: 'Honda City 2022 – Excellent Condition',
      category: 'Vehicles',
      description:
          'Single-owner petrol sedan, full service history, insurance valid and ready for immediate transfer.',
      location: 'Malviya Nagar, Jaipur',
      date: '17 Aug 2026',
      contact: '+91 94140 77881',
      imageUrl:
          'https://images.unsplash.com/photo-1550355291-bbee04a92027?auto=format&fit=crop&w=1000&q=80',
      price: '₹10.8 Lakh',
    ),
    ClassifiedAd(
      id: '4',
      title: 'MBA Coaching – Weekend Batch',
      category: 'Education',
      description:
          'Small weekend batch for CAT and other management entrance exams. Mock tests, mentoring and doubt sessions included.',
      location: 'C-Scheme, Jaipur',
      date: '16 Aug 2026',
      contact: '+91 90010 45678',
      imageUrl:
          'https://images.unsplash.com/photo-1523050854058-8df90110c9f1?auto=format&fit=crop&w=1000&q=80',
      price: 'From ₹4,999',
    ),
    ClassifiedAd(
      id: '5',
      title: 'Modern Wedding Match – Professional Family',
      category: 'Matrimonial',
      description:
          'Seeking a suitable match for a well-educated working professional. Family details and contact available on request.',
      location: 'Jaipur, Rajasthan',
      date: '15 Aug 2026',
      contact: '+91 97990 22110',
      imageUrl:
          'https://images.unsplash.com/photo-1519741497674-611481863552?auto=format&fit=crop&w=1000&q=80',
      price: 'Contact',
    ),
    ClassifiedAd(
      id: '6',
      title: 'Digital Marketing Services for Local Brands',
      category: 'Services',
      description:
          'Social media management, local SEO, creative campaigns and performance reporting for growing businesses.',
      location: 'Raja Park, Jaipur',
      date: '14 Aug 2026',
      contact: '+91 88750 33110',
      imageUrl:
          'https://images.unsplash.com/photo-1556761175-b413da4baf72?auto=format&fit=crop&w=1000&q=80',
      price: 'Custom plans',
    ),
  ];

  static const articles = <NewsArticle>[
    NewsArticle(
      title: 'City prepares for a smarter, greener commute',
      category: 'CITY',
      imageUrl:
          'https://images.unsplash.com/photo-1477959858617-67f85cf4f1df?auto=format&fit=crop&w=1200&q=80',
      time: '35 min ago',
      summary:
          'New mobility initiatives aim to make everyday travel faster while reducing congestion across key corridors.',
    ),
    NewsArticle(
      title: 'Local startups turn classrooms into digital labs',
      category: 'BUSINESS',
      imageUrl:
          'https://images.unsplash.com/photo-1531482615713-2afd69097998?auto=format&fit=crop&w=900&q=80',
      time: '1 hr ago',
      summary:
          'Education-focused founders are building affordable technology for schools and students.',
    ),
    NewsArticle(
      title: 'Monsoon weekend brings a packed cultural calendar',
      category: 'CULTURE',
      imageUrl:
          'https://images.unsplash.com/photo-1500534623283-312aade485b7?auto=format&fit=crop&w=900&q=80',
      time: '2 hrs ago',
      summary:
          'From food walks to live music, the city has a busy weekend ahead.',
    ),
  ];
}
