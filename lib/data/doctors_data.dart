import 'package:app/models/doctor.dart';
import 'package:app/models/review.dart';
import 'package:flutter/material.dart';
 
final List<Doctor> doctorList = [
  Doctor(
    id: 'doc_1',
    name: 'Dr. Hamza Tariq',
    specialization: 'Senior Surgeon',
    rating: 4.9,
    fee: 12,
    time: '10:30 AM - 3:30 PM',
    avatarColor: const Color(0xFF4A90E2),
    initial: 'H',
    imagePath: 'assets/images/h.png', // <-- o'z rasmingiz nomini yozing
    experience: 8,
    patients: 1200,
    about:
        'Dr. Hamza Tariq is a highly experienced surgeon with over 8 years of practice. '
        'He has successfully performed complex surgeries and is known for his dedication '
        'and compassionate care toward every patient.',
    reviews: const [
      Review(
        name: 'Alisher T.',
        date: '2 days ago',
        stars: 5,
        text: 'Excellent doctor! He diagnosed my problem quickly and helped me a lot.',
        avatarColor: Color(0xFF4A90E2),
      ),
      Review(
        name: 'Malika R.',
        date: '1 week ago',
        stars: 5,
        text: 'Very kind and professional. Explained the medication in detail. Thank you!',
        avatarColor: Color(0xFFE06060),
      ),
      Review(
        name: 'Bobur K.',
        date: '2 weeks ago',
        stars: 4,
        text: 'Good specialist, waiting time was a bit long but the service was excellent.',
        avatarColor: Color(0xFF9B59B6),
      ),
    ],
  ),
  Doctor(
    id: 'doc_2',
    name: 'Dr. Alina Fatima',
    specialization: 'Senior Surgeon',
    rating: 5.0,
    fee: 12,
    time: '10:30 AM - 3:30 PM',
    avatarColor: const Color(0xFF5AB4AC),
    initial: 'A',
    imagePath: 'assets/images/a.png', // <-- o'z rasmingiz nomini yozing
    experience: 10,
    patients: 2100,
    about:
        'Dr. Alina Fatima is a renowned specialist in modern medicine. She uses advanced '
        'techniques to restore her patients\'s health and applies an individual approach '
        'to every patient she treats.',
    reviews: const [
      Review(
        name: 'Sarvar N.',
        date: '3 days ago',
        stars: 5,
        text: 'Best doctor ever! 5 stars is not enough. She helped me enormously.',
        avatarColor: Color(0xFF5AB4AC),
      ),
      Review(
        name: 'Dilnoza A.',
        date: '5 days ago',
        stars: 5,
        text: 'Very professional and warm-hearted. Patiently answered all my questions.',
        avatarColor: Color(0xFFE67E22),
      ),
    ],
  ),
  Doctor(
    id: 'doc_3',
    name: 'Dr. Sardor Karimov',
    specialization: 'Cardiologist',
    rating: 4.7,
    fee: 15,
    time: '9:00 AM - 2:00 PM',
    avatarColor: const Color(0xFFE06060),
    initial: 'S',
    imagePath: 'assets/images/u.png', // <-- o'z rasmingiz nomini yozing
    experience: 10,
    patients: 1800,
    about:
        'Dr. Sardor Karimov is a leading specialist in cardiovascular diseases with 10 years '
        'of clinical experience. He has helped thousands of patients recover.',
    reviews: const [
      Review(
        name: 'Jahongir M.',
        date: '1 day ago',
        stars: 5,
        text: 'I came with heart problems. He quickly diagnosed and created an effective plan.',
        avatarColor: Color(0xFFE06060),
      ),
      Review(
        name: 'Shahnoza U.',
        date: '3 days ago',
        stars: 4,
        text: 'Good doctor. The clinic is very clean and comfortable. Will definitely return!',
        avatarColor: Color(0xFF27AE60),
      ),
    ],
  ),
];