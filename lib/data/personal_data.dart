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
  final String address = "Uttara, Dhaka-1230, Bangladesh";
  final String role = "Software Engineer · Flutter Developer";
  final String availability = "Open to opportunities";

  final String intro =
      "Software engineer with production experience shipping cross-platform Flutter apps to the App Store and Google Play. Strengths: real-time features, subscriptions and payments, REST API integration and clean architecture with GetX. I have taken products from design to store release across social, travel, crypto education and retail/ERP.";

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
      "https://drive.google.com/file/d/16RoL7PjVmGWBWgdK6T5XpbE1X4FrLVGv/view?usp=sharing";

  // STATS (animated counters)
  // Figures a recruiter can verify from the links on this page. The previous
  // set claimed "150+ Projects Delivered" and "50+ Happy Clients" against
  // three years and sixty repositories.
  final List<Map<String, dynamic>> stats = const [
    {"value": 3, "suffix": "+", "label": "years shipping Flutter"},
    {"value": 60, "suffix": "+", "label": "Public repositories"},
    {"value": 3, "suffix": "", "label": "Companies shipped for"},
    {"value": 6, "suffix": "", "label": "Competitions won"},
  ];

  // ─── Portfolio page copy (design: smartduke.studio/demo/crew-colour) ───

  final String firstName = "Shakil";

  /// Name shown in the top-left brand lockup.
  final String brandName = "SHAKIL MAHMUD";
  final String heroGreeting = "Hi, I'm Shakil";
  final String heroIntro =
      "Software engineer shipping Flutter apps to the App Store and Google Play, from design to store release.";
  final String availabilityLine = "Taking new projects";
  final String timezone = "Dhaka";
  final int utcOffsetHours = 6;

  /// Figma-style "comment" callouts floating around the hero portrait.
  final List<Map<String, String>> heroNotes = const [
    {"text": "Flutter apps"},
    {"text": "API design"},
    {"text": "AI features"},
  ];

  /// Hero stat counters: value, suffix, label.
  final List<(int, String, String)> heroStats = const [
    (3, "+", "years shipping Flutter"),
    (100, "+", "projects shipped"),
    (22, "+", "happy clients"),
  ];

  final String clientsLabel = "Teams I've shipped with";
  final List<String> clients = const [
    "Orpheus",
    "Join Venture AI",
    "Globalite",
    "mADestic Digital",
    "Flutter",
    "Firebase",
    "Supabase",
    "GetX",
    "Django",
    "Figma",
  ];

  /// Work filter chips -> the project categories each one covers.
  final Map<String, List<String>> workFilters = const {
    "All": [],
    "Business": ["Business"],
    "Lifestyle": ["Social", "Wellness", "Health"],
    "Mobility & AI": ["Mobility", "AI", "Travel"],
    "Education": ["Education"],
    "eCommerce": ["eCommerce"],
    "Games": ["Games"],
  };

  final String aboutLead =
      "I'm Shakil, a software engineer. I ship cross-platform Flutter apps to the App Store and Google Play, with a focus on real-time features, subscriptions and payments, REST API integration and clean architecture with GetX. I've taken products from design to store release across social, travel, crypto education and retail/ERP.";

  final List<(String, String)> aboutFacts = const [
    ("Based in", "Uttara, Dhaka, Bangladesh"),
    ("Shipping since", "2023"),
    ("Currently", "Software Engineer, Orpheus"),
    ("Languages", "English · Bangla"),
    ("Education", "BSc in CSE, SMUCT"),
    ("Off duty", "Gaming & exploring new tech"),
  ];

  final List<String> aboutTools = const [
    "Flutter",
    "Dart",
    "GetX",
    "Bloc",
    "Riverpod",
    "REST APIs",
    "Firebase",
    "Supabase",
    "WebSockets",
    "C / C++",
    "MySQL",
    "Git & GitHub",
    "CI/CD",
    "App publication",
    "IoT",
    "Robotics",
    "AI integration",
    "UX design",
    "Figma-to-Flutter",
    "Problem solving",
  ];

  /// Four service rows (title, text, detail points, chips, tone 1-6).
  final List<Map<String, dynamic>> serviceTiles = const [
    {
      "title": "Mobile apps",
      "text":
          "Production-ready Flutter apps for Android & iOS with pixel-perfect UI.",
      "items": ["Android + iOS", "POS & ERP", "Store releases"],
      "points": [
        "One Flutter codebase for both stores",
        "Clean architecture with scalable state",
        "Release to App Store and Google Play",
      ],
      "tone": 2,
    },
    {
      "title": "APIs",
      "text":
          "REST & GraphQL integration with Firebase, Supabase, Django and Node.",
      "items": ["REST", "Realtime", "Secure auth"],
      "points": [
        "Real-time chat and live reactions",
        "Push notifications and third-party SDKs",
        "Authentication, caching and sync",
      ],
      "tone": 1,
    },
    {
      "title": "AI",
      "text":
          "GPT, vision APIs and smart recommendations that make an app feel intelligent.",
      "items": ["GPT-4o", "Vision + NLP", "Smart UX"],
      "points": [
        "In-app chatbot with live answers",
        "Recommendations shaped to each user",
        "Premium access with subscriptions",
      ],
      "tone": 4,
    },
    {
      "title": "UI & motion",
      "text": "Figma-to-Flutter with custom animations and micro-interactions.",
      "items": ["Figma ➜ Flutter", "Motion", "Delight"],
      "points": [
        "Figma designs rebuilt pixel for pixel",
        "Custom transitions and micro-interactions",
        "Layouts that adapt to every screen",
      ],
      "tone": 3,
    },
  ];

  /// What each process step hands over (shown under the divider on its card).
  final List<String> processOutputs = const [
    "Goals · Scope · Plan",
    "Wireframes · Prototype",
    "Flutter · APIs · Tests",
    "Stores · Analytics · Support",
  ];

  /// Testimonial tile tones (2 = blue, 4 = pink, 3 = lime).
  final List<int> testimonialTones = const [2, 4, 3];

  // TECH STACK (for marquee)
  final List<String> techStack = const [
    "Flutter",
    "Dart",
    "GetX",
    "Provider",
    "BLoc",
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
      "grad": "11/2022 - Pending",
      "place": "Bangladesh",
    },
  ];

  final List<(String, String)> languages = const [
    ("English", "Professional proficiency"),
    ("Bangla", "Native or bilingual"),
  ];

  final List<String> interests = const [
    "Gaming, a hobby that sharpens strategic thinking and problem-solving",
    "Exploring new technologies and innovations in software development",
  ];

  // WORK EXPERIENCE
  final workExperience = const [
    {
      "role": "Software Engineer (Onsite)",
      "company": "Orpheus Private Limited",
      "duration": "05/2026 - Present",
      "place": "Dhaka, Bangladesh",
      "about": "Business software products (POS and ERP)",
      "tasks": [
        "Lead technical strategy and delivery of PharmaCare POS and Dynamic POS (supershop/retail).",
        "Design system architecture across Flutter, Firebase and REST backends; guide the team on code quality.",
        "Delivered production POS products for pharmacy and retail operations.",
      ],
    },
    {
      "role": "Mid-Level Flutter Developer (Onsite)",
      "company": "Join Venture AI",
      "duration": "05/2025 - 04/2026",
      "place": "Bangladesh",
      "about": "A company specializing in mobile application development",
      "tasks": [
        "Built and maintained cross-platform Android and iOS apps with Flutter and Dart, with a focus on smooth performance and modern UI/UX.",
        "Integrated REST APIs, Firebase services and third-party SDKs for scalable, secure mobile solutions.",
        "Worked with designers, backend engineers and product teams to ship releases, including re: social, TheClue and Map'D.",
      ],
    },
    {
      "role": "Software Developer (Remote)",
      "company": "Globalite Solutions",
      "duration": "10/2023 - 03/2025",
      "place": "Malaysia",
      "about": "A remote software development company",
      "tasks": [
        "Engineered and maintained robust Flutter applications, directly boosting user retention and engagement metrics.",
        "Optimized application performance and state management to significantly reduce load times and improve fluidity.",
        "Expanded app ecosystems by seamlessly integrating multiple RESTful APIs and third-party services.",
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
  ///
  /// "url" is a live site; without one a card opens "store", then "github".
  /// A project without an "image" gets a typographic cover.
  final List<Map<String, dynamic>> projects = const [
    {
      "name": "Orbin",
      "desc":
          "One POS and management app for every kind of shop, in Bangla and English. Keeps selling offline and syncs later.",
      "image": "assets/projects/orbin.jpg",
      "category": "Business",
      "url": "https://orbin.online/",
      "date": "2026",
    },
    {
      "name": "PharmaCare",
      "desc":
          "Pharmacy POS with stock, batches and expiry. Now part of Orbin.",
      "image": "assets/projects/pharmacare.jpg",
      "category": "Business",
      "url": "https://pharmacarepos.orpheusit.com/",
      "date": "2026",
    },
    {
      "name": "BUBU",
      "desc":
          "An offline-first puzzle and learning game for children aged 3 to 7, in English and Bangla.",
      "image": "assets/projects/bubu.jpg",
      "category": "Games",
    },
    {
      "name": "re:",
      "desc": "Social interactivity through real-time communication.",
      "image": "assets/projects/re.png",
      "category": "Social",
      "tech": [
        "Flutter",
        "Django REST Framework",
        "GetX",
        "SharedPreferences",
      ],
      "features": [
        "Real-time chat with invitations via Twilio",
        "Live reactions on video or image",
        "Push notifications using OneSignal",
      ],
      "store": "https://apps.apple.com/us/app/re-social/id6754686897",
      "date": "09/2025",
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
      "desc":
          "A travel-focused social app built around an interactive world map.",
      "image": "assets/projects/mapd.png",
      "category": "Travel",
      "tech": [
        "Flutter",
        "Django REST Framework",
        "GetX",
        "SharedPreferences",
      ],
      "features": [
        "Interactive world-map features for user engagement",
        "Responsive Flutter UI",
        "Clean architecture with scalable state management",
      ],
      "github": "https://github.com/S4K1L/Mapd.git",
      "date": "12/2025",
      "featured": true,
    },
    {
      "name": "The Clue",
      "desc":
          "AI-powered crypto education with live classes and a smart chatbot.",
      "image": "assets/projects/theClue.png",
      "category": "Education",
      "tech": [
        "Flutter",
        "Django REST Framework",
        "GetX",
        "SharedPreferences",
      ],
      "features": [
        "Live classes, course management and video-based learning",
        "Intelligent chatbot with real-time AI support",
        "Subscriptions via RevenueCat, secure payments and premium access",
      ],
      "store":
          "https://play.google.com/store/apps/details?id=com.corinnareibchen.crypto_education&pcampaignid=web_share",
      "github": "https://github.com/S4K1L/Crypto-Education.git",
      "date": "10/2025",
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
  static const int totalPublicRepos = 66;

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
      "desc": "Travel social app built around an interactive world map."
    },
    {
      "name": "Digital-Khata",
      "title": "Digital Khata",
      "lang": "Dart",
      "desc": "A due ledger for grocery shops that works like the paper one."
    },
    {
      "name": "Inventory-POS-System---Nexora",
      "title": "Nexora POS",
      "lang": "Dart",
      "desc": "Inventory and point-of-sale system."
    },
    {
      "name": "DakBox---Agentic-Bot",
      "title": "DakBox",
      "lang": "Python",
      "desc": "An agentic bot written in Python."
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
