class PersonalData {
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
  final List<Map<String, dynamic>> stats = const [
    {"value": 3, "suffix": "+", "label": "Years of Experience"},
    {"value": 150, "suffix": "+", "label": "Projects Delivered"},
    {"value": 50, "suffix": "+", "label": "Happy Clients"},
    {"value": 6, "suffix": "", "label": "Competitions Won"},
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
      "role": "Mid-Level Flutter Developer (Onsite)",
      "company": "Join Venture AI (Betopia Group)",
      "duration": "08/2025 - Present",
      "tasks": [
        "Developed and maintained cross-platform mobile apps using Flutter & Dart.",
        "Integrated REST APIs, Firebase services, and AI-based modules.",
        "Collaborated with UI/UX designers and backend engineers to deliver pixel-perfect features."
      ],
    },
    {
      "role": "Mobile App Developer (Remote)",
      "company": "mADestic Digital",
      "duration": "04/2025 - 08/2025",
      "tasks": [
        "Built a high-performance mobile app",
        "Implemented caching, performance optimization, and intuitive UI design.",
        "Integrated multiple RESTful APIs and modern animations."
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
      "role": "Betopia Group",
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

  // ALL GITHUB REPOSITORIES (60 public non-fork repos)
  final List<Map<String, String>> githubRepos = const [
    {"name": "Salon-Seat", "title": "Salon Seat", "lang": "Dart", "desc": "Salon seat booking & reservation app with real-time availability."},
    {"name": "Super-Nova-Bot", "title": "Super Nova Bot", "lang": "Other", "desc": "Automation bot for productivity and chat workflows."},
    {"name": "Trade-Logistics", "title": "Trade Logistics", "lang": "Dart", "desc": "End-to-end trade logistics & shipment tracking platform."},
    {"name": "Colone-Connection", "title": "Colone Connection", "lang": "Dart", "desc": "Community connection app for neighborhoods and local groups."},
    {"name": "Shakil-Portfolio", "title": "Shakil Portfolio", "lang": "Dart", "desc": "This very portfolio — built with Flutter Web and neon aesthetics."},
    {"name": "Match-Making-App", "title": "Match Making", "lang": "Dart", "desc": "Dating & match-making app with real-time chat and smart filters."},
    {"name": "MSI-Medicine-Management", "title": "MSI Medicine Management", "lang": "Dart", "desc": "Hospital medicine inventory & dispensing management system."},
    {"name": "Tiktok-Dashboard", "title": "TikTok Dashboard", "lang": "Dart", "desc": "Creator analytics dashboard for TikTok metrics and growth."},
    {"name": "Best-Photo-Book", "title": "Best Photo Book", "lang": "Dart", "desc": "Create, design and order custom photo books from your gallery."},
    {"name": "Event-Discovery", "title": "Event Discovery", "lang": "Dart", "desc": "Discover, book and share local events with friends."},
    {"name": "RADEEF", "title": "RADEEF", "lang": "Other", "desc": "Client project — secure, scalable mobile experience."},
    {"name": "Uber", "title": "App Rolling (Uber Clone)", "lang": "Dart", "desc": "Ride-hailing app with live tracking, booking flow and receipts."},
    {"name": "PillowTalk-AI", "title": "PillowTalk AI", "lang": "Dart", "desc": "AI conversation companion for bedtime stories and wellness."},
    {"name": "JR-Motos", "title": "JR Motos", "lang": "Dart", "desc": "Motorcycle service and booking platform for workshops."},
    {"name": "Crypto-Education", "title": "The Clue (Crypto Education)", "lang": "Dart", "desc": "Bite-sized crypto learning with lessons, quizzes & progress."},
    {"name": "Kunchi-Hidup", "title": "Chakra Quiz", "lang": "Dart", "desc": "Interactive chakra assessment quiz with personalized results."},
    {"name": "Mapd", "title": "Map'd", "lang": "Dart", "desc": "Smart travel companion with AI route planning & offline maps."},
    {"name": "S4K1L", "title": "S4K1L Profile", "lang": "Other", "desc": "GitHub profile README — personal brand & highlights."},
    {"name": "CadeFit", "title": "CadeFit", "lang": "Dart", "desc": "Fitness tracker with personalized workout plans and goals."},
    {"name": "custom-flutter-project", "title": "Custom Flutter CLI", "lang": "TypeScript", "desc": "CLI tooling to scaffold custom Flutter projects fast."},
    {"name": "XPENSA", "title": "XPENSA", "lang": "Dart", "desc": "Expense tracking and task manager in one clean app."},
    {"name": "Smart-Checkout-System", "title": "Smart Checkout", "lang": "Dart", "desc": "Self-checkout POS system with barcode scanning & payments."},
    {"name": "Lost-and-Found-Portal", "title": "Lost & Found Portal", "lang": "Java", "desc": "JavaFX + MySQL lost & found system for campuses."},
    {"name": "Pet-Emergency", "title": "Pet Emergency", "lang": "Dart", "desc": "Emergency care, nearby vets & rescue contacts for pets."},
    {"name": "Apartment-Inspection", "title": "Apartment Inspection", "lang": "Dart", "desc": "Inspection reports with photos, checklists and PDF export."},
    {"name": "Airline-Review", "title": "Airline Review", "lang": "Other", "desc": "Crowdsourced airline & airport review platform."},
    {"name": "Notes", "title": "Notes", "lang": "Other", "desc": "Fast, secure notes with tags, search and encryption."},
    {"name": "Music-Players", "title": "Music Players", "lang": "Dart", "desc": "Clean, minimal music player with offline playlists."},
    {"name": "Mental-Health-Companion", "title": "Mental Health Companion", "lang": "Dart", "desc": "GPT-4o powered mental wellness chat, mood tracking & tips."},
    {"name": "SiManja", "title": "SiManja", "lang": "Dart", "desc": "Smart task manager with priorities, reminders and streaks."},
    {"name": "Love-Bytes", "title": "Love Bytes", "lang": "Other", "desc": "Couples app — shared notes, memories and private chat."},
    {"name": "Evoting-System", "title": "E-Voting System", "lang": "Dart", "desc": "Secure digital voting system with verified identities."},
    {"name": "Music-Player", "title": "Music Player", "lang": "Other", "desc": "Lightweight offline music player with equalizer."},
    {"name": "SMUCT_Pipilika_WebView", "title": "SMUCT Pipilika", "lang": "Dart", "desc": "University portal WebView wrapper with native shell."},
    {"name": "Shakil-Mahmud-Portfolio", "title": "Portfolio (Legacy)", "lang": "Dart", "desc": "Previous iteration of my developer portfolio."},
    {"name": "Doctor-Appointment", "title": "Doctor Appointment", "lang": "Dart", "desc": "Book doctors, manage appointments, and get reminders."},
    {"name": "WhatsApp_Clone", "title": "WhatsApp Clone", "lang": "Dart", "desc": "Full chat clone with auth, realtime messages & media."},
    {"name": "Blood-Donation", "title": "Blood Donation", "lang": "Dart", "desc": "Find donors, request blood, and track hospital requests."},
    {"name": "Student_Management_System", "title": "Student Management", "lang": "Dart", "desc": "Complete student, staff & class management system."},
    {"name": "UiTM-Go", "title": "UiTM Go", "lang": "Dart", "desc": "University campus navigator and student utility app."},
    {"name": "Spark", "title": "Spark", "lang": "Other", "desc": "Experimental Flutter animations and micro-interactions."},
    {"name": "QUICK-BITES", "title": "Quick Bites", "lang": "Dart", "desc": "Food delivery app with real-time tracking and role-based access."},
    {"name": "shakil_app_dev", "title": "Shakil App Dev", "lang": "Dart", "desc": "Personal brand app — portfolio, contact and resume."},
    {"name": "Car-Save", "title": "Car Save", "lang": "Dart", "desc": "Car maintenance, service logs and fuel tracking."},
    {"name": "Grocery-Master", "title": "Grocery Master", "lang": "Dart", "desc": "Grocery shopping app with inventory & Stripe checkout."},
    {"name": "Code_Force_Webview_App", "title": "Codeforces WebView", "lang": "Other", "desc": "Flutter WebView wrapper for the Codeforces platform."},
    {"name": "Save_Money", "title": "Save Money", "lang": "Other", "desc": "Personal finance tracker with budgets and savings goals."},
    {"name": "Ecommerce_App_UI", "title": "eCommerce UI", "lang": "Other", "desc": "Beautiful e-commerce UI kit with modern components."},
    {"name": "Blushing_Beauty_Ecommerce_App", "title": "Blushing Beauty", "lang": "Other", "desc": "Beauty e-commerce — Flutter, GetX, REST API, MySQL, PHP."},
    {"name": "Responsive_ui_Flutter", "title": "Responsive UI Kit", "lang": "Other", "desc": "Responsive Flutter layouts for mobile, tablet and desktop."},
    {"name": "IOT-Based-Health-Monitoring-Device", "title": "IoT Health Device", "lang": "C++", "desc": "Arduino-based wearable health monitoring device."},
    {"name": "_INxCompetitive_App", "title": "INx Competitive", "lang": "Dart", "desc": "Competitive programming tracker, problems and leaderboard."},
    {"name": "Pocker_Chatting_App", "title": "Pocket Chat", "lang": "Dart", "desc": "Minimal chatting app with realtime messages."},
    {"name": "RFID-Based-Attendance-and-Gate-System-for-SMUCT", "title": "RFID Attendance & Gate", "lang": "C++", "desc": "RFID scanner + Arduino + servo gate + Excel logging for SMUCT."},
    {"name": "Team_CyberNet-Robo_Soccer", "title": "Robo Soccer", "lang": "C++", "desc": "CyberNet robo-soccer bot — Arduino + motor control."},
    {"name": "Programming_Language", "title": "Programming Language Studies", "lang": "C++", "desc": "Deep dive into programming language fundamentals."},
    {"name": "Python-Project-1-HashCode-and-Decode", "title": "HashCode & Decode", "lang": "Python", "desc": "Python utility to encode/decode strings with hashing."},
    {"name": "A-Pioneering-Guardian-for-Women-Everywhere", "title": "Women Guardian", "lang": "C++", "desc": "IoT safety wearable for women with emergency alerts."},
    {"name": "IOT-Based-Health-Monitoring-System", "title": "IoT Health System", "lang": "C++", "desc": "IoT health monitoring with sensors and live dashboard."},
    {"name": "IOT_Based_GreenHouse_Gerden_and_Agricultural_Monitoring_System", "title": "IoT Greenhouse", "lang": "C++", "desc": "Smart greenhouse — humidity, soil, temperature & pump control."},
  ];

  String repoUrl(String repoName) => "https://github.com/S4K1L/$repoName";
}
