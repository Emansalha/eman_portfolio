// =====================================================================
//  CONTENT — edit everything about the website here.
//
//  Every text has an English and an Arabic version: Tx('English', 'عربي').
//
//  Files go in the assets folders, then you write their path below:
//    assets/images/   profile photo, portrait
//    assets/satr/     SATR screenshots (png / jpg)
//    assets/videos/   demo videos (mp4)
//    assets/projects/ project cover images
//    assets/cv/       your CV (pdf)
//
//  Leave a path empty ('') and an elegant placeholder is shown instead.
//  After adding files, stop the app and run it again (flutter run).
// =====================================================================

/// A bilingual text.
class Tx {
  final String en;
  final String ar;
  const Tx(this.en, this.ar);
  String of(bool isAr) => isAr ? ar : en;
}

// ---------------------------------------------------------------- profile
class Profile {
  static const name = Tx('Eman Salha', 'إيمان صالحة');
  static const email = 'eman.salha.2001@gmail.com';
  static const github = 'https://github.com/Emansalha';
  static const linkedin = 'https://www.linkedin.com/in/eman-salha-69695b24a/';
  static const portrait = 'assets/images/portrait.jpg';
  static const avatar = 'assets/images/profile.jpg';

  /// Put your CV in assets/cv/ and write its path here, e.g.
  /// 'assets/cv/Eman_Salha_CV.pdf'. The "Download CV" button appears once set.
  static const cv = '';
}

// ---------------------------------------------------------------- demo videos
class DemoVideo {
  final Tx title;
  final Tx description;

  /// Video file in assets/videos/, e.g. 'assets/videos/satr_orders.mp4'.
  final String video;

  /// Image shown inside the phone until the video plays (any screenshot works),
  /// e.g. 'assets/satr/home.jpg'.
  final String poster;

  /// Optional backup link (Google Drive, YouTube…) used when [video] is empty.
  final String link;

  const DemoVideo({
    required this.title,
    required this.description,
    this.video = '',
    this.poster = '',
    this.link = '',
  });
}

const List<DemoVideo> demoVideos = [
  DemoVideo(
    title: Tx('App demo 1', 'عرض التطبيق 1'),
    description: Tx('Screen recording of the app running.', 'تسجيل شاشة للتطبيق أثناء التشغيل.'),
    video: 'assets/videos/demo1.mp4',
    poster: 'assets/satr/home.jpg',
    link: 'https://drive.google.com/file/d/1unrTisqzIf59UcNCKq56lCAWI_8CNljT/view',
  ),
  DemoVideo(
    title: Tx('App demo 2', 'عرض التطبيق 2'),
    description: Tx('Screen recording of the app running.', 'تسجيل شاشة للتطبيق أثناء التشغيل.'),
    video: 'assets/videos/demo2.mp4',
    poster: 'assets/satr/products.jpg',
    link: 'https://drive.google.com/file/d/1hF_X3qkZwGwO6bdMgHR95fihzwggocbp/view',
  ),
  DemoVideo(
    title: Tx('App demo 3', 'عرض التطبيق 3'),
    description: Tx('Screen recording of the app running.', 'تسجيل شاشة للتطبيق أثناء التشغيل.'),
    video: 'assets/videos/demo3.mp4',
    poster: 'assets/satr/driver_route_map.jpg',
    link: 'https://drive.google.com/file/d/14uv71uET1N6ZTvrcNhCyrw8plXDVqIA1/view',
  ),
];

// ---------------------------------------------------------------- SATR gallery
/// Categories: splash, home, shop, print, assistant, checkout, driver
class Shot {
  final String category;
  final Tx caption;

  /// Screenshot in assets/satr/, e.g. 'assets/satr/login.jpg'.
  final String image;

  /// Optional short video in assets/videos/ for this screen.
  final String video;

  const Shot(this.category, this.caption, {this.image = '', this.video = ''});
}

const List<Shot> satrShots = [
  Shot('splash', Tx('Splash screen', 'شاشة البداية'), image: 'assets/satr/splash.jpg'),
  Shot('home', Tx('Customer home', 'الرئيسية للعميل'), image: 'assets/satr/home.jpg'),
  Shot('shop', Tx('Products & cart', 'المنتجات والسلة'), image: 'assets/satr/products.jpg'),
  Shot('print', Tx('Printing services', 'خدمات الطباعة'), image: 'assets/satr/print_services.jpg'),
  Shot('print', Tx('Printing tab', 'قسم الطباعة'), image: 'assets/satr/print_tab.jpg'),
  Shot('print', Tx('Upload files to print', 'رفع ملفات الطباعة'), image: 'assets/satr/print_upload.jpg'),
  Shot('assistant', Tx('AI shopping assistant', 'مساعد التسوق الذكي'), image: 'assets/satr/ai_assistant.jpg'),
  Shot('checkout', Tx('Payment review', 'مراجعة الدفع'), image: 'assets/satr/payment_review.jpg'),
  Shot('driver', Tx('Driver dashboard', 'لوحة السائق'), image: 'assets/satr/driver_home.jpg'),
  Shot('driver', Tx('Available orders', 'الطلبات المتاحة'), image: 'assets/satr/driver_available_orders.jpg'),
  Shot('driver', Tx('Delivery route on map', 'مسار التوصيل على الخريطة'), image: 'assets/satr/driver_route_map.jpg'),
  Shot('driver', Tx('Delivery confirmation code', 'كود تأكيد التسليم'), image: 'assets/satr/driver_confirm_code.jpg'),
];

const Map<String, Tx> shotCategories = {
  'splash': Tx('Splash', 'البداية'),
  'home': Tx('Home', 'الرئيسية'),
  'shop': Tx('Shopping', 'التسوق'),
  'print': Tx('Printing', 'الطباعة'),
  'assistant': Tx('AI assistant', 'المساعد الذكي'),
  'checkout': Tx('Checkout', 'الدفع'),
  'driver': Tx('Driver app', 'تطبيق السائق'),
};

// ---------------------------------------------------------------- projects
class Project {
  final String name;
  final Tx description;
  final Tx role;
  final List<String> tech;
  final String repo;
  final String link;

  /// Cover image in assets/projects/. Empty = generated cover.
  final String cover;

  /// Character drawn on the generated cover.
  final String glyph;

  /// Optional demo video in assets/videos/.
  final String video;

  const Project({
    required this.name,
    required this.description,
    required this.role,
    required this.tech,
    this.repo = '',
    this.link = '',
    this.cover = '',
    this.glyph = '',
    this.video = '',
  });
}

const List<Project> projects = [
  Project(
    name: 'Gaza Now',
    glyph: 'GN',
    description: Tx(
      'Arabic news app that brings real, illustrated news on Gaza and Palestine from ten trusted outlets via RSS, plus a live Telegram-style reporters channel.',
      'تطبيق أخبار عربي يجمع أخبار غزة وفلسطين الحقيقية بالصور من عشر مؤسسات إعلامية موثوقة عبر RSS، مع قناة مراسلين مباشرة.',
    ),
    role: Tx('Personal project', 'مشروع شخصي'),
    tech: ['Flutter', 'Dart', 'RSS', 'REST API'],
    repo: 'https://github.com/Emansalha/gaza_now',
  ),
  Project(
    name: 'Qarmasha',
    glyph: 'Q',
    description: Tx(
      'Restaurant app for dine-in table orders or delivery: full menu, cart, order tracking and an owner dashboard, connected to the Dori API.',
      'تطبيق مطعم للطلب على الطاولة أو بالتوصيل: منيو كامل وسلة وتتبع الطلب ولوحة لصاحب المطعم، مربوط بـ Dori API.',
    ),
    role: Tx('Personal project', 'مشروع شخصي'),
    tech: ['Flutter', 'Dart', 'REST API'],
    repo: 'https://github.com/Emansalha/qarmasha',
  ),
  Project(
    name: 'Souqna Sneakers',
    glyph: 'S',
    description: Tx(
      'Modern sneaker store app connected to the Souqna platform API, with categories, promo banners and EU shoe sizes.',
      'متجر أحذية رياضية عصري مربوط بـ API منصة سوقنا، مع تصنيفات وبنرات عروض ومقاسات أوروبية.',
    ),
    role: Tx('Personal project', 'مشروع شخصي'),
    tech: ['Flutter', 'Dart', 'REST API'],
    repo: 'https://github.com/Emansalha/soqna',
  ),
  Project(
    name: 'FitFlow',
    glyph: 'F',
    description: Tx(
      'Fitness and nutrition app with workouts, activity rings and charts drawn with CustomPainter, built without third-party packages.',
      'تطبيق لياقة وتغذية فيه تمارين وحلقات نشاط ورسوم بيانية مرسومة بـ CustomPainter، بدون حزم خارجية.',
    ),
    role: Tx('Personal project', 'مشروع شخصي'),
    tech: ['Flutter', 'Dart', 'CustomPainter'],
    repo: 'https://github.com/Emansalha/fitflow3',
  ),
  Project(
    name: 'Translate',
    glyph: 'Aa',
    description: Tx(
      'A Flutter app that translates text captured by the camera into a chosen language in real time.',
      'تطبيق Flutter يترجم النص الذي تلتقطه الكاميرا إلى اللغة المختارة بشكل فوري.',
    ),
    role: Tx('Personal project', 'مشروع شخصي'),
    tech: ['Flutter', 'Dart'],
    repo: 'https://github.com/Emansalha/Translate',
  ),
  Project(
    name: 'Quran App',
    glyph: 'ق',
    description: Tx('A Quran reading app built with Flutter.', 'تطبيق لقراءة القرآن الكريم مبني بـ Flutter.'),
    role: Tx('Personal project', 'مشروع شخصي'),
    tech: ['Flutter', 'Dart'],
    repo: 'https://github.com/Emansalha/Quranapp',
  ),
  Project(
    name: 'Notes App',
    glyph: '✎',
    description: Tx('A note-taking app for creating and organising personal notes.', 'تطبيق لإنشاء الملاحظات الشخصية وتنظيمها.'),
    role: Tx('Personal project', 'مشروع شخصي'),
    tech: ['Flutter', 'Dart'],
    repo: 'https://github.com/Emansalha/note_app',
  ),
  Project(
    name: 'BMI Calculator',
    glyph: '%',
    description: Tx('A body mass index calculator with a clean Flutter interface.', 'حاسبة لمؤشر كتلة الجسم بواجهة Flutter بسيطة وواضحة.'),
    role: Tx('Personal project', 'مشروع شخصي'),
    tech: ['Flutter', 'Dart'],
    repo: 'https://github.com/Emansalha/bmicalculator',
  ),
];

// ---------------------------------------------------------------- GitHub
class Repo {
  final String name;
  final String language;
  final Tx description;
  const Repo(this.name, this.language, this.description);
}

const List<Repo> repos = [
  Repo('gaza_now', 'Dart', Tx('Gaza & Palestine news app from trusted outlets.', '')),
  Repo('qarmasha', 'Dart', Tx('Restaurant ordering app on the Dori API.', '')),
  Repo('soqna', 'Dart', Tx('Sneaker store app on the Souqna API.', '')),
  Repo('fitflow3', 'Dart', Tx('Fitness & nutrition app with custom charts.', '')),
  Repo('Translate', 'Dart', Tx('Real-time camera text translation app.', '')),
  Repo('Quranapp', 'Dart', Tx('Quran reading app in Flutter.', '')),
  Repo('note_app', 'Dart', Tx('Notes app in Flutter.', '')),
  Repo('bmicalculator', 'Dart', Tx('BMI calculator in Flutter.', '')),
];

// ---------------------------------------------------------------- skills
class SkillGroup {
  final Tx title;
  final List<Tx> items;
  const SkillGroup(this.title, this.items);
}

const List<SkillGroup> skillGroups = [
  SkillGroup(Tx('Mobile development', 'تطوير الموبايل'), [
    Tx('Flutter', 'Flutter'),
    Tx('Dart', 'Dart'),
    Tx('Responsive mobile UI', 'واجهات موبايل متجاوبة'),
    Tx('State management', 'إدارة الحالة'),
    Tx('API integration', 'ربط الـ APIs'),
    Tx('Firebase', 'Firebase'),
  ]),
  SkillGroup(Tx('Development tools', 'أدوات التطوير'), [
    Tx('Android Studio', 'Android Studio'),
    Tx('Visual Studio Code', 'Visual Studio Code'),
    Tx('Git', 'Git'),
    Tx('GitHub', 'GitHub'),
    Tx('Postman', 'Postman'),
  ]),
  SkillGroup(Tx('Additional skills', 'مهارات إضافية'), [
    Tx('UI/UX understanding', 'فهم UI/UX'),
    Tx('Problem solving', 'حل المشكلات'),
    Tx('Team collaboration', 'العمل الجماعي'),
    Tx('Software development fundamentals', 'أساسيات تطوير البرمجيات'),
  ]),
];

// ---------------------------------------------------------------- timeline & experience
class Step3 {
  final Tx title;
  final Tx meta;
  final Tx text;
  const Step3(this.title, this.meta, this.text);
}

const List<Step3> journey = [
  Step3(Tx('Computer Engineering education', 'دراسة هندسة الحاسوب'),
      Tx('B.Sc., Islamic University of Gaza · 2019–2024', 'بكالوريوس، الجامعة الإسلامية بغزة · 2019–2024'),
      Tx('Programming, databases and software engineering fundamentals.', 'أساسيات البرمجة وقواعد البيانات وهندسة البرمجيات.')),
  Step3(Tx('Ajyal mobile development training', 'تدريب أجيال لتطوير تطبيقات الموبايل'), Tx('Flutter · Dart', 'Flutter · Dart'),
      Tx('Hands-on training in mobile application development and programming.', 'تدريب عملي في تطوير تطبيقات الموبايل والبرمجة.')),
  Step3(Tx('Collaborative development: SATR', 'تطوير جماعي: مشروع سطر'), Tx('Team project', 'مشروع فريق'),
      Tx('Building screens and features of a library and digital services app with a development team.',
          'بناء شاشات وميزات لتطبيق مكتبة وخدمات رقمية ضمن فريق تطوير.')),
  Step3(Tx('Continuing professional development', 'التطوير المهني المستمر'), Tx('Ongoing', 'مستمر'),
      Tx('Personal Flutter projects on GitHub and deeper work on state management, APIs and app structure.',
          'مشاريع Flutter شخصية على GitHub وتعمّق في إدارة الحالة والـ APIs وبنية التطبيقات.')),
];

const List<Step3> experience = [
  Step3(Tx('Mobile Application Development Training', 'تدريب تطوير تطبيقات الموبايل'), Tx('Ajyal Training Program', 'برنامج أجيال للتدريب'),
      Tx('Participated in practical training focused on mobile application development and programming, gaining hands-on experience in Flutter and collaborative software development.',
          'شاركت في تدريب عملي يركز على تطوير تطبيقات الموبايل والبرمجة، واكتسبت خبرة تطبيقية في Flutter والتطوير البرمجي ضمن فريق.')),
  Step3(Tx('SATR Collaborative Project', 'مشروع سطر الجماعي'), Tx('Development team', 'فريق التطوير'),
      Tx('Worked as part of a development team on a mobile library and digital services application, contributing to application screens and selected features.',
          'عملت ضمن فريق تطوير على تطبيق موبايل للمكتبة والخدمات الرقمية، وساهمت في شاشات التطبيق وميزات مختارة.')),
];

const List<String> marqueeWords = [
  'Flutter', 'Dart', 'Firebase', 'Android Studio', 'Git & GitHub', 'REST APIs',
  'State management', 'Responsive UI', 'Postman', 'VS Code',
];

// ---------------------------------------------------------------- page text
class S {
  static const navAbout = Tx('About', 'نبذة');
  static const navSatr = Tx('SATR', 'سطر');
  static const navDemos = Tx('Demos', 'العروض');
  static const navProjects = Tx('Projects', 'المشاريع');
  static const navSkills = Tx('Skills', 'المهارات');
  static const navExperience = Tx('Experience', 'الخبرة');
  static const navGithub = Tx('GitHub', 'GitHub');
  static const navContact = Tx('Contact', 'تواصل');
  static const langButton = Tx('عربي', 'EN');

  static const hi1 = Tx("Hi, I'm", 'مرحباً، أنا');
  static const hi2 = Tx('Eman Salha.', 'إيمان صالحة.');
  static const role = Tx('Computer Engineer & Flutter Mobile App Developer', 'مهندسة حاسوب ومطوّرة تطبيقات موبايل بـ Flutter');
  static const intro = Tx(
    "I'm a Computer Engineering graduate passionate about building modern mobile applications and transforming ideas into meaningful digital experiences. Through collaborative projects and practical training, I continue developing my skills in Flutter and mobile software engineering.",
    'خريجة هندسة حاسوب، شغوفة ببناء تطبيقات موبايل حديثة وتحويل الأفكار إلى تجارب رقمية ذات قيمة. ومن خلال المشاريع الجماعية والتدريب العملي أواصل تطوير مهاراتي في Flutter وهندسة برمجيات الموبايل.',
  );
  static const brand = Tx('Turning ideas into functional, elegant, and meaningful mobile experiences.', 'أحوّل الأفكار إلى تجارب موبايل عملية وأنيقة وذات معنى.');
  static const explore = Tx('Explore my projects', 'استكشف مشاريعي');
  static const downloadCv = Tx('Download CV', 'تحميل السيرة الذاتية');
  static const location = Tx('Gaza, Palestine', 'غزة، فلسطين');

  static const aboutK = Tx('About', 'نبذة');
  static const aboutT = Tx('A little about me', 'لمحة عني');
  static const bio = [
    Tx('I studied Computer Engineering at the Islamic University of Gaza, where I built my foundation in programming, data structures, databases and software engineering.',
        'درست هندسة الحاسوب في الجامعة الإسلامية بغزة، وبنيت فيها أساسي في البرمجة وهياكل البيانات وقواعد البيانات وهندسة البرمجيات.'),
    Tx('Mobile development became my focus through the Ajyal training program. There I learned Flutter and Dart by building real screens and features, and I learned how a development team works: shared code, clear structure and steady communication.',
        'أصبح تطوير تطبيقات الموبايل محور اهتمامي من خلال برنامج تدريب أجيال، حيث تعلمت Flutter وDart ببناء شاشات وميزات حقيقية، وتعلمت كيف يعمل فريق التطوير: كود مشترك، وبنية واضحة، وتواصل مستمر.'),
    Tx('I enjoy turning a design into an interface that feels natural to use, and I keep learning with every project I build.',
        'أستمتع بتحويل التصميم إلى واجهة سهلة وطبيعية الاستخدام، وأتعلم شيئاً جديداً مع كل مشروع أبنيه.'),
  ];
  static const highlights = [
    Tx('Computer Engineering graduate', 'خريجة هندسة حاسوب'),
    Tx('Mobile app development training, Ajyal', 'تدريب تطوير تطبيقات الموبايل – أجيال'),
    Tx('Collaborative software development', 'تطوير برمجيات ضمن فريق'),
    Tx('Problem solving', 'حل المشكلات'),
    Tx('Continuous learning', 'التعلم المستمر'),
    Tx('User-focused applications', 'تطبيقات تتمحور حول المستخدم'),
  ];

  static const satrK = Tx('Featured case study', 'دراسة الحالة الرئيسية');
  static const satrT = Tx('SATR – Smart Library & Digital Services', 'سطر – مكتبة ذكية وخدمات رقمية');
  static const satrD = Tx(
    'SATR is a collaborative mobile application project developed as part of a mobile application development team. The platform aims to provide users with convenient library shopping, printing services, and delivery solutions through an integrated digital experience.',
    'سطر مشروع تطبيق موبايل جماعي طُوّر ضمن فريق لتطوير تطبيقات الموبايل. تهدف المنصة إلى تقديم تجربة رقمية متكاملة تتيح للمستخدمين شراء مستلزمات المكتبة، وخدمات الطباعة، والتوصيل بسهولة.',
  );
  static const facts = [
    [Tx('Project type', 'نوع المشروع'), Tx('Mobile application', 'تطبيق موبايل')],
    [Tx('Framework', 'إطار العمل'), Tx('Flutter', 'Flutter')],
    [Tx('Language', 'لغة البرمجة'), Tx('Dart', 'Dart')],
    [Tx('Environment', 'بيئة التطوير'), Tx('Android Studio', 'Android Studio')],
    [Tx('Work style', 'أسلوب العمل'), Tx('Team development', 'تطوير ضمن فريق')],
  ];
  static const featT = Tx('What the team built', 'ما بناه الفريق');
  static const features = [
    Tx('Customer mobile application', 'تطبيق موبايل للعملاء'),
    Tx('Driver application', 'تطبيق للسائق'),
    Tx('Product browsing and purchasing', 'تصفح المنتجات وشراؤها'),
    Tx('Printing services with A4 and A3 options', 'خدمات طباعة بمقاسي A4 وA3'),
    Tx('Order management', 'إدارة الطلبات'),
    Tx('Order tracking and delivery', 'تتبع الطلبات وتوصيلها'),
    Tx('Map integration for delivery tracking', 'تكامل الخرائط لتتبع التوصيل'),
    Tx('AI-powered shopping assistant', 'مساعد تسوق بالذكاء الاصطناعي'),
    Tx('Arabic and English support', 'دعم العربية والإنجليزية'),
    Tx('Digital wallet and payment-related features', 'محفظة رقمية وميزات متعلقة بالدفع'),
  ];
  static const mineT = Tx('My role & contributions', 'دوري ومساهماتي');
  static const mineP = Tx('I worked on SATR as a member of the development team. My own work included:', 'عملت في مشروع سطر عضوةً في فريق التطوير، وشمل عملي الشخصي:');
  static const mine = [
    Tx('Implementing mobile application screens', 'تنفيذ شاشات التطبيق'),
    Tx('Developing and organising UI components', 'تطوير مكونات الواجهة وتنظيمها'),
    Tx('Working with controllers and views', 'العمل مع الـ controllers والـ views'),
    Tx('Contributing to the My Orders and order-tracking features', 'المساهمة في ميزتي «طلباتي» وتتبع الطلبات'),
    Tx('Integrating screens into the wider app structure', 'دمج الشاشات في البنية العامة للتطبيق'),
    Tx('Collaborating through Git and GitHub', 'التعاون عبر Git وGitHub'),
  ];
  static const mineNote = Tx(
    'SATR was built by a team. The features listed beside this card belong to the whole project; the items above are my individual contributions.',
    'بُني تطبيق سطر بجهد فريق كامل. الميزات المذكورة بجانب هذه البطاقة تخص المشروع كله، أما النقاط أعلاه فهي مساهماتي الفردية.',
  );
  static const galT = Tx('Inside the app', 'من داخل التطبيق');
  static const galP = Tx('Screens from the SATR customer and driver apps. Select a screenshot to view it larger.', 'شاشات من تطبيقي العميل والسائق في سطر. اضغط على أي صورة لعرضها بحجم أكبر.');
  static const all = Tx('All', 'الكل');
  static const soon = Tx('Screenshot coming soon', 'لقطة الشاشة قريباً');
  static const flowT = Tx('Customer journey', 'رحلة العميل');
  static const flowP = Tx('How an order moves through SATR, from browsing to delivery.', 'كيف ينتقل الطلب داخل سطر، من التصفح حتى التوصيل.');
  static const flow = [
    Tx('Browse products', 'تصفح المنتجات'),
    Tx('Select service', 'اختيار الخدمة'),
    Tx('Place order', 'تقديم الطلب'),
    Tx('Order processing', 'معالجة الطلب'),
    Tx('Delivery tracking', 'تتبع التوصيل'),
    Tx('Order completed', 'اكتمال الطلب'),
  ];
  static const stackT = Tx('Technology stack', 'التقنيات المستخدمة');
  static const stack = [
    Tx('Flutter', 'Flutter'), Tx('Dart', 'Dart'), Tx('Firebase (where applicable)', 'Firebase (حيث ينطبق)'),
    Tx('Git', 'Git'), Tx('GitHub', 'GitHub'), Tx('Android Studio', 'Android Studio'),
  ];

  static const demosK = Tx('Demos', 'عروض');
  static const demosT = Tx('See it in action', 'شاهد التطبيقات وهي تعمل');
  static const demosP = Tx('Screen recordings of my apps running. Press play to watch.', 'تسجيلات شاشة لتطبيقاتي أثناء التشغيل. اضغط تشغيل للمشاهدة.');
  static const watch = Tx('Watch demo', 'شاهد العرض');
  static const videoMissing = Tx('This video is not available yet.', 'هذا الفيديو غير متاح بعد.');
  static const openLink = Tx('Open video link', 'فتح رابط الفيديو');

  static const projK = Tx('Projects', 'المشاريع');
  static const projT = Tx('My development journey', 'رحلتي في التطوير');
  static const projP = Tx("Apps I've designed and built with Flutter, from news and e-commerce to fitness. Each card links to its code on GitHub.", 'تطبيقات بنيتها أثناء تعلم Flutter والتدرب عليه. كل بطاقة ترتبط بالكود على GitHub.');
  static const myRole = Tx('My role:', 'دوري:');
  static const viewProject = Tx('View project', 'عرض المشروع');

  static const skillsK = Tx('Skills', 'المهارات');
  static const skillsT = Tx('Technical skills', 'المهارات التقنية');
  static const xpK = Tx('Experience', 'الخبرة');
  static const xpT = Tx('Training & experience', 'التدريب والخبرة');

  static const ghT = Tx('Building, learning & coding', 'أبني، أتعلم، وأبرمج');
  static const ghP = Tx('Public repositories on my GitHub: news, e-commerce, food ordering, fitness and more.', 'المستودعات العامة على حسابي في GitHub، من تطبيقات Flutter إلى مشاريع برمجية بلغة C++.');
  static const ghBtn = Tx('View GitHub profile', 'زيارة حسابي على GitHub');

  static const contactK = Tx('Contact', 'تواصل');
  static const contactT = Tx("Let's build something great together.", 'لنبنِ معاً شيئاً رائعاً.');
  static const contactP = Tx(
    "I'm always interested in connecting with developers, teams, organizations, and opportunities that help transform ideas into meaningful digital products.",
    'يسعدني دائماً التواصل مع المطورين والفرق والمؤسسات والفرص التي تساعد على تحويل الأفكار إلى منتجات رقمية ذات قيمة.',
  );
  static const fName = Tx('Name', 'الاسم');
  static const fEmail = Tx('Email', 'البريد الإلكتروني');
  static const fSubject = Tx('Subject', 'الموضوع');
  static const fMessage = Tx('Message', 'الرسالة');
  static const fSend = Tx('Send via email', 'إرسال عبر البريد');
  static const eName = Tx('Please enter your name.', 'يرجى إدخال الاسم.');
  static const eEmail = Tx('Please enter a valid email address.', 'يرجى إدخال بريد إلكتروني صحيح.');
  static const eSubject = Tx('Please add a subject.', 'يرجى إضافة موضوع.');
  static const eMessage = Tx('Please write a message of at least 10 characters.', 'يرجى كتابة رسالة لا تقل عن 10 أحرف.');
  static const ready = Tx('Your email app is opening with the message ready. You can also copy it.', 'يتم فتح تطبيق البريد والرسالة جاهزة. يمكنك أيضاً نسخها.');
  static const copy = Tx('Copy message', 'نسخ الرسالة');
  static const copied = Tx('Message copied', 'تم نسخ الرسالة');
  static const footer = Tx('© 2026 Eman Salha · Computer Engineer & Flutter Developer · Gaza, Palestine', '© 2026 إيمان صالحة · مهندسة حاسوب ومطوّرة Flutter · غزة، فلسطين');
}
