// Adatstruktúrák a típusos adatokhoz
import 'package:flutter/material.dart';

class ContactItem {
  final IconData icon;
  final String hu;
  final String en;
  final String? url;

  ContactItem({required this.icon, required this.hu, required this.en, this.url});
}

class EducationItem {
  final String huInstitution;
  final String enInstitution;
  final String huDetails;
  final String enDetails;
  final String url;

  EducationItem({
    required this.huInstitution,
    required this.enInstitution,
    required this.huDetails,
    required this.enDetails,
    required this.url,
  });
}

class ExperienceItem {
  final String huDuration;
  final String huCompany;
  final String enDuration;
  final String enCompany;
  final String huJobTitle;
  final String enJobTitle;
  final List<String> huDetails;
  final List<String> enDetails;

  ExperienceItem({
    required this.huDuration,
    required this.huCompany,
    required this.enDuration,
    required this.enCompany,
    required this.huJobTitle,
    required this.enJobTitle,
    required this.huDetails,
    required this.enDetails,
  });
}

// A CV-ben szereplő összes statikus adat egy helyen
abstract class CvData {
  // Személyes adatok
  static const String huName = 'Balla Keve';
  static const String enName = 'Keve Balla';
  static const String huJobTitle = 'Mobil szoftverfejlesztő';
  static const String enJobTitle = 'Mobile Software Developer';

  // Kapcsolat
  static final List<ContactItem> contact = [
    ContactItem(icon: Icons.email, hu: 'keve.balla@gmail.com', en: 'keve.balla@gmail.com'),
    ContactItem(icon: Icons.phone, hu: '+36 20 947 0149', en: '+36 20 947 0149'),
    ContactItem(icon: Icons.home, hu: 'Magyarország, Budapest', en: 'Budapest, Hungary'),
    ContactItem(
      icon: Icons.link,
      hu: 'Balla Keve LinkedIn',
      en: 'Balla Keve LinkedIn',
      url: 'https://www.linkedin.com/in/keve-balla-7a2622286/',
    ),
  ];

  // Tanulmányok
  static final List<EducationItem> education = [
    EducationItem(
      huInstitution: 'BME VIK',
      enInstitution: 'Budapest University of Technology and Economics (BME)',
      huDetails: 'Mérnökinformatikus MSc, 2024 - 2026 \n',
      enDetails: 'Computer Science Engineering MSc, 2024 - 2026 \n',
      url: 'https://www.bme.hu/en',
    ),
    EducationItem(
      huInstitution: 'BME VIK',
      enInstitution: 'Budapest University of Technology and Economics (BME)',
      huDetails: 'Mérnökinformatikus BSc, 2020-2024',
      enDetails: 'Computer Science Engineering BSc, 2020-2024',
      url: 'https://www.bme.hu/en',
    ),
    EducationItem(
      huInstitution: 'Budapesti Berzsenyi Dániel Gimnázium',
      enInstitution: 'Berzsenyi Dániel High School, Budapest',
      huDetails: 'Fizika szak, 2016-2020',
      enDetails: 'Physics specialization, 2016-2020',
      url: 'https://www.berzsenyi.hu/',
    ),


  ];

  // Készségek
  static final List<String> huSkills = [
    'Flutter, Dart',
    'Mobilarchitektúrák alapos ismerete',
    'Fejlesztői eszközök magabiztos használata',
    'AI-eszközök és ágensek használata',
    'Proaktív hozzáállás, csapatmunka',
    'Hatékony kommunikáció',
  ];
  static final List<String> enSkills = [
    'Flutter, Dart',
    'Strong knowledge of mobile architectures',
    'Proficient use of development tools',
    'AI tools and agents',
    'Proactive approach and teamwork',
    'Effective communication',
  ];

  // Rólam
  static const String huAboutMe = "Mobilfejlesztőként elsősorban Flutterrel dolgozom, munkahelyi, egyetemi és saját projektekben szerzett tapasztalattal. Erősségem a mobilarchitektúrák átlátása, valamint skálázható, jól strukturált alkalmazások tervezése és megvalósítása. A fejlesztés során tudatosan használok AI-eszközöket és ágenseket. Proaktívan keresem a megoldásokat, és hatékonyan működöm együtt a csapattal.";

  static const String enAboutMe = "I am a mobile developer focused on Flutter, with experience across professional, university and personal projects. My strengths are understanding mobile architectures and designing and building scalable, well-structured applications. I use AI tools and agents throughout development, take a proactive approach to problem-solving and collaborate effectively with my team.";
  static final List<ExperienceItem> workExperience = [
    ExperienceItem(
      huDuration: '2026 augusztus - jelenleg',
      enDuration: 'August 2026 - present',
      huCompany: 'Sensomedia',
      enCompany: 'Sensomedia',
      huJobTitle: 'Mobilfejlesztő',
      enJobTitle: 'Mobile Developer',
      huDetails: [
        'Flutter-alapú mobilalkalmazások teljes körű fejlesztése a tervezéstől az áruházi megjelenésig',
        'Áruházi oldalak kezelése, alkalmazások karbantartása és frissítése',
        'Funkcióötletek kidolgozása, felületek és mobilarchitektúrák tervezése',
        'Folyamatos egyeztetés a backendfejlesztőkkel és szoros együttműködés AI-eszközökkel és ágensekkel',
      ],
      enDetails: [
        'End-to-end development of Flutter mobile apps, from planning to app store release',
        'Managing store listings, maintaining apps and delivering updates',
        'Developing feature ideas and designing interfaces and mobile architectures',
        'Coordinating with backend developers and working closely with AI tools and agents',
      ],
    ),
    ExperienceItem(
      huDuration: '2024 január - 2025 szeptember',
      enDuration: 'January 2024 - September 2025',
      huCompany: 'Ulyssys Kft.',
      enCompany: 'Ulyssys Ltd.',
      huJobTitle: 'Mobil szoftverfejlesztő gyakornok',
      enJobTitle: 'Mobile Software Developer Intern',
      huDetails: [
        'Mobilgazda app funkcióinak kialakítása',
        'Adatbázis-kezelés és szerverrel való kommunikáció',
        'Illeszkedő design kialakítása és keretrendszerbe passzoló kód írása',
        'Belső rendszer átirása Flutter keretbe (frontend oldal)',
      ],
      enDetails: [
        'Development of Mobilegazda app features',
        'Database management and server communication',
        'Implementing matching design and framework-compliant code',
        'Rewriting an internal system to the Flutter framework (frontend)',
      ],
    ),
    ExperienceItem(
      huDuration: '2023 - jelenleg',
      enDuration: '2023 - present',
      huCompany: 'Nemzeti Tehetség Központ (NTK)',
      enCompany: 'Nemzeti Tehetség Központ (NTK)',
      huJobTitle: 'Fiatal Tehetség Program (FIT) oktató',
      enJobTitle: 'Young Talent Program (FIT) Instructor',
      huDetails: [
        'Előadások és interaktív foglalkozások tartása általános iskolásoknak az NTK FIT keretében',
        'Tudatos internethasználat és felelős online viselkedés oktatása, az online veszélyek bemutatása',
      ],
      enDetails: [
        'Delivering lectures and interactive sessions for primary school students in NTK FIT',
        'Teaching responsible internet use and online conduct, with a focus on online risks',
      ],
    ),


    ExperienceItem(
      huDuration: '2024 - jelenleg',
      enDuration: '2024 - present',
      huCompany: 'Magyar Cserkészszövetség (önkéntes)',
      enCompany: 'Hungarian Scout Association (volunteer)',
      huJobTitle: 'Csapatparancsnok',
      enJobTitle: 'Scout Master',
      huDetails: [
        'Közel 300 fős cserkészcsapat irányítása',
        'Fiatal vezetők képzése és programok menedzselése',
        'Vezetők kiválasztása, pénzügyi és pedagógiai keretek kialakítása',
      ],
      enDetails: [
        'Leading a scout team of approximately 300 members',
        'Training junior leaders and managing programs',
        'Leader selection, and establishing financial and pedagogical frameworks',
      ],
    ),


  ];

  // Nyelvek
  static final List<Map<String, String>> languages = [
    {'hu': 'Angol', 'en': 'English (Professional working proficiency)'},
    {'hu': 'Magyar', 'en': 'Hungarian (Native)'},
  ];
}
