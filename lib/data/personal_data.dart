class PersonalData {
  /// The single shared instance.
  ///
  /// The landing page previously exposed `PersonalData get data =>
  /// PersonalData();`, which allocated a fresh object on every read —
  /// including inside `build()`. The constructor is private so that can't
  /// come back.
  static final PersonalData instance = PersonalData._();

  PersonalData._();

  // IDENTITY
  final String name = "Shakil Mahmud";
  final String handle = "@s4k1l";
  final String location = "Dhaka, Bangladesh";
  final String role = "Software Engineer · Flutter Developer";
  final String availability = "Open to opportunities";

  final String intro =
      "Hi, I'm Shakil Mahmud, a Flutter developer with a proven track record in building high-performance mobile applications, including task management and eCommerce solutions. Proficient in REST API integration and state management using GetX, with a strong commitment to delivering efficient, scalable, and user-friendly applications.";

  final String tagline =
      "I build elegant, high-performance mobile apps that merge creativity and technology.";

  final List<String> roles = const [
    "Flutter Developer",
    "Software Engineer",
    "Mobile App Architect",
    "Problem Solver",
    "AI Integrator",
    "UI/UX Crafter",
  ];

  // LINKS
  final String mail =
      "mailto:codewithshakil@gmail.com?subject=Hiring Opportunity&body=Hi Shakil, I'd like to discuss a project with you.";
  final String email = "codewithshakil@gmail.com";

  final String linkedin = "https://www.linkedin.com/in/s4k1l/";
  final String github = "https://github.com/S4K1L";
  final String facebook = "https://www.facebook.com/s4k1ll";
  final String contact = "tel:+8801602167548";
  final String phone = "+8801602167548";
  final String cv =
      "https://drive.google.com/file/d/1RVh927Z30PWX7Ndp5qQe4mHK_MEFecjz/view?usp=sharing";

  // STATS (animated counters)
  // Figures a recruiter can verify from the links on this page. The previous
  // set claimed "150+ Projects Delivered" and "50+ Happy Clients" against
  // three years and sixty repositories.
  final List<Map<String, dynamic>> stats = const [
    {"value": 3, "suffix": "+", "label": "Years shipping Flutter"},
    {"value": 60, "suffix": "+", "label": "Public repositories"},
    {"value": 3, "suffix": "", "label": "Companies shipped for"},
    {"value": 6, "suffix": "", "label": "Competitions won"},
  ];

  // SKILLS (main technical)
  final skills = const [
    // Core Stack First
    {"name": "FLUTTER", "icon": "assets/icons/flutter.png"},
    {"name": "DART", "icon": "assets/icons/dart.png"},
    {"name": "GETX", "icon": "assets/icons/getx.png"},
    {"name": "REST API", "icon": "assets/icons/rest_api.png"},
    {"name": "FIREBASE", "icon": "assets/icons/firebase.png"},
    {"name": "SUPABASE", "icon": "assets/icons/supabase.png"},

    // Programming Languages
    {"name": "PYTHON", "icon": "assets/icons/python.png"},
    {"name": "C", "icon": "assets/icons/c.png"},
    {"name": "C++", "icon": "assets/icons/c++.png"},

    // CS Fundamentals
    {"name": "OOP", "icon": "assets/icons/oop.png"},
    {"name": "ALGORITHMS", "icon": "assets/icons/algorithm.png"},
    {"name": "PROBLEM SOLVING", "icon": "assets/icons/problem_solving.png"},

    // Hardware / IoT
    {"name": "IOT", "icon": "assets/icons/iot.png"},

    // Tools & Collaboration
    {"name": "FIGMA", "icon": "assets/icons/figma.png"},
    {"name": "GIT", "icon": "assets/icons/git.png"},
    {"name": "GITHUB", "icon": "assets/icons/github.png"},
  ];

  // TECH STACK (for marquee)
  final List<String> techStack = const [
    "Flutter",
    "Dart",
    "GetX",
    "Provider",
    "Bloc",
    "Riverpod",
    "Firebase",
    "Supabase",
    "REST API",
    "GraphQL",
    "Node.js",
    "Django",
    "Python",
    "C++",
    "Figma",
    "Git",
    "CI/CD",
    "Stripe",
    "WebSockets",
    "Animations",
    "Clean Architecture",
    "MVVM",
  ];

  // EDUCATION
  final education = const [
    {
      "degree": "BSc in CSE",
      "institute": "Shanto-Mariam University of Creative Technology",
      "grad": "Expected Graduation: Nov 2026",
    },
  ];

  // WORK EXPERIENCE
  final workExperience = const [
    {
      "role": "Lead App Developer",
      "company": "Orpheus Private Limited",
      "duration": "03/2026 - Present",
      "tasks": [
        "Led the end-to-end development of high-performance, scalable mobile applications using Flutter.",
        "Designed and implemented robust application architecture, state management, and reusable components.",
        "Integrated RESTful APIs and third-party services while ensuring secure and reliable data communication.",
        "Led performance optimization initiatives, including caching, efficient API handling, and responsive UI implementation.",
        "Reviewed code, established development best practices, and guided team members to maintain high-quality and maintainable code.",
        "Collaborated with stakeholders to translate business requirements into scalable technical solutions.",
        "Implemented modern UI/UX patterns, animations, and responsive designs to deliver polished user experiences.",
        "Managed application releases, debugging, deployment, and production issue resolution across Android and iOS."
      ]
    },
    {
      "role": "Mid-Level Flutter Developer (Onsite)",
      "company": "Join Venture AI",
      "duration": "05/2025 - 02/2026",
      "tasks": [
        "Developed and maintained cross-platform mobile apps using Flutter & Dart.",
        "Integrated REST APIs, Firebase services, and AI-based modules.",
        "Collaborated with UI/UX designers and backend engineers to deliver pixel-perfect features."
      ],
    },
    {
      "role": "Software Developer (Remote)",
      "company": "Globalite Solutions, Malaysia",
      "duration": "03/2024 - 04/2025",
      "tasks": [
        "Developed and maintained multiple production-grade Flutter applications.",
        "Projects include: Expense Tracker, Mental Health Care Bot (GPT-4o), Ecommerce Platform.",
        "Worked with GetX, Firebase Auth, and secure data persistence."
      ],
    },
  ];

  // ACHIEVEMENTS
  final achievements = const [
    "Intra Dept Programming Competition - SMUCT - Champion",
    "North Western Programming Competition, Khulna - 7th",
    "ICPC Online Preliminary (2023-2024) - 1184 & 880",
    "Intra Dept Robo Soccer - SMUCT - Champion",
    "Intra Dept Project Showcase - SMUCT - Champion",
    "DUET Project Showcase 2023 - DUET (5th)",
  ];

  // SERVICES (what I offer)
  final List<Map<String, dynamic>> services = const [
    {
      "icon": "phone_android",
      "title": "Cross-Platform Apps",
      "desc":
          "Production-ready Flutter apps for Android & iOS with pixel-perfect UI, smooth animations, and scalable architecture.",
      "highlights": ["Android + iOS", "Offline-first", "60 FPS silky UI"],
    },
    {
      "icon": "api",
      "title": "API Integration",
      "desc":
          "Seamless REST & GraphQL integration with Firebase, Supabase, Django and Node backends — plus auth, caching, and realtime sync.",
      "highlights": ["REST / GraphQL", "Realtime sync", "Secure auth"],
    },
    {
      "icon": "smart_toy",
      "title": "AI-Powered Features",
      "desc":
          "Integrate GPT, vision APIs, and smart recommendations to turn your app from basic to intelligent and memorable.",
      "highlights": ["OpenAI / GPT-4o", "Vision + NLP", "Smart UX"],
    },
    {
      "icon": "architecture",
      "title": "Clean Architecture",
      "desc":
          "Maintainable code with MVVM, GetX, Bloc, or Riverpod — built to scale with your team and your product.",
      "highlights": ["MVVM / Clean", "Tested", "CI/CD ready"],
    },
    {
      "icon": "palette",
      "title": "UI/UX & Animations",
      "desc":
          "Figma-to-Flutter with custom animations, micro-interactions and shader effects that make your app feel alive.",
      "highlights": ["Figma ➜ Flutter", "Motion design", "Delight UX"],
    },
    {
      "icon": "rocket_launch",
      "title": "Launch & Support",
      "desc":
          "From Play Store & App Store submission to analytics, crash-free releases, and ongoing feature rollouts.",
      "highlights": ["Store deploy", "Analytics", "Post-launch support"],
    },
  ];

  // WORK PROCESS (how I work)
  final List<Map<String, String>> process = const [
    {
      "step": "01",
      "title": "Discover",
      "desc":
          "We align on goals, users, and success metrics. I ask the hard questions early so we ship the right thing.",
    },
    {
      "step": "02",
      "title": "Design",
      "desc":
          "Wireframes ➜ high-fidelity UI ➜ interactive prototype. Every pixel has a purpose.",
    },
    {
      "step": "03",
      "title": "Develop",
      "desc":
          "Clean architecture, version control, daily builds. You see progress every single week.",
    },
    {
      "step": "04",
      "title": "Deploy",
      "desc":
          "Store deployment, analytics, monitoring, and a smooth handoff — or continued support.",
    },
  ];

  // TESTIMONIALS (social proof)
  final List<Map<String, String>> testimonials = const [
    {
      "quote":
          "Shakil delivers pixel-perfect Flutter apps with animations that feel truly premium. Communication was smooth and delivery was ahead of schedule.",
      "name": "Team Lead",
      "role": "Join Venture AI",
    },
    {
      "quote":
          "Outstanding problem-solver. He integrated a complex AI pipeline into our mobile app and made it feel effortless for end-users.",
      "name": "Product Manager",
      "role": "mADestic Digital",
    },
    {
      "quote":
          "Reliable, proactive, and highly skilled. Shakil owns the product like a co-founder — not just another dev.",
      "name": "Engineering Manager",
      "role": "Globalite Solutions",
    },
  ];

  // FAQ
  final List<Map<String, String>> faq = const [
    {
      "q": "What is your typical project timeline?",
      "a":
          "Most MVPs ship in 4–8 weeks. Full production apps typically take 10–16 weeks. I'll give you a clear timeline after discovery.",
    },
    {
      "q": "Do you work on fixed price or hourly?",
      "a":
          "Both. For well-scoped projects I prefer fixed price. For evolving products or retainers, hourly works better.",
    },
    {
      "q": "Can you work with my existing team?",
      "a":
          "Absolutely. I plug in smoothly with designers, backend devs, PMs and QA — on Slack, Jira, Linear, Notion, whatever you use.",
    },
    {
      "q": "Do you also ship to the App Store & Play Store?",
      "a":
          "Yes. I handle the entire deployment pipeline: signing, store listings, screenshots, review, and post-launch updates.",
    },
    {
      "q": "Do you sign NDAs?",
      "a":
          "Yes, happy to sign NDAs before we dive into specifics of your product.",
    },
  ];

  // PROJECTS
  final List<Map<String, dynamic>> projects = const [
    {
      "name": "re:",
      "desc": "A next-gen social app for authentic sharing.",
      "image": "assets/projects/re.png",
      "category": "Social",
      "tech": [
        "Flutter",
        "Django REST Framework",
        "GetX",
        "SharedPreferences",
      ],
      "features": [
        "Real-time chatting",
        "Smart video reaction shares",
        "Auto delete of old media in 48 hours",
      ],
      "store": "https://apps.apple.com/us/app/re-social/id6754686897",
      "github": "https://github.com/S4K1L/REE-Social-Media.git",
      "date": "11/2025",
      "featured": true,
    },
    {
      "name": "Chakra Quiz",
      "desc": "A calming chakra assessment app with interactive quizzes.",
      "image": "assets/projects/chakra.png",
      "category": "Wellness",
      "tech": [
        "Flutter",
        "Django REST Framework",
        "GetX",
        "SharedPreferences",
      ],
      "features": [
        "Interactive chakra quiz with scoring",
        "Personalized results + tips",
        "Local progress persistence",
      ],
      "github": "https://github.com/S4K1L/Kunchi-Hidup.git",
      "date": "10/2025",
      "featured": true,
    },
    {
      "name": "App Rolling",
      "desc": "A sleek car rental UI concept with live tracking.",
      "image": "assets/projects/uber.png",
      "category": "Mobility",
      "tech": [
        "Flutter",
        "Node.js REST API",
        "GetX",
        "SharedPreferences",
      ],
      "features": [
        "Real-time vehicle tracking",
        "Animated booking flow",
        "Booking history & receipts",
      ],
      "github": "https://github.com/S4K1L/Uber.git",
      "date": "09/2025",
      "featured": true,
    },
    {
      "name": "Map'd",
      "desc": "A smart travel companion with AI route planning.",
      "image": "assets/projects/mapd.png",
      "category": "AI",
      "tech": [
        "Flutter",
        "Django REST Framework",
        "GetX",
        "SharedPreferences",
      ],
      "features": [
        "Offline maps & navigation",
        "AI trip suggestions",
        "Community chat & recommendations",
      ],
      "github": "https://github.com/S4K1L/Mapd.git",
      "date": "08/2025",
      "featured": true,
    },
    {
      "name": "The Clue",
      "desc": "A modern crypto learning app with bite-sized lessons.",
      "image": "assets/projects/theClue.png",
      "category": "Education",
      "tech": [
        "Flutter",
        "Django REST Framework",
        "GetX",
        "SharedPreferences",
      ],
      "features": [
        "Guided learning modules",
        "Progress tracking & quizzes",
        "Offline lesson caching",
      ],
      "store":
          "https://play.google.com/store/apps/details?id=com.corinnareibchen.crypto_education&pcampaignid=web_share",
      "github": "https://github.com/S4K1L/Crypto-Education.git",
      "date": "04/2025",
      "featured": true,
    },
    {
      "name": "Quick Bite",
      "desc":
          "A fast-paced food delivery app with real-time order tracking and a user-friendly interface.",
      "image": "assets/projects/quick_bite.png",
      "category": "eCommerce",
      "tech": ["Flutter", "Firebase", "GetX", "SharedPreferences"],
      "features": [
        "Real-time order tracking",
        "Personalized recommendations and tips",
        "Role-based access control"
      ],
      "github": "https://github.com/S4K1L/QUICK-BITES.git",
      "date": "07/2024",
      "featured": false,
    },
    {
      "name": "Grocery Master",
      "desc":
          "A comprehensive grocery shopping app with real-time inventory tracking and seamless checkout experience.",
      "image": "assets/projects/grocery_master.png",
      "category": "eCommerce",
      "tech": ["Flutter", "Firebase", "GetX", "Stripe API"],
      "features": [
        "Browse and search groceries with ease",
        "Real-time stock updates and availability",
        "Secure checkout"
      ],
      "github": "https://github.com/S4K1L/Grocery-Master.git",
      "date": "06/2024",
      "featured": false,
    },
    {
      "name": "CadeFit",
      "desc":
          "A fitness tracking and workout app designed to help users achieve their health goals and stay motivated.",
      "image": "assets/projects/cadeFit.png",
      "category": "Health",
      "tech": ["Flutter", "Firebase", "GetX", "SharedPreferences"],
      "features": [
        "Personalized workout plans",
        "Track fitness progress and milestones",
        "Set goals and get motivation"
      ],
      "github": "https://github.com/S4K1L/CadeFit.git",
      "date": "05/2024",
      "featured": false,
    }
  ];

  // Quick list of project categories for filter tabs
  List<String> get categories {
    final set = <String>{"All"};
    for (final p in projects) {
      final c = p["category"];
      if (c is String) set.add(c);
    }
    return set.toList();
  }

  // SELECTED GITHUB REPOSITORIES
  //
  // A curated subset, not a dump. The full list of 60 ran to near-duplicates
  // ("Music Player" / "Music Players", two portfolios, three IoT health
  // projects) and to repos already shown as featured projects above, which
  // buried the strong work. `View all on GitHub` covers the rest.
  static const int totalPublicRepos = 60;

  final List<Map<String, String>> githubRepos = const [
    // ── Client & production apps ──
    {
      "name": "Uber",
      "title": "App Rolling",
      "lang": "Dart",
      "desc": "Ride-hailing app with live tracking, booking flow and receipts."
    },
    {
      "name": "Crypto-Education",
      "title": "The Clue",
      "lang": "Dart",
      "desc": "Bite-sized crypto learning with lessons, quizzes and progress."
    },
    {
      "name": "Kunchi-Hidup",
      "title": "Chakra Quiz",
      "lang": "Dart",
      "desc": "Interactive chakra assessment with personalised results."
    },
    {
      "name": "Mapd",
      "title": "Map'd",
      "lang": "Dart",
      "desc": "Smart travel companion with AI route planning and offline maps."
    },
    {
      "name": "Trade-Logistics",
      "title": "Trade Logistics",
      "lang": "Dart",
      "desc": "End-to-end trade logistics and shipment tracking platform."
    },
    {
      "name": "MSI-Medicine-Management",
      "title": "MSI Medicine Management",
      "lang": "Dart",
      "desc": "Hospital medicine inventory and dispensing system."
    },
    {
      "name": "Apartment-Inspection",
      "title": "Apartment Inspection",
      "lang": "Dart",
      "desc": "Inspection reports with photos, checklists and PDF export."
    },
    {
      "name": "JR-Motos",
      "title": "JR Motos",
      "lang": "Dart",
      "desc": "Motorcycle service and booking platform for workshops."
    },
    {
      "name": "Salon-Seat",
      "title": "Salon Seat",
      "lang": "Dart",
      "desc": "Salon booking and reservation app with real-time availability."
    },
    {
      "name": "Best-Photo-Book",
      "title": "Best Photo Book",
      "lang": "Dart",
      "desc": "Design and order custom photo books straight from your gallery."
    },

    // ── AI & data ──
    {
      "name": "Mental-Health-Companion",
      "title": "Mental Health Companion",
      "lang": "Dart",
      "desc": "GPT-4o wellness chat with mood tracking and guided prompts."
    },
    {
      "name": "PillowTalk-AI",
      "title": "PillowTalk AI",
      "lang": "Dart",
      "desc": "AI conversation companion for bedtime stories and wellness."
    },
    {
      "name": "Tiktok-Dashboard",
      "title": "TikTok Dashboard",
      "lang": "Dart",
      "desc": "Creator analytics dashboard for TikTok metrics and growth."
    },

    // ── Commerce & civic ──
    {
      "name": "Smart-Checkout-System",
      "title": "Smart Checkout",
      "lang": "Dart",
      "desc": "Self-checkout POS with barcode scanning and payments."
    },
    {
      "name": "XPENSA",
      "title": "XPENSA",
      "lang": "Dart",
      "desc": "Expense tracking and task management in one clean app."
    },
    {
      "name": "Evoting-System",
      "title": "E-Voting System",
      "lang": "Dart",
      "desc": "Secure digital voting system with verified identities."
    },
    {
      "name": "Doctor-Appointment",
      "title": "Doctor Appointment",
      "lang": "Dart",
      "desc": "Book doctors, manage appointments and get reminders."
    },
    {
      "name": "Blood-Donation",
      "title": "Blood Donation",
      "lang": "Dart",
      "desc": "Find donors, request blood and track hospital requests."
    },
    {
      "name": "Event-Discovery",
      "title": "Event Discovery",
      "lang": "Dart",
      "desc": "Discover, book and share local events with friends."
    },
    {
      "name": "Match-Making-App",
      "title": "Match Making",
      "lang": "Dart",
      "desc": "Dating app with real-time chat and smart filters."
    },
    {
      "name": "Shakil-Portfolio",
      "title": "This Portfolio",
      "lang": "Dart",
      "desc": "The site you're reading — Flutter Web, custom design system."
    },

    // ── Beyond Flutter ──
    {
      "name": "custom-flutter-project",
      "title": "Custom Flutter CLI",
      "lang": "TypeScript",
      "desc": "CLI tooling to scaffold opinionated Flutter projects fast."
    },
    {
      "name": "Lost-and-Found-Portal",
      "title": "Lost & Found Portal",
      "lang": "Java",
      "desc": "JavaFX and MySQL lost-and-found system for campuses."
    },
    {
      "name": "RFID-Based-Attendance-and-Gate-System-for-SMUCT",
      "title": "RFID Attendance & Gate",
      "lang": "C++",
      "desc": "RFID scanner, Arduino, servo gate and Excel logging."
    },
    {
      "name": "IOT-Based-Health-Monitoring-Device",
      "title": "IoT Health Device",
      "lang": "C++",
      "desc": "Arduino-based wearable health monitoring device."
    },
    {
      "name": "IOT_Based_GreenHouse_Gerden_and_Agricultural_Monitoring_System",
      "title": "IoT Greenhouse",
      "lang": "C++",
      "desc": "Humidity, soil and temperature sensing with pump control."
    },
  ];

  String repoUrl(String repoName) => "https://github.com/S4K1L/$repoName";
}
