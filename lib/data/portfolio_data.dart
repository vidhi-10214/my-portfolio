import 'package:flutter/material.dart';

import '../core/constants/app_icons.dart';
import '../core/utils/section_navigator.dart';
import '../models/content_models.dart';
import '../models/project.dart';

/// Every string, number and link on the site, kept out of the widget tree so
/// the sections stay purely presentational.
abstract final class PortfolioData {
  // ── Identity & contact ────────────────────────────────────────────────────
  static const String name = 'Ankita Saxena';
  static const String pageTitle =
      'Ankita Saxena — Flutter Engineer Building AI-Powered Mobile Experiences';
  static const String email = 'ankitasaxena10214@gmail.com';
  static const String emailUrl = 'mailto:$email';
  static const String linkedIn = 'https://linkedin.com/in/saxena-ankita';
  static const String location = 'Noida, Uttar Pradesh';

  // ── Hero ──────────────────────────────────────────────────────────────────
  static const String availability =
      'Available — Software Engineer at Quokka Labs';
  static const String headlineLead = 'Flutter engineer building ';
  static const String headlineAccent = 'AI-powered';
  static const String headlineTail = ' mobile experiences';
  static const String heroSubtitle =
      'I design, architect, and ship production-grade mobile applications '
      'using Flutter — specialising in Clean Architecture, BLoC state '
      'management, AI integration, and cross-platform delivery on iOS and '
      'Android.';

  static const List<(String, String)> heroStats = [
    ('4+', 'Years experience'),
    ('6+', 'Apps shipped'),
    ('1,500+', 'Users served'),
  ];

  /// The hero's code card, tokenised so it can be syntax-coloured.
  static const List<List<CodeToken>> heroCode = [
    [CodeToken('// run_the_day_streaming.dart', CodeTokenType.comment)],
    [
      CodeToken('class ', CodeTokenType.keyword),
      CodeToken('CameraChannel', CodeTokenType.function),
      CodeToken(' {'),
    ],
    [
      CodeToken('  '),
      CodeToken('static const', CodeTokenType.keyword),
      CodeToken(' platform ='),
    ],
    [
      CodeToken('    MethodChannel('),
      CodeToken("'rtd/camera'", CodeTokenType.string),
      CodeToken(');'),
    ],
    [],
    [
      CodeToken('  '),
      CodeToken('Future', CodeTokenType.keyword),
      CodeToken('<'),
      CodeToken('void', CodeTokenType.keyword),
      CodeToken('> '),
      CodeToken('startSRTStream', CodeTokenType.function),
      CodeToken('() '),
      CodeToken('async', CodeTokenType.keyword),
      CodeToken(' {'),
    ],
    [
      CodeToken('    '),
      CodeToken('await', CodeTokenType.keyword),
      CodeToken(' platform.invokeMethod('),
    ],
    [
      CodeToken('      '),
      CodeToken("'startStream'", CodeTokenType.string),
      CodeToken(');'),
    ],
    [
      CodeToken('    '),
      CodeToken('// auto-persist on network loss', CodeTokenType.comment),
    ],
    [CodeToken('  }')],
    [CodeToken('}')],
  ];

  // ── Snapshot metrics ──────────────────────────────────────────────────────
  static final List<Metric> metrics = [
    Metric(icon: AppIcons.clock, value: '4+', label: 'Years of experience'),
    Metric(
      icon: AppIcons.phone,
      value: '6+',
      label: 'Apps shipped to production',
    ),
    Metric(
      icon: AppIcons.layers,
      value: '3',
      label: 'Verticals — FinTech, SportsTech, HealthTech',
    ),
    Metric(
      icon: AppIcons.users,
      value: '1,500+',
      label: 'Users across live apps',
    ),
    Metric(
      icon: AppIcons.aperture,
      value: '30%',
      label: 'Drop in support queries via AI chatbot',
    ),
  ];

  // ── About ─────────────────────────────────────────────────────────────────
  static final List<RichLine> aboutParagraphs = [
    RichLine([
      const TextSpanPart('I started in a '),
      const TextSpanPart('Diploma in Information Technology', bold: true),
      const TextSpanPart(
        ' program, the kind of track that teaches you to care about how things '
        'actually work under the hood. That instinct followed me through an '
        'internship, into my first production releases, and now into systems '
        'serving thousands of users.',
      ),
    ]),
    RichLine([
      const TextSpanPart("Today I'm a "),
      const TextSpanPart('Software Engineer at Quokka Labs', bold: true),
      const TextSpanPart(
        ', where I own Flutter applications end-to-end — architecture, native '
        'iOS integration, and AI-powered features — not just the screens. I '
        'completed my ',
      ),
      const TextSpanPart('MCA with a 9.3 CGPA', bold: true),
      const TextSpanPart(
        ' alongside full-time engineering work, because I wanted the theory to '
        'catch up with what I was already shipping.',
      ),
    ]),
    RichLine.plain(
      'What pulls me forward now is the intersection of mobile engineering and '
      "AI: building products that don't just display data, but reason about it "
      '— chatbots that resolve real support load, streaming pipelines that feed '
      'AI recognition systems, and recommendation logic that ships in apps with '
      'real users on both app stores. That curiosity runs past the app layer '
      'too: I fine-tuned a RoBERTa model for named-entity recognition to '
      'understand how the models I integrate are actually trained.',
    ),
  ];

  static const List<RailEntry> rail = [
    RailEntry(
      year: '2021',
      title: 'Flutter Development Intern',
      subtitle: 'Softpro India, Lucknow',
    ),
    RailEntry(
      year: '2022 — 2023',
      title: 'Associate Software Engineer',
      subtitle: 'Singsys Pvt Ltd — FinTech, HealthTech',
    ),
    RailEntry(
      year: '2024 — Present',
      title: 'Software Engineer',
      subtitle: 'Quokka Labs LLP, Noida',
    ),
  ];

  // ── Projects ──────────────────────────────────────────────────────────────
  static const String projectsTitle = 'Production applications, end to end';
  static const String projectsDesc =
      'Seven shipped products spanning sports-tech, AI streaming, social, '
      'mental health, and fintech — each owned from architecture through store '
      'deployment — plus a machine-learning pipeline built end to end in '
      'Python.';

  static const String _playRunTheDay =
      'https://play.google.com/store/search?q=Run+the+day&c=apps&hl=en_IN';
  static const String _appStoreRunTheDay =
      'https://apps.apple.com/us/app/run-the-day-formerly-eseo/id1589957665';
  static const String _playRhubarb =
      'https://play.google.com/store/apps/details?id=com.rhubarbslabs.rhubarb&hl=en_IN';
  static const String _appStoreRhubarb =
      'https://apps.apple.com/us/app/rhubarb-garden-ai-superapp/id6474530874';
  static const String _playMyWeb =
      'https://play.google.com/store/apps/details?id=com.mywebapp.android&hl=en_IN';
  static const String playAiTaskAutomator =
      'https://play.google.com/store/apps/details?id=com.ai_task.ai_task_automator';

  static final List<Project> projects = [
    Project(
      name: 'Run the Day',
      tagline: 'Race management platform — GPS smart timing engine',
      status: ProjectStatus.live,
      statusLabel: 'LIVE — ANDROID & IOS',
      shortStatusLabel: 'LIVE',
      isFeatured: true,
      tags: const ['Flutter', 'GPS SDK', 'BLoC', 'Firebase', 'REST APIs'],
      modalTags: const ['Flutter', 'GPS SDK', 'BLoC', 'Firebase'],
      details: const [
        ProjectDetail(
          label: 'Challenge',
          text: 'Race organizers relied on fully manual stopwatch timing — '
              'slow, error-prone, and unable to scale with participant count.',
        ),
        ProjectDetail(
          label: 'Solution',
          text: 'Built a geofenced GPS smart-timing engine with auto-trigger '
              'detection, live split times, and a real-time leaderboard, '
              'alongside a manual-timing fallback mode.',
        ),
        ProjectDetail(
          label: 'Architecture',
          text: 'Flutter + BLoC for state, geofence event streams feeding a '
              'timing-calculation domain layer, synced to Firebase in real time.',
        ),
      ],
      impact: const [
        ImpactStat(value: '+40%', label: 'Timing accuracy vs. manual'),
        ImpactStat(value: '−50%', label: 'Result calculation time'),
        ImpactStat(value: '1,500+', label: 'Android + iOS users'),
      ],
      modalStats: const ['+40% timing accuracy', '1,500+ users'],
      links: [
        StoreLink(
          label: 'Play Store',
          icon: AppIcons.playStore,
          url: _playRunTheDay,
        ),
        StoreLink(
          label: 'App Store',
          icon: AppIcons.appStore,
          url: _appStoreRunTheDay,
        ),
      ],
    ),
    Project(
      name: 'Run the Day — Streaming',
      tagline: 'Native Swift capture feeding an AI face-recognition pipeline',
      status: ProjectStatus.testflight,
      statusLabel: 'TESTFLIGHT — CLIENT ACCESS',
      shortStatusLabel: 'TESTFLIGHT',
      isFeatured: true,
      tags: const [
        'Flutter',
        'Swift',
        'Platform Channels',
        'SRT',
        'HTTPS Streaming',
      ],
      modalTags: const ['Flutter', 'Swift', 'SRT', 'Platform Channels'],
      details: const [
        ProjectDetail(
          label: 'Challenge',
          text: 'The race-vision feature needed low-latency live video from the '
              'iOS camera reaching a backend AI recognition pipeline reliably, '
              'even on flaky networks.',
        ),
        ProjectDetail(
          label: 'Solution',
          text: 'Bridged Flutter UI to native Swift camera capture via platform '
              'channels, streaming over SRT and HTTPS with auto-persistence on '
              'network loss and seamless reconnect sync.',
        ),
        ProjectDetail(
          label: 'Architecture',
          text: 'MethodChannel bridge for capture control, native AVFoundation '
              'session on the Swift side, dual-protocol stream handoff to the '
              'AI backend.',
        ),
      ],
      impact: const [
        ImpactStat(value: '+35%', label: 'Streaming stability'),
        ImpactStat(value: '2', label: 'Protocols — SRT + HTTPS'),
      ],
      modalStats: const ['+35% stream stability', 'SRT + HTTPS'],
      links: [
        StoreLink(
          label: 'TestFlight — Client Access Only',
          icon: AppIcons.appStore,
        ),
      ],
      modalLinks: [
        StoreLink(label: 'Client Access Only', icon: AppIcons.appStore),
      ],
    ),
    Project(
      name: 'Rhubarb',
      tagline: 'AI gardening social platform',
      status: ProjectStatus.live,
      statusLabel: 'LIVE — ANDROID & IOS',
      shortStatusLabel: 'LIVE',
      isFeatured: true,
      tags: const [
        'Flutter',
        'OpenAI API',
        'Firebase',
        'Mixpanel',
        'Social Login',
      ],
      modalTags: const ['Flutter', 'OpenAI API', 'Firebase', 'Mixpanel'],
      details: const [
        ProjectDetail(
          label: 'Challenge',
          text: 'A growing gardening community generated more plant-care '
              'questions than a support team could realistically resolve.',
        ),
        ProjectDetail(
          label: 'Solution',
          text: 'Integrated an OpenAI-powered chatbot with weather-aware plant '
              'care recommendations directly into the social feed experience.',
        ),
        ProjectDetail(
          label: 'Architecture',
          text: 'OpenAI API calls orchestrated through a service layer, weather '
              'data merged into prompt context, Mixpanel tracking on engagement '
              'events.',
        ),
      ],
      impact: const [
        ImpactStat(value: '−30%', label: 'Unresolved user queries'),
        ImpactStat(value: '1,100+', label: 'Downloads, Android + iOS'),
      ],
      modalStats: const ['−30% support queries', '1,100+ downloads'],
      links: [
        StoreLink(
          label: 'Play Store',
          icon: AppIcons.playStore,
          url: _playRhubarb,
        ),
        StoreLink(
          label: 'App Store',
          icon: AppIcons.appStore,
          url: _appStoreRhubarb,
        ),
      ],
    ),
    Project(
      name: 'PHI Named Entity Recognition',
      tagline: 'Fine-tuned RoBERTa pipeline for sensitive-entity detection',
      status: ProjectStatus.research,
      statusLabel: 'MACHINE LEARNING — PYTHON',
      shortStatusLabel: 'ML PROJECT',
      isFeatured: true,
      tags: const [
        'Python',
        'Hugging Face Transformers',
        'RoBERTa',
        'NLP',
      ],
      modalTags: const ['Python', 'Hugging Face', 'RoBERTa', 'NLP'],
      details: const [
        ProjectDetail(
          label: 'Challenge',
          text: 'Free-text records carry protected health information — names, '
              'addresses, dates — that has to be located before the data can '
              'safely move anywhere downstream.',
        ),
        ProjectDetail(
          label: 'Solution',
          text: 'Fine-tuned a RoBERTa token-classification model on generated '
              'synthetic datasets, so the training loop never touched real '
              'patient data.',
        ),
        ProjectDetail(
          label: 'Architecture',
          text: 'Hugging Face Transformers for training and inference, with '
              'preprocessing, tokenisation, and BIO tag alignment feeding an '
              'end-to-end entity-extraction pipeline.',
        ),
      ],
      impact: const [
        ImpactStat(value: '3+', label: 'PHI entity types detected'),
        ImpactStat(value: '100%', label: 'Synthetic training data'),
      ],
      modalStats: const ['RoBERTa fine-tune', 'BIO tagging + inference'],
      links: [
        StoreLink(label: 'Research Project — Python', icon: AppIcons.cpu),
      ],
      modalLinks: [
        StoreLink(label: 'Research Project', icon: AppIcons.cpu),
      ],
    ),
    Project(
      name: 'My Web',
      tagline: 'Offline-first multimedia journaling timeline',
      status: ProjectStatus.live,
      statusLabel: 'LIVE — ANDROID, IOS SOON',
      shortStatusLabel: 'LIVE',
      isFeatured: true,
      tags: const ['Flutter', 'ObjectBox'],
      details: const [
        ProjectDetail(
          label: 'Challenge',
          text: 'Journaling needed to work fully offline with nested timeline '
              'threads and heavy multimedia — images, audio, video, PDFs — '
              'without lag.',
        ),
        ProjectDetail(
          label: 'Solution',
          text: 'Replaced a SQLite-based local store with ObjectBox, validated '
              'through on-device profiling against real usage patterns.',
        ),
        ProjectDetail(
          label: 'Architecture',
          text: 'Local-first object database, nested thread model for timeline '
              'entries, lazy media loading for large attachments.',
        ),
      ],
      impact: const [
        ImpactStat(value: '−40%', label: 'Data read latency vs. SQLite'),
      ],
      modalStats: const ['−40% data read latency', 'vs. SQLite'],
      links: [
        StoreLink(
          label: 'Play Store',
          icon: AppIcons.playStore,
          url: _playMyWeb,
        ),
        StoreLink(label: 'iOS — Coming Soon', icon: AppIcons.appStore),
      ],
    ),
    Project(
      name: 'PERMA Well-Being',
      tagline: 'Mental health app with mood tracking & gamified CBT',
      status: ProjectStatus.region,
      statusLabel: 'SINGAPORE MARKET ONLY',
      shortStatusLabel: 'SINGAPORE',
      isFeatured: true,
      tags: const ['Flutter', 'Firebase', 'BLoC', 'Data Visualisation'],
      modalTags: const ['Flutter', 'Firebase', 'BLoC', 'Data Viz'],
      details: const [
        ProjectDetail(
          label: 'Challenge',
          text: 'Mood-tracking screens with heavy data visualisation were '
              'loading slowly, hurting the moment-to-moment feel of a wellness '
              'app.',
        ),
        ProjectDetail(
          label: 'Solution',
          text: 'Restructured state handling with BLoC to cut unnecessary '
              'rebuilds across chart-heavy and gamified CBT activity screens.',
        ),
        ProjectDetail(
          label: 'Architecture',
          text: 'BLoC-driven presentation layer, Firebase-backed mood history, '
              'chart rendering decoupled from data-fetch cycles.',
        ),
      ],
      impact: const [
        ImpactStat(value: '−20%', label: 'Average screen load time'),
      ],
      modalStats: const ['−20% screen load time', 'Singapore market'],
      links: [
        StoreLink(
          label: 'Available for Singapore Audience Only',
          icon: AppIcons.globe,
        ),
      ],
      modalLinks: [
        StoreLink(label: 'Singapore Only', icon: AppIcons.globe),
      ],
    ),
    Project(
      name: 'Nimeya',
      tagline: 'Personal finance manager · real-time insights & portfolio',
      status: ProjectStatus.delivered,
      statusLabel: 'DELIVERED TO CLIENT',
      tags: const ['Flutter', 'Firebase', 'Charts', 'Banking APIs'],
      modalStats: const ['−30% API response time', 'via repo-layer caching'],
      links: [
        StoreLink(label: 'Delivered to Client', icon: AppIcons.appStore),
      ],
    ),
    Project(
      name: 'Customer Journey',
      tagline: 'Loan origination platform · KYC & adaptive onboarding',
      status: ProjectStatus.delivered,
      statusLabel: 'DELIVERED TO CLIENT',
      tags: const ['Flutter', 'ENach', 'E-Sign', 'Aadhaar/PAN APIs'],
      modalStats: const ['−35% onboarding time', 'adaptive multi-step flow'],
      links: [
        StoreLink(label: 'Delivered to Client', icon: AppIcons.appStore),
      ],
    ),
  ];

  static List<Project> get featuredProjects =>
      projects.where((p) => p.isFeatured).toList();

  // ── AI engineering ────────────────────────────────────────────────────────
  static const String aiTitle = 'Building AI-powered products';
  static const String aiDesc =
      'Not prompt wrappers — production features where AI sits inside a real '
      'architecture, with fallbacks, persistence, and measurable outcomes.';

  static final List<AiFeature> aiFeatures = [
    AiFeature(
      icon: AppIcons.aperture,
      title: 'OpenAI API integration',
      description: 'Production calls orchestrated through a dedicated service '
          'layer — not hardcoded into widgets.',
    ),
    AiFeature(
      icon: AppIcons.chat,
      title: 'AI chatbots',
      description: "Resolved 30% of unresolved user queries in Rhubarb's "
          'gardening community.',
    ),
    AiFeature(
      icon: AppIcons.chartLine,
      title: 'Prompt engineering',
      description: 'Weather context merged into prompts for location-aware '
          'plant care recommendations.',
    ),
    AiFeature(
      icon: AppIcons.clock,
      title: 'AI weather recommendations',
      description: 'Real-time forecast data feeding into gardening-specific '
          'care suggestions.',
    ),
    AiFeature(
      icon: AppIcons.idCard,
      title: '30% drop in unresolved queries',
      description: "Rhubarb's OpenAI chatbot deflected a measurable share of "
          'support load — tracked via Mixpanel engagement events.',
    ),
  ];

  static const String pipelineLabel = 'RHUBARB · AI CHATBOT PIPELINE';
  static const List<PipelineNode> pipeline = [
    PipelineNode('User Query · In-App Chat UI (Flutter)'),
    PipelineNode('Weather API · Live Forecast Injected into Context'),
    PipelineNode('Prompt Engineering · Context-Aware System Prompt'),
    PipelineNode(
      'OpenAI API · Plant Care Recommendation Response',
      isAccent: true,
    ),
  ];

  // ── Engineering excellence ────────────────────────────────────────────────
  static const String engineeringTitle = 'Engineering beyond UI';
  static const String engineeringDesc =
      'Production Flutter work means architecture decisions, test coverage, and '
      'performance budgets — not just widget trees.';

  static final List<Capability> capabilities = [
    Capability(
      icon: AppIcons.layersSplit,
      title: 'Clean Architecture',
      description: 'Strict separation of data, domain, and presentation layers '
          'across 3 production apps.',
    ),
    Capability(
      icon: AppIcons.crosshair,
      title: 'BLoC / Cubit',
      description:
          'Predictable state management reducing crash-related state bugs.',
    ),
    Capability(
      icon: AppIcons.repository,
      title: 'Repository pattern',
      description:
          'Single source of truth between remote APIs and local persistence.',
    ),
    Capability(
      icon: AppIcons.gear,
      title: 'Dependency injection',
      description: 'Testable, decoupled services across feature modules.',
    ),
    Capability(
      icon: AppIcons.checkSquare,
      title: 'Unit & widget testing',
      description:
          'Coverage on domain logic and key UI flows ahead of every release.',
    ),
    Capability(
      icon: AppIcons.bolt,
      title: 'Performance optimization',
      description:
          'Widget-rebuild reduction and lazy loading for consistent 60fps.',
    ),
    Capability(
      icon: AppIcons.phone,
      title: 'App Store deployment',
      description:
          'End-to-end ownership through App Store and Play Store release.',
    ),
    Capability(
      icon: AppIcons.chevronsRight,
      title: 'Native platform channels',
      description:
          'Flutter-to-Swift bridges for camera, streaming, and hardware access.',
    ),
  ];

  static const String archDiagramEyebrow = 'CLEAN ARCHITECTURE';
  static const String archDiagramTitle = 'Dependencies point inward — always';

  static const List<ArchLayer> archLayers = [
    ArchLayer(
      label: 'OUTER LAYER',
      name: 'Presentation',
      description: 'Widgets, screens, BLoC / Cubit. Depends on Domain — never '
          'on Data directly.',
      items: ['Flutter Widgets', 'BLoC / Cubit', 'State events & states'],
      accent: Color(0xFF60A5FA),
    ),
    ArchLayer(
      label: 'MID LAYER',
      name: 'Data',
      description: 'Repositories, API clients, local DB. Implements domain '
          'interfaces — the only layer that knows about Firebase, REST, or '
          'ObjectBox.',
      items: [
        'Repository impl.',
        'Remote data sources',
        'Local data sources',
        'DTOs / mappers',
      ],
      accent: null,
    ),
    ArchLayer(
      label: 'CORE — INNER LAYER',
      name: 'Domain',
      description: 'Pure Dart. Zero framework dependency. Use cases, entities, '
          'and repository interfaces — everything depends on this, it depends '
          'on nothing.',
      items: ['Entities', 'Use cases', 'Repository interfaces'],
      accent: null,
      isCore: true,
    ),
  ];

  static const String archFlowNote = 'Dependencies flow inward only';

  // ── Experience ────────────────────────────────────────────────────────────
  static const String experienceTitle = 'Where the work happened';

  static final List<ExperienceEntry> experience = [
    ExperienceEntry(
      role: 'Software Engineer',
      period: 'JAN 2024 — PRESENT',
      company: 'Quokka Labs LLP · Noida, UP',
      points: [
        RichLine.lead(
          'GPS smart timing engine',
          ' with geofenced detection — 40% more accurate than manual stopwatch '
              'methods, serving 1,500+ users.',
        ),
        RichLine.lead(
          'Flutter + Swift platform channels',
          ' for native iOS camera access, enabling low-latency SRT/HTTPS '
              'streaming to AI face-recognition pipelines.',
        ),
        RichLine.lead(
          'AI chatbot + OpenAI integration',
          ' cutting unresolved user queries by 30% for Rhubarb.',
        ),
        RichLine.plain(
          'Architected Clean Architecture + BLoC across 3 production apps, code '
          'reviews, and unit/widget testing through Agile sprints.',
        ),
      ],
    ),
    ExperienceEntry(
      role: 'Associate Software Engineer',
      period: 'MAR 2022 — DEC 2023',
      company: 'Singsys Pvt Ltd · Lucknow, UP',
      points: [
        RichLine.lead(
          'FinTech loan origination platform',
          ' with ENach, E-Sign, and Aadhaar/PAN KYC — cut onboarding time by '
              '35%.',
        ),
        RichLine.lead(
          'Offline-first journaling app',
          ' using ObjectBox — 40% lower data-access latency than SQLite.',
        ),
        RichLine.plain(
          'Improved app rendering performance by 25% via widget-rebuild '
          'reduction and lazy loading, hitting consistent 60fps.',
        ),
        RichLine.plain(
          'Owned full app lifecycle across fintech, mental health, and '
          'productivity verticals — requirements through store deployment.',
        ),
      ],
    ),
    ExperienceEntry(
      role: 'Flutter Development Intern',
      period: 'SEP 2021 — MAR 2022',
      company: 'Softpro India · Lucknow',
      points: [
        RichLine.plain(
          'Built cross-platform Flutter features and REST API integrations '
          'under senior engineering guidance.',
        ),
      ],
    ),
  ];

  // ── Tech stack ────────────────────────────────────────────────────────────
  static const String stackTitle = 'Tools I reach for';
  static const String stackDesc =
      'The stack I work in day to day — kept to what I have shipped production '
      'work with, not everything I have touched.';

  /// Five clusters, deliberately curated: each tool here backs something in the
  /// projects above, and nothing repeats across columns.
  static const List<TechCluster> stack = [
    TechCluster(
      title: 'Core Mobile',
      items: [
        'Flutter',
        'Dart',
        'Swift',
        'Platform Channels',
        'iOS & Android',
      ],
    ),
    TechCluster(
      title: 'Architecture',
      items: [
        'Clean Architecture',
        'BLoC / Cubit',
        'Repository Pattern',
        'SOLID Principles',
        'Dependency Injection',
      ],
    ),
    TechCluster(
      title: 'AI Engineering',
      items: [
        'OpenAI API',
        'Prompt Engineering',
        'AI Chatbots',
        'Python',
        'Hugging Face',
      ],
    ),
    TechCluster(
      title: 'Backend & Data',
      items: [
        'REST APIs',
        'Firebase',
        'Cloud Functions',
        'SRT / WebSocket',
        'ObjectBox',
      ],
    ),
    TechCluster(
      title: 'Ship & Measure',
      items: [
        'Crashlytics',
        'Remote Config',
        'Mixpanel',
        'Unit & Widget Tests',
        'App Store & Play Store',
      ],
    ),
  ];

  // ── Achievements ──────────────────────────────────────────────────────────
  static const String achievementsTitle = 'Recognition & milestones';

  static final List<Achievement> achievements = [
    Achievement(
      icon: AppIcons.star,
      title: 'Tanmay Award',
      description: 'Recognised for outstanding performance and consistent '
          'delivery of high-quality engineering work at Quokka Labs.',
      targetSection: SectionId.experience,
    ),
    Achievement(
      icon: AppIcons.squareInSquare,
      title: 'AI Task Automator — Published',
      description: 'Independently designed and shipped to the Play Store, built '
          'outside work hours. ',
      linkLabel: 'View on Play Store',
      linkUrl: playAiTaskAutomator,
    ),
    Achievement(
      icon: AppIcons.target,
      title: 'GPS smart timing innovation',
      description: 'Pioneered geofenced auto-trigger race timing built natively '
          'with Flutter + Swift.',
      targetSection: SectionId.projects,
    ),
    Achievement(
      icon: AppIcons.face,
      title: 'AI face-recognition streaming',
      description: 'Pioneered native SRT/HTTPS streaming pipeline feeding a '
          'backend recognition system.',
      targetSection: SectionId.projects,
    ),
    Achievement(
      icon: AppIcons.trendUp,
      title: '6+ apps, 1,500+ downloads',
      description: 'Shipped across fintech, health-tech, sports-tech, and '
          'consumer verticals.',
      targetSection: SectionId.projects,
    ),
  ];

  // ── Education ─────────────────────────────────────────────────────────────
  static const String educationTitle = 'Foundation';

  static const List<Education> education = [
    Education(
      degree: 'Master of Computer Applications',
      school: 'SRM University, Chennai',
      meta: [
        EducationMeta(value: '9.3', label: 'CGPA'),
        // Non-breaking hyphen, as in the original markup.
        EducationMeta(
          value: '2023‑25',
          label: 'Apr 2023 – Jan 2025',
          isDate: true,
        ),
      ],
    ),
    Education(
      degree: 'Diploma in Information Technology',
      school: 'GPL (BTEUP), Lakhimpur',
      meta: [
        EducationMeta(value: '85.3%', label: 'Aggregate'),
        EducationMeta(
          value: '2018‑21',
          label: 'Software Dev & DB Mgmt',
          isDate: true,
        ),
      ],
    ),
  ];

  // ── Contact & footer ──────────────────────────────────────────────────────
  static const String contactHeadline = "Let's build something meaningful";
  static const String contactSub =
      'Open to Flutter engineering roles where mobile architecture and AI '
      'product work meet.';
  static const String footerCopyright = '© 2026 Ankita Saxena';
  static const String footerTagline = 'Flutter Engineer · Noida, India';
  static const String footerBuiltWith = 'Built with Flutter 💙';
}
