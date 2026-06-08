import 'package:jogjasplorasi/data/models/quiz_question_model.dart';

const List<QuizQuestionModel> quizSeed = <QuizQuestionModel>[
  QuizQuestionModel(
    id: "quiz_001",
    question: "Apa daya tarik utama Keraton Yogyakarta dalam wisata Jogja?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_001_option_0",
        text: "Pusat budaya Kesultanan Yogyakarta",
      ),
      QuizOptionModel(id: "quiz_001_option_1", text: "Istana Kepresidenan"),
      QuizOptionModel(id: "quiz_001_option_2", text: "Pelabuhan dagang besar"),
      QuizOptionModel(id: "quiz_001_option_3", text: "Terminal bus utama"),
    ],
    correctOptionId: "quiz_001_option_0",
    correctAnswerIndex: 0,
    correctAnswer: "Pusat budaya Kesultanan Yogyakarta",
    explanation:
        "Keraton Yogyakarta menjadi pusat budaya dan tradisi Kesultanan.",
    category: "Budaya",
    difficulty: "normal",
    destinationId: "keraton-yogyakarta",
    destinationSlug: "keraton-yogyakarta",
    destinationName: "Keraton Yogyakarta",
  ),
  QuizQuestionModel(
    id: "quiz_002",
    question: "Apa daya tarik utama Taman Sari dalam wisata Jogja?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_002_option_0", text: "Pasar burung utama"),
      QuizOptionModel(
        id: "quiz_002_option_1",
        text: "Bekas taman dan pesanggrahan Keraton",
      ),
      QuizOptionModel(id: "quiz_002_option_2", text: "Stasiun kereta pertama"),
      QuizOptionModel(id: "quiz_002_option_3", text: "Pabrik gula kolonial"),
    ],
    correctOptionId: "quiz_002_option_1",
    correctAnswerIndex: 1,
    correctAnswer: "Bekas taman dan pesanggrahan Keraton",
    explanation:
        "Taman Sari berkaitan dengan kompleks istirahat dan pertahanan Keraton.",
    category: "Sejarah",
    difficulty: "normal",
    destinationId: "taman-sari",
    destinationSlug: "taman-sari",
    destinationName: "Taman Sari",
  ),
  QuizQuestionModel(
    id: "quiz_003",
    question: "Apa daya tarik utama Malioboro dalam wisata Jogja?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_003_option_0", text: "Kompleks candi Hindu"),
      QuizOptionModel(id: "quiz_003_option_1", text: "Kawasan perkebunan teh"),
      QuizOptionModel(
        id: "quiz_003_option_2",
        text: "Koridor belanja dan jalan kaki ikonik",
      ),
      QuizOptionModel(
        id: "quiz_003_option_3",
        text: "Desa wisata lereng Merapi",
      ),
    ],
    correctOptionId: "quiz_003_option_2",
    correctAnswerIndex: 2,
    correctAnswer: "Koridor belanja dan jalan kaki ikonik",
    explanation: "Malioboro dikenal sebagai koridor wisata kota yang ikonik.",
    category: "Ikonik",
    difficulty: "normal",
    destinationId: "malioboro",
    destinationSlug: "malioboro",
    destinationName: "Malioboro",
  ),
  QuizQuestionModel(
    id: "quiz_004",
    question: "Apa daya tarik utama Tugu Yogyakarta dalam wisata Jogja?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_004_option_0",
        text: "Pasar tradisional tertutup",
      ),
      QuizOptionModel(id: "quiz_004_option_1", text: "Situs pertambangan batu"),
      QuizOptionModel(id: "quiz_004_option_2", text: "Museum seni rupa modern"),
      QuizOptionModel(
        id: "quiz_004_option_3",
        text: "Landmark pada garis filosofi kota",
      ),
    ],
    correctOptionId: "quiz_004_option_3",
    correctAnswerIndex: 3,
    correctAnswer: "Landmark pada garis filosofi kota",
    explanation: "Tugu Yogyakarta berkaitan dengan filosofi tata ruang Jogja.",
    category: "Ikonik",
    difficulty: "normal",
    destinationId: "tugu-yogyakarta",
    destinationSlug: "tugu-yogyakarta",
    destinationName: "Tugu Yogyakarta",
  ),
  QuizQuestionModel(
    id: "quiz_005",
    question: "Apa daya tarik utama Kotagede dalam wisata Jogja?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_005_option_0",
        text: "Kawasan heritage dan kerajinan perak",
      ),
      QuizOptionModel(id: "quiz_005_option_1", text: "Pusat wahana air"),
      QuizOptionModel(id: "quiz_005_option_2", text: "Kampung nelayan selatan"),
      QuizOptionModel(id: "quiz_005_option_3", text: "Sentra perkebunan kopi"),
    ],
    correctOptionId: "quiz_005_option_0",
    correctAnswerIndex: 0,
    correctAnswer: "Kawasan heritage dan kerajinan perak",
    explanation: "Kotagede dikenal sebagai kawasan Mataram Islam dan perak.",
    category: "Sejarah",
    difficulty: "normal",
    destinationId: "kotagede",
    destinationSlug: "kotagede",
    destinationName: "Kotagede",
  ),
  QuizQuestionModel(
    id: "quiz_006",
    question: "Apa daya tarik utama Vredeburg dalam wisata Jogja?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_006_option_0",
        text: "Pusat latihan tari klasik",
      ),
      QuizOptionModel(
        id: "quiz_006_option_1",
        text: "Museum perjuangan dalam bangunan benteng",
      ),
      QuizOptionModel(id: "quiz_006_option_2", text: "Kawasan kuliner malam"),
      QuizOptionModel(id: "quiz_006_option_3", text: "Desa kerajinan gerabah"),
    ],
    correctOptionId: "quiz_006_option_1",
    correctAnswerIndex: 1,
    correctAnswer: "Museum perjuangan dalam bangunan benteng",
    explanation:
        "Benteng Vredeburg kini berfungsi sebagai museum sejarah perjuangan.",
    category: "Sejarah",
    difficulty: "normal",
    destinationId: "museum-benteng-vredeburg",
    destinationSlug: "museum-benteng-vredeburg",
    destinationName: "Museum Benteng Vredeburg",
  ),
  QuizQuestionModel(
    id: "quiz_007",
    question: "Apa daya tarik utama Sonobudoyo dalam wisata Jogja?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_007_option_0", text: "Kawasan hutan pinus"),
      QuizOptionModel(id: "quiz_007_option_1", text: "Pantai pasir hitam"),
      QuizOptionModel(
        id: "quiz_007_option_2",
        text: "Museum budaya Jawa dekat Keraton",
      ),
      QuizOptionModel(id: "quiz_007_option_3", text: "Terminal wisata desa"),
    ],
    correctOptionId: "quiz_007_option_2",
    correctAnswerIndex: 2,
    correctAnswer: "Museum budaya Jawa dekat Keraton",
    explanation: "Museum Sonobudoyo menyimpan koleksi budaya Jawa.",
    category: "Budaya",
    difficulty: "normal",
    destinationId: "museum-sonobudoyo",
    destinationSlug: "museum-sonobudoyo",
    destinationName: "Museum Sonobudoyo",
  ),
  QuizQuestionModel(
    id: "quiz_008",
    question: "Apa daya tarik utama Ullen Sentalu dalam wisata Jogja?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_008_option_0", text: "Jalan kuliner gudeg"),
      QuizOptionModel(id: "quiz_008_option_1", text: "Pasar batik tertua"),
      QuizOptionModel(
        id: "quiz_008_option_2",
        text: "Bangunan mercusuar pantai",
      ),
      QuizOptionModel(
        id: "quiz_008_option_3",
        text: "Museum budaya Jawa di Kaliurang",
      ),
    ],
    correctOptionId: "quiz_008_option_3",
    correctAnswerIndex: 3,
    correctAnswer: "Museum budaya Jawa di Kaliurang",
    explanation:
        "Ullen Sentalu terkenal dengan narasi budaya Jawa yang elegan.",
    category: "Budaya",
    difficulty: "normal",
    destinationId: "museum-ullen-sentalu",
    destinationSlug: "museum-ullen-sentalu",
    destinationName: "Museum Ullen Sentalu",
  ),
  QuizQuestionModel(
    id: "quiz_009",
    question: "Apa daya tarik utama Candi Prambanan dalam wisata Jogja?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_009_option_0",
        text: "Kompleks candi Hindu besar",
      ),
      QuizOptionModel(id: "quiz_009_option_1", text: "Masjid agung keraton"),
      QuizOptionModel(
        id: "quiz_009_option_2",
        text: "Museum lukisan ekspresionis",
      ),
      QuizOptionModel(id: "quiz_009_option_3", text: "Kampung wisata kuliner"),
    ],
    correctOptionId: "quiz_009_option_0",
    correctAnswerIndex: 0,
    correctAnswer: "Kompleks candi Hindu besar",
    explanation: "Prambanan adalah kompleks candi Hindu penting di Yogyakarta.",
    category: "Sejarah",
    difficulty: "normal",
    destinationId: "candi-prambanan",
    destinationSlug: "candi-prambanan",
    destinationName: "Candi Prambanan",
  ),
  QuizQuestionModel(
    id: "quiz_010",
    question: "Apa daya tarik utama Ratu Boko dalam wisata Jogja?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_010_option_0",
        text: "Goa horizontal bawah laut",
      ),
      QuizOptionModel(
        id: "quiz_010_option_1",
        text: "Situs arkeologi bukit untuk sunset",
      ),
      QuizOptionModel(id: "quiz_010_option_2", text: "Terminal bus antarkota"),
      QuizOptionModel(id: "quiz_010_option_3", text: "Kampung batik kayu"),
    ],
    correctOptionId: "quiz_010_option_1",
    correctAnswerIndex: 1,
    correctAnswer: "Situs arkeologi bukit untuk sunset",
    explanation: "Ratu Boko dikenal sebagai situs bukit dengan panorama senja.",
    category: "Sejarah",
    difficulty: "normal",
    destinationId: "ratu-boko",
    destinationSlug: "ratu-boko",
    destinationName: "Ratu Boko",
  ),
  QuizQuestionModel(
    id: "quiz_011",
    question: "Apa daya tarik utama Candi Sambisari dalam wisata Jogja?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_011_option_0",
        text: "Panggung sendratari malam",
      ),
      QuizOptionModel(id: "quiz_011_option_1", text: "Pusat oleh-oleh bakpia"),
      QuizOptionModel(
        id: "quiz_011_option_2",
        text: "Candi yang ditemukan terkubur tanah",
      ),
      QuizOptionModel(
        id: "quiz_011_option_3",
        text: "Pasar burung tradisional",
      ),
    ],
    correctOptionId: "quiz_011_option_2",
    correctAnswerIndex: 2,
    correctAnswer: "Candi yang ditemukan terkubur tanah",
    explanation:
        "Candi Sambisari terkenal karena ditemukan terkubur dan berada lebih rendah dari tanah sekitar.",
    category: "Sejarah",
    difficulty: "normal",
    destinationId: null,
    destinationSlug: null,
    destinationName: null,
  ),
  QuizQuestionModel(
    id: "quiz_012",
    question: "Apa daya tarik utama Candi Ijo dalam wisata Jogja?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_012_option_0", text: "Warung kopi dekat sawah"),
      QuizOptionModel(id: "quiz_012_option_1", text: "Taman air bekas istana"),
      QuizOptionModel(id: "quiz_012_option_2", text: "Kampung kerajinan perak"),
      QuizOptionModel(
        id: "quiz_012_option_3",
        text: "Candi di perbukitan dengan panorama",
      ),
    ],
    correctOptionId: "quiz_012_option_3",
    correctAnswerIndex: 3,
    correctAnswer: "Candi di perbukitan dengan panorama",
    explanation:
        "Candi Ijo berada di area perbukitan dan dikenal dengan pemandangan luas.",
    category: "Sejarah",
    difficulty: "normal",
    destinationId: null,
    destinationSlug: null,
    destinationName: null,
  ),
  QuizQuestionModel(
    id: "quiz_013",
    question: "Apa daya tarik utama Kalibiru dalam wisata Jogja?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_013_option_0",
        text: "Wisata alam dengan spot pandang Waduk Sermo",
      ),
      QuizOptionModel(id: "quiz_013_option_1", text: "Museum koleksi keris"),
      QuizOptionModel(
        id: "quiz_013_option_2",
        text: "Kampung wisata batik kayu",
      ),
      QuizOptionModel(id: "quiz_013_option_3", text: "Jalan belanja Malioboro"),
    ],
    correctOptionId: "quiz_013_option_0",
    correctAnswerIndex: 0,
    correctAnswer: "Wisata alam dengan spot pandang Waduk Sermo",
    explanation:
        "Kalibiru populer dengan panorama alam dan spot foto ketinggian.",
    category: "Alam",
    difficulty: "normal",
    destinationId: "kalibiru",
    destinationSlug: "kalibiru",
    destinationName: "Kalibiru",
  ),
  QuizQuestionModel(
    id: "quiz_014",
    question: "Apa daya tarik utama Pantai Parangtritis dalam wisata Jogja?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_014_option_0", text: "Museum perjuangan kota"),
      QuizOptionModel(
        id: "quiz_014_option_1",
        text: "Pantai ikonik Laut Selatan",
      ),
      QuizOptionModel(id: "quiz_014_option_2", text: "Sentra kerajinan perak"),
      QuizOptionModel(id: "quiz_014_option_3", text: "Kawasan kuliner gudeg"),
    ],
    correctOptionId: "quiz_014_option_1",
    correctAnswerIndex: 1,
    correctAnswer: "Pantai ikonik Laut Selatan",
    explanation:
        "Parangtritis melekat dengan wisata pantai dan budaya Laut Selatan.",
    category: "Alam",
    difficulty: "normal",
    destinationId: "pantai-parangtritis",
    destinationSlug: "pantai-parangtritis",
    destinationName: "Pantai Parangtritis",
  ),
  QuizQuestionModel(
    id: "quiz_015",
    question:
        "Apa daya tarik utama Gumuk Pasir Parangkusumo dalam wisata Jogja?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_015_option_0", text: "Pasar buku tradisional"),
      QuizOptionModel(id: "quiz_015_option_1", text: "Istana air dalam kota"),
      QuizOptionModel(
        id: "quiz_015_option_2",
        text: "Bentang pasir unik dekat pantai",
      ),
      QuizOptionModel(id: "quiz_015_option_3", text: "Kampung wisata kopi"),
    ],
    correctOptionId: "quiz_015_option_2",
    correctAnswerIndex: 2,
    correctAnswer: "Bentang pasir unik dekat pantai",
    explanation:
        "Gumuk Pasir Parangkusumo dikenal sebagai bentang pasir unik di Bantul.",
    category: "Alam",
    difficulty: "normal",
    destinationId: "gumuk-pasir-parangkusumo",
    destinationSlug: "gumuk-pasir-parangkusumo",
    destinationName: "Gumuk Pasir Parangkusumo",
  ),
  QuizQuestionModel(
    id: "quiz_016",
    question: "Apa daya tarik utama Hutan Pinus Mangunan dalam wisata Jogja?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_016_option_0", text: "Museum budaya keraton"),
      QuizOptionModel(id: "quiz_016_option_1", text: "Candi Hindu utama"),
      QuizOptionModel(id: "quiz_016_option_2", text: "Jalan ikonik belanja"),
      QuizOptionModel(
        id: "quiz_016_option_3",
        text: "Hutan pinus untuk wisata alam",
      ),
    ],
    correctOptionId: "quiz_016_option_3",
    correctAnswerIndex: 3,
    correctAnswer: "Hutan pinus untuk wisata alam",
    explanation: "Hutan Pinus Mangunan menawarkan suasana alam dan fotografi.",
    category: "Alam",
    difficulty: "normal",
    destinationId: "hutan-pinus-mangunan",
    destinationSlug: "hutan-pinus-mangunan",
    destinationName: "Hutan Pinus Mangunan",
  ),
  QuizQuestionModel(
    id: "quiz_017",
    question: "Apa daya tarik utama HeHa Sky View dalam wisata Jogja?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_017_option_0",
        text: "Spot foto dan panorama malam",
      ),
      QuizOptionModel(id: "quiz_017_option_1", text: "Desa wisata gerabah"),
      QuizOptionModel(
        id: "quiz_017_option_2",
        text: "Museum perjuangan nasional",
      ),
      QuizOptionModel(id: "quiz_017_option_3", text: "Situs candi kuno"),
    ],
    correctOptionId: "quiz_017_option_0",
    correctAnswerIndex: 0,
    correctAnswer: "Spot foto dan panorama malam",
    explanation:
        "HeHa Sky View dikenal dengan spot foto modern dan panorama kota.",
    category: "Foto",
    difficulty: "normal",
    destinationId: "heha-sky-view",
    destinationSlug: "heha-sky-view",
    destinationName: "HeHa Sky View",
  ),
  QuizQuestionModel(
    id: "quiz_018",
    question: "Apa daya tarik utama Bukit Bintang dalam wisata Jogja?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_018_option_0", text: "Sentra bakpia Pathuk"),
      QuizOptionModel(
        id: "quiz_018_option_1",
        text: "Tempat melihat lampu kota malam",
      ),
      QuizOptionModel(id: "quiz_018_option_2", text: "Museum seni lukis"),
      QuizOptionModel(id: "quiz_018_option_3", text: "Kompleks keraton utama"),
    ],
    correctOptionId: "quiz_018_option_1",
    correctAnswerIndex: 1,
    correctAnswer: "Tempat melihat lampu kota malam",
    explanation:
        "Bukit Bintang populer untuk menikmati pemandangan malam dari perbukitan.",
    category: "Alam",
    difficulty: "normal",
    destinationId: "bukit-bintang",
    destinationSlug: "bukit-bintang",
    destinationName: "Bukit Bintang",
  ),
  QuizQuestionModel(
    id: "quiz_019",
    question: "Apa daya tarik utama Kopi Klotok dalam wisata Jogja?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_019_option_0", text: "Museum budaya klasik"),
      QuizOptionModel(
        id: "quiz_019_option_1",
        text: "Pusat belanja batik modern",
      ),
      QuizOptionModel(
        id: "quiz_019_option_2",
        text: "Warung rumahan bernuansa desa",
      ),
      QuizOptionModel(id: "quiz_019_option_3", text: "Candi di perbukitan"),
    ],
    correctOptionId: "quiz_019_option_2",
    correctAnswerIndex: 2,
    correctAnswer: "Warung rumahan bernuansa desa",
    explanation: "Kopi Klotok terkenal dengan menu rumahan dan suasana desa.",
    category: "Kuliner",
    difficulty: "normal",
    destinationId: "kopi-klotok",
    destinationSlug: "kopi-klotok",
    destinationName: "Kopi Klotok",
  ),
  QuizQuestionModel(
    id: "quiz_020",
    question: "Apa daya tarik utama Bakpia Pathok dalam wisata Jogja?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_020_option_0", text: "Candi terkubur tanah"),
      QuizOptionModel(id: "quiz_020_option_1", text: "Upacara labuhan pantai"),
      QuizOptionModel(id: "quiz_020_option_2", text: "Panggung tari kolosal"),
      QuizOptionModel(
        id: "quiz_020_option_3",
        text: "Oleh-oleh khas yang populer",
      ),
    ],
    correctOptionId: "quiz_020_option_3",
    correctAnswerIndex: 3,
    correctAnswer: "Oleh-oleh khas yang populer",
    explanation:
        "Bakpia Pathok menjadi oleh-oleh yang sangat melekat dengan Jogja.",
    category: "Kuliner",
    difficulty: "normal",
    destinationId: "bakpia-pathok-25",
    destinationSlug: "bakpia-pathok-25",
    destinationName: "Bakpia Pathok 25",
  ),
  QuizQuestionModel(
    id: "quiz_021",
    question: "Apa daya tarik utama Angkringan Lik Man dalam wisata Jogja?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_021_option_0",
        text: "Angkringan legendaris kopi joss",
      ),
      QuizOptionModel(id: "quiz_021_option_1", text: "Museum lukisan modern"),
      QuizOptionModel(
        id: "quiz_021_option_2",
        text: "Sentra kerajinan gerabah",
      ),
      QuizOptionModel(
        id: "quiz_021_option_3",
        text: "Pantai sunset Gunungkidul",
      ),
    ],
    correctOptionId: "quiz_021_option_0",
    correctAnswerIndex: 0,
    correctAnswer: "Angkringan legendaris kopi joss",
    explanation:
        "Angkringan Lik Man dikenal dengan suasana malam dan kopi joss.",
    category: "Kuliner",
    difficulty: "normal",
    destinationId: "angkringan-lik-man",
    destinationSlug: "angkringan-lik-man",
    destinationName: "Angkringan Lik Man",
  ),
  QuizQuestionModel(
    id: "quiz_022",
    question: "Apa daya tarik utama Gudeg Wijilan dalam wisata Jogja?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_022_option_0", text: "Candi Buddha besar"),
      QuizOptionModel(
        id: "quiz_022_option_1",
        text: "Kawasan kuliner gudeg dekat Keraton",
      ),
      QuizOptionModel(id: "quiz_022_option_2", text: "Desa wisata Merapi"),
      QuizOptionModel(id: "quiz_022_option_3", text: "Museum perak Kotagede"),
    ],
    correctOptionId: "quiz_022_option_1",
    correctAnswerIndex: 1,
    correctAnswer: "Kawasan kuliner gudeg dekat Keraton",
    explanation:
        "Wijilan dikenal sebagai salah satu kawasan kuliner gudeg di Jogja.",
    category: "Kuliner",
    difficulty: "normal",
    destinationId: "gudeg-yu-djum-wijilan",
    destinationSlug: "gudeg-yu-djum-wijilan",
    destinationName: "Gudeg Yu Djum Wijilan",
  ),
  QuizQuestionModel(
    id: "quiz_023",
    question: "Apa daya tarik utama Sate Ratu dalam wisata Jogja?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_023_option_0", text: "Museum keris klasik"),
      QuizOptionModel(id: "quiz_023_option_1", text: "Kompleks candi Hindu"),
      QuizOptionModel(
        id: "quiz_023_option_2",
        text: "Kuliner sate populer di Jogja",
      ),
      QuizOptionModel(id: "quiz_023_option_3", text: "Spot sunset perbukitan"),
    ],
    correctOptionId: "quiz_023_option_2",
    correctAnswerIndex: 2,
    correctAnswer: "Kuliner sate populer di Jogja",
    explanation: "Sate Ratu dikenal sebagai salah satu kuliner populer Jogja.",
    category: "Kuliner",
    difficulty: "normal",
    destinationId: null,
    destinationSlug: null,
    destinationName: null,
  ),
  QuizQuestionModel(
    id: "quiz_024",
    question: "Apa daya tarik utama Bakmi Jawa Mbah Gito dalam wisata Jogja?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_024_option_0", text: "Sentra kerajinan perak"),
      QuizOptionModel(
        id: "quiz_024_option_1",
        text: "Museum perjuangan kolonial",
      ),
      QuizOptionModel(id: "quiz_024_option_2", text: "Wisata air pegunungan"),
      QuizOptionModel(
        id: "quiz_024_option_3",
        text: "Bakmi Jawa dengan suasana tradisional",
      ),
    ],
    correctOptionId: "quiz_024_option_3",
    correctAnswerIndex: 3,
    correctAnswer: "Bakmi Jawa dengan suasana tradisional",
    explanation:
        "Bakmi Jawa Mbah Gito dikenal lewat bakmi dan atmosfer tradisional.",
    category: "Kuliner",
    difficulty: "normal",
    destinationId: null,
    destinationSlug: null,
    destinationName: null,
  ),
  QuizQuestionModel(
    id: "quiz_025",
    question: "Apa daya tarik utama Soto Bathok Mbah Katro dalam wisata Jogja?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_025_option_0",
        text: "Soto dalam bathok kelapa",
      ),
      QuizOptionModel(id: "quiz_025_option_1", text: "Panggung tari Ramayana"),
      QuizOptionModel(id: "quiz_025_option_2", text: "Pusat oleh-oleh batik"),
      QuizOptionModel(id: "quiz_025_option_3", text: "Candi di lereng Merapi"),
    ],
    correctOptionId: "quiz_025_option_0",
    correctAnswerIndex: 0,
    correctAnswer: "Soto dalam bathok kelapa",
    explanation:
        "Soto Bathok Mbah Katro dikenal dengan penyajian soto yang khas.",
    category: "Kuliner",
    difficulty: "normal",
    destinationId: null,
    destinationSlug: null,
    destinationName: null,
  ),
  QuizQuestionModel(
    id: "quiz_026",
    question: "Apa daya tarik utama Sendratari Ramayana dalam wisata Jogja?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_026_option_0", text: "Pasar malam tahunan"),
      QuizOptionModel(
        id: "quiz_026_option_1",
        text: "Pertunjukan tari berlatar Prambanan",
      ),
      QuizOptionModel(
        id: "quiz_026_option_2",
        text: "Museum teknologi penerbangan",
      ),
      QuizOptionModel(id: "quiz_026_option_3", text: "Desa wisata gerabah"),
    ],
    correctOptionId: "quiz_026_option_1",
    correctAnswerIndex: 1,
    correctAnswer: "Pertunjukan tari berlatar Prambanan",
    explanation:
        "Sendratari Ramayana mengangkat kisah Ramayana lewat tari dan musik.",
    category: "Seni",
    difficulty: "normal",
    destinationId: "sendratari-ramayana-prambanan",
    destinationSlug: "sendratari-ramayana-prambanan",
    destinationName: "Sendratari Ramayana Prambanan",
  ),
  QuizQuestionModel(
    id: "quiz_027",
    question: "Apa daya tarik utama Museum Affandi dalam wisata Jogja?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_027_option_0", text: "Pantai pasir putih"),
      QuizOptionModel(id: "quiz_027_option_1", text: "Sentra bakmi Jawa"),
      QuizOptionModel(
        id: "quiz_027_option_2",
        text: "Museum karya pelukis Affandi",
      ),
      QuizOptionModel(id: "quiz_027_option_3", text: "Desa wisata Merapi"),
    ],
    correctOptionId: "quiz_027_option_2",
    correctAnswerIndex: 2,
    correctAnswer: "Museum karya pelukis Affandi",
    explanation: "Museum Affandi menyimpan karya dan kisah pelukis Affandi.",
    category: "Seni",
    difficulty: "normal",
    destinationId: "museum-affandi",
    destinationSlug: "museum-affandi",
    destinationName: "Museum Affandi",
  ),
  QuizQuestionModel(
    id: "quiz_028",
    question: "Apa daya tarik utama Kasongan dalam wisata Jogja?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_028_option_0", text: "Museum perjuangan kota"),
      QuizOptionModel(id: "quiz_028_option_1", text: "Kawasan candi Hindu"),
      QuizOptionModel(
        id: "quiz_028_option_2",
        text: "Jalan kuliner angkringan",
      ),
      QuizOptionModel(
        id: "quiz_028_option_3",
        text: "Sentra kerajinan gerabah Bantul",
      ),
    ],
    correctOptionId: "quiz_028_option_3",
    correctAnswerIndex: 3,
    correctAnswer: "Sentra kerajinan gerabah Bantul",
    explanation:
        "Kasongan terkenal sebagai sentra gerabah dan kerajinan tanah liat.",
    category: "Kerajinan",
    difficulty: "normal",
    destinationId: "desa-wisata-kasongan",
    destinationSlug: "desa-wisata-kasongan",
    destinationName: "Desa Wisata Kasongan",
  ),
  QuizQuestionModel(
    id: "quiz_029",
    question: "Apa daya tarik utama Krebet dalam wisata Jogja?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_029_option_0", text: "Desa wisata batik kayu"),
      QuizOptionModel(id: "quiz_029_option_1", text: "Sentra kopi joss"),
      QuizOptionModel(id: "quiz_029_option_2", text: "Terminal kota tua"),
      QuizOptionModel(id: "quiz_029_option_3", text: "Pantai pasir besi"),
    ],
    correctOptionId: "quiz_029_option_0",
    correctAnswerIndex: 0,
    correctAnswer: "Desa wisata batik kayu",
    explanation: "Krebet dikenal dengan kerajinan batik di media kayu.",
    category: "Kerajinan",
    difficulty: "normal",
    destinationId: "desa-wisata-krebet",
    destinationSlug: "desa-wisata-krebet",
    destinationName: "Desa Wisata Krebet",
  ),
  QuizQuestionModel(
    id: "quiz_030",
    question: "Apa daya tarik utama Pentingsari dalam wisata Jogja?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_030_option_0", text: "Jalan belanja ikonik"),
      QuizOptionModel(
        id: "quiz_030_option_1",
        text: "Desa wisata lereng Merapi",
      ),
      QuizOptionModel(id: "quiz_030_option_2", text: "Museum seni lukis"),
      QuizOptionModel(id: "quiz_030_option_3", text: "Kawasan istana air"),
    ],
    correctOptionId: "quiz_030_option_1",
    correctAnswerIndex: 1,
    correctAnswer: "Desa wisata lereng Merapi",
    explanation:
        "Pentingsari menawarkan kegiatan edukasi dan suasana desa lereng Merapi.",
    category: "Desa Wisata",
    difficulty: "normal",
    destinationId: "desa-wisata-pentingsari",
    destinationSlug: "desa-wisata-pentingsari",
    destinationName: "Desa Wisata Pentingsari",
  ),
  QuizQuestionModel(
    id: "quiz_031",
    question: "Kategori yang paling tepat untuk Keraton Yogyakarta adalah apa?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_031_option_0", text: "Kuliner"),
      QuizOptionModel(id: "quiz_031_option_1", text: "Budaya"),
      QuizOptionModel(id: "quiz_031_option_2", text: "Alam"),
      QuizOptionModel(id: "quiz_031_option_3", text: "Belanja"),
    ],
    correctOptionId: "quiz_031_option_1",
    correctAnswerIndex: 1,
    correctAnswer: "Budaya",
    explanation:
        "Keraton Yogyakarta paling sesuai ditampilkan sebagai kategori Budaya.",
    category: "Budaya",
    difficulty: "normal",
    destinationId: "keraton-yogyakarta",
    destinationSlug: "keraton-yogyakarta",
    destinationName: "Keraton Yogyakarta",
  ),
  QuizQuestionModel(
    id: "quiz_032",
    question: "Kategori yang paling tepat untuk Taman Sari adalah apa?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_032_option_0", text: "Alam"),
      QuizOptionModel(id: "quiz_032_option_1", text: "Kuliner"),
      QuizOptionModel(id: "quiz_032_option_2", text: "Sejarah"),
      QuizOptionModel(id: "quiz_032_option_3", text: "Foto"),
    ],
    correctOptionId: "quiz_032_option_2",
    correctAnswerIndex: 2,
    correctAnswer: "Sejarah",
    explanation:
        "Taman Sari paling sesuai ditampilkan sebagai kategori Sejarah.",
    category: "Sejarah",
    difficulty: "normal",
    destinationId: "taman-sari",
    destinationSlug: "taman-sari",
    destinationName: "Taman Sari",
  ),
  QuizQuestionModel(
    id: "quiz_033",
    question: "Kategori yang paling tepat untuk Malioboro adalah apa?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_033_option_0", text: "Kerajinan"),
      QuizOptionModel(id: "quiz_033_option_1", text: "Religi"),
      QuizOptionModel(id: "quiz_033_option_2", text: "Kuliner"),
      QuizOptionModel(id: "quiz_033_option_3", text: "Ikonik"),
    ],
    correctOptionId: "quiz_033_option_3",
    correctAnswerIndex: 3,
    correctAnswer: "Ikonik",
    explanation: "Malioboro paling sesuai ditampilkan sebagai kategori Ikonik.",
    category: "Ikonik",
    difficulty: "normal",
    destinationId: "malioboro",
    destinationSlug: "malioboro",
    destinationName: "Malioboro",
  ),
  QuizQuestionModel(
    id: "quiz_034",
    question: "Kategori yang paling tepat untuk Tugu Yogyakarta adalah apa?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_034_option_0", text: "Ikonik"),
      QuizOptionModel(id: "quiz_034_option_1", text: "Religi"),
      QuizOptionModel(id: "quiz_034_option_2", text: "Kuliner"),
      QuizOptionModel(id: "quiz_034_option_3", text: "Kerajinan"),
    ],
    correctOptionId: "quiz_034_option_0",
    correctAnswerIndex: 0,
    correctAnswer: "Ikonik",
    explanation:
        "Tugu Yogyakarta paling sesuai ditampilkan sebagai kategori Ikonik.",
    category: "Ikonik",
    difficulty: "normal",
    destinationId: "tugu-yogyakarta",
    destinationSlug: "tugu-yogyakarta",
    destinationName: "Tugu Yogyakarta",
  ),
  QuizQuestionModel(
    id: "quiz_035",
    question: "Kategori yang paling tepat untuk Kotagede adalah apa?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_035_option_0", text: "Kuliner"),
      QuizOptionModel(id: "quiz_035_option_1", text: "Sejarah"),
      QuizOptionModel(id: "quiz_035_option_2", text: "Alam"),
      QuizOptionModel(id: "quiz_035_option_3", text: "Foto"),
    ],
    correctOptionId: "quiz_035_option_1",
    correctAnswerIndex: 1,
    correctAnswer: "Sejarah",
    explanation: "Kotagede paling sesuai ditampilkan sebagai kategori Sejarah.",
    category: "Sejarah",
    difficulty: "normal",
    destinationId: "kotagede",
    destinationSlug: "kotagede",
    destinationName: "Kotagede",
  ),
  QuizQuestionModel(
    id: "quiz_036",
    question: "Kategori yang paling tepat untuk Vredeburg adalah apa?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_036_option_0", text: "Alam"),
      QuizOptionModel(id: "quiz_036_option_1", text: "Kuliner"),
      QuizOptionModel(id: "quiz_036_option_2", text: "Sejarah"),
      QuizOptionModel(id: "quiz_036_option_3", text: "Foto"),
    ],
    correctOptionId: "quiz_036_option_2",
    correctAnswerIndex: 2,
    correctAnswer: "Sejarah",
    explanation:
        "Vredeburg paling sesuai ditampilkan sebagai kategori Sejarah.",
    category: "Sejarah",
    difficulty: "normal",
    destinationId: "museum-benteng-vredeburg",
    destinationSlug: "museum-benteng-vredeburg",
    destinationName: "Museum Benteng Vredeburg",
  ),
  QuizQuestionModel(
    id: "quiz_037",
    question: "Kategori yang paling tepat untuk Sonobudoyo adalah apa?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_037_option_0", text: "Belanja"),
      QuizOptionModel(id: "quiz_037_option_1", text: "Kuliner"),
      QuizOptionModel(id: "quiz_037_option_2", text: "Alam"),
      QuizOptionModel(id: "quiz_037_option_3", text: "Budaya"),
    ],
    correctOptionId: "quiz_037_option_3",
    correctAnswerIndex: 3,
    correctAnswer: "Budaya",
    explanation:
        "Sonobudoyo paling sesuai ditampilkan sebagai kategori Budaya.",
    category: "Budaya",
    difficulty: "normal",
    destinationId: "museum-sonobudoyo",
    destinationSlug: "museum-sonobudoyo",
    destinationName: "Museum Sonobudoyo",
  ),
  QuizQuestionModel(
    id: "quiz_038",
    question: "Kategori yang paling tepat untuk Ullen Sentalu adalah apa?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_038_option_0", text: "Budaya"),
      QuizOptionModel(id: "quiz_038_option_1", text: "Kuliner"),
      QuizOptionModel(id: "quiz_038_option_2", text: "Alam"),
      QuizOptionModel(id: "quiz_038_option_3", text: "Belanja"),
    ],
    correctOptionId: "quiz_038_option_0",
    correctAnswerIndex: 0,
    correctAnswer: "Budaya",
    explanation:
        "Ullen Sentalu paling sesuai ditampilkan sebagai kategori Budaya.",
    category: "Budaya",
    difficulty: "normal",
    destinationId: "museum-ullen-sentalu",
    destinationSlug: "museum-ullen-sentalu",
    destinationName: "Museum Ullen Sentalu",
  ),
  QuizQuestionModel(
    id: "quiz_039",
    question: "Kategori yang paling tepat untuk Candi Prambanan adalah apa?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_039_option_0", text: "Kuliner"),
      QuizOptionModel(id: "quiz_039_option_1", text: "Sejarah"),
      QuizOptionModel(id: "quiz_039_option_2", text: "Alam"),
      QuizOptionModel(id: "quiz_039_option_3", text: "Foto"),
    ],
    correctOptionId: "quiz_039_option_1",
    correctAnswerIndex: 1,
    correctAnswer: "Sejarah",
    explanation:
        "Candi Prambanan paling sesuai ditampilkan sebagai kategori Sejarah.",
    category: "Sejarah",
    difficulty: "normal",
    destinationId: "candi-prambanan",
    destinationSlug: "candi-prambanan",
    destinationName: "Candi Prambanan",
  ),
  QuizQuestionModel(
    id: "quiz_040",
    question: "Kategori yang paling tepat untuk Ratu Boko adalah apa?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_040_option_0", text: "Alam"),
      QuizOptionModel(id: "quiz_040_option_1", text: "Kuliner"),
      QuizOptionModel(id: "quiz_040_option_2", text: "Sejarah"),
      QuizOptionModel(id: "quiz_040_option_3", text: "Foto"),
    ],
    correctOptionId: "quiz_040_option_2",
    correctAnswerIndex: 2,
    correctAnswer: "Sejarah",
    explanation:
        "Ratu Boko paling sesuai ditampilkan sebagai kategori Sejarah.",
    category: "Sejarah",
    difficulty: "normal",
    destinationId: "ratu-boko",
    destinationSlug: "ratu-boko",
    destinationName: "Ratu Boko",
  ),
  QuizQuestionModel(
    id: "quiz_041",
    question: "Kategori yang paling tepat untuk Candi Sambisari adalah apa?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_041_option_0", text: "Foto"),
      QuizOptionModel(id: "quiz_041_option_1", text: "Kuliner"),
      QuizOptionModel(id: "quiz_041_option_2", text: "Alam"),
      QuizOptionModel(id: "quiz_041_option_3", text: "Sejarah"),
    ],
    correctOptionId: "quiz_041_option_3",
    correctAnswerIndex: 3,
    correctAnswer: "Sejarah",
    explanation:
        "Candi Sambisari paling sesuai ditampilkan sebagai kategori Sejarah.",
    category: "Sejarah",
    difficulty: "normal",
    destinationId: null,
    destinationSlug: null,
    destinationName: null,
  ),
  QuizQuestionModel(
    id: "quiz_042",
    question: "Kategori yang paling tepat untuk Candi Ijo adalah apa?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_042_option_0", text: "Sejarah"),
      QuizOptionModel(id: "quiz_042_option_1", text: "Kuliner"),
      QuizOptionModel(id: "quiz_042_option_2", text: "Alam"),
      QuizOptionModel(id: "quiz_042_option_3", text: "Foto"),
    ],
    correctOptionId: "quiz_042_option_0",
    correctAnswerIndex: 0,
    correctAnswer: "Sejarah",
    explanation:
        "Candi Ijo paling sesuai ditampilkan sebagai kategori Sejarah.",
    category: "Sejarah",
    difficulty: "normal",
    destinationId: null,
    destinationSlug: null,
    destinationName: null,
  ),
  QuizQuestionModel(
    id: "quiz_043",
    question: "Kategori yang paling tepat untuk Kalibiru adalah apa?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_043_option_0", text: "Kuliner"),
      QuizOptionModel(id: "quiz_043_option_1", text: "Alam"),
      QuizOptionModel(id: "quiz_043_option_2", text: "Sejarah"),
      QuizOptionModel(id: "quiz_043_option_3", text: "Belanja"),
    ],
    correctOptionId: "quiz_043_option_1",
    correctAnswerIndex: 1,
    correctAnswer: "Alam",
    explanation: "Kalibiru paling sesuai ditampilkan sebagai kategori Alam.",
    category: "Alam",
    difficulty: "normal",
    destinationId: "kalibiru",
    destinationSlug: "kalibiru",
    destinationName: "Kalibiru",
  ),
  QuizQuestionModel(
    id: "quiz_044",
    question:
        "Kategori yang paling tepat untuk Pantai Parangtritis adalah apa?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_044_option_0", text: "Sejarah"),
      QuizOptionModel(id: "quiz_044_option_1", text: "Kuliner"),
      QuizOptionModel(id: "quiz_044_option_2", text: "Alam"),
      QuizOptionModel(id: "quiz_044_option_3", text: "Belanja"),
    ],
    correctOptionId: "quiz_044_option_2",
    correctAnswerIndex: 2,
    correctAnswer: "Alam",
    explanation:
        "Pantai Parangtritis paling sesuai ditampilkan sebagai kategori Alam.",
    category: "Alam",
    difficulty: "normal",
    destinationId: "pantai-parangtritis",
    destinationSlug: "pantai-parangtritis",
    destinationName: "Pantai Parangtritis",
  ),
  QuizQuestionModel(
    id: "quiz_045",
    question:
        "Kategori yang paling tepat untuk Gumuk Pasir Parangkusumo adalah apa?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_045_option_0", text: "Belanja"),
      QuizOptionModel(id: "quiz_045_option_1", text: "Kuliner"),
      QuizOptionModel(id: "quiz_045_option_2", text: "Sejarah"),
      QuizOptionModel(id: "quiz_045_option_3", text: "Alam"),
    ],
    correctOptionId: "quiz_045_option_3",
    correctAnswerIndex: 3,
    correctAnswer: "Alam",
    explanation:
        "Gumuk Pasir Parangkusumo paling sesuai ditampilkan sebagai kategori Alam.",
    category: "Alam",
    difficulty: "normal",
    destinationId: "gumuk-pasir-parangkusumo",
    destinationSlug: "gumuk-pasir-parangkusumo",
    destinationName: "Gumuk Pasir Parangkusumo",
  ),
  QuizQuestionModel(
    id: "quiz_046",
    question:
        "Kategori yang paling tepat untuk Hutan Pinus Mangunan adalah apa?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_046_option_0", text: "Alam"),
      QuizOptionModel(id: "quiz_046_option_1", text: "Kuliner"),
      QuizOptionModel(id: "quiz_046_option_2", text: "Sejarah"),
      QuizOptionModel(id: "quiz_046_option_3", text: "Belanja"),
    ],
    correctOptionId: "quiz_046_option_0",
    correctAnswerIndex: 0,
    correctAnswer: "Alam",
    explanation:
        "Hutan Pinus Mangunan paling sesuai ditampilkan sebagai kategori Alam.",
    category: "Alam",
    difficulty: "normal",
    destinationId: "hutan-pinus-mangunan",
    destinationSlug: "hutan-pinus-mangunan",
    destinationName: "Hutan Pinus Mangunan",
  ),
  QuizQuestionModel(
    id: "quiz_047",
    question: "Kategori yang paling tepat untuk HeHa Sky View adalah apa?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_047_option_0", text: "Sejarah"),
      QuizOptionModel(id: "quiz_047_option_1", text: "Foto"),
      QuizOptionModel(id: "quiz_047_option_2", text: "Kuliner"),
      QuizOptionModel(id: "quiz_047_option_3", text: "Religi"),
    ],
    correctOptionId: "quiz_047_option_1",
    correctAnswerIndex: 1,
    correctAnswer: "Foto",
    explanation:
        "HeHa Sky View paling sesuai ditampilkan sebagai kategori Foto.",
    category: "Foto",
    difficulty: "normal",
    destinationId: "heha-sky-view",
    destinationSlug: "heha-sky-view",
    destinationName: "HeHa Sky View",
  ),
  QuizQuestionModel(
    id: "quiz_048",
    question: "Kategori yang paling tepat untuk Bukit Bintang adalah apa?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_048_option_0", text: "Sejarah"),
      QuizOptionModel(id: "quiz_048_option_1", text: "Kuliner"),
      QuizOptionModel(id: "quiz_048_option_2", text: "Alam"),
      QuizOptionModel(id: "quiz_048_option_3", text: "Belanja"),
    ],
    correctOptionId: "quiz_048_option_2",
    correctAnswerIndex: 2,
    correctAnswer: "Alam",
    explanation:
        "Bukit Bintang paling sesuai ditampilkan sebagai kategori Alam.",
    category: "Alam",
    difficulty: "normal",
    destinationId: "bukit-bintang",
    destinationSlug: "bukit-bintang",
    destinationName: "Bukit Bintang",
  ),
  QuizQuestionModel(
    id: "quiz_049",
    question: "Kategori yang paling tepat untuk Kopi Klotok adalah apa?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_049_option_0", text: "Belanja"),
      QuizOptionModel(id: "quiz_049_option_1", text: "Sejarah"),
      QuizOptionModel(id: "quiz_049_option_2", text: "Alam"),
      QuizOptionModel(id: "quiz_049_option_3", text: "Kuliner"),
    ],
    correctOptionId: "quiz_049_option_3",
    correctAnswerIndex: 3,
    correctAnswer: "Kuliner",
    explanation:
        "Kopi Klotok paling sesuai ditampilkan sebagai kategori Kuliner.",
    category: "Kuliner",
    difficulty: "normal",
    destinationId: "kopi-klotok",
    destinationSlug: "kopi-klotok",
    destinationName: "Kopi Klotok",
  ),
  QuizQuestionModel(
    id: "quiz_050",
    question: "Kategori yang paling tepat untuk Bakpia Pathok adalah apa?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_050_option_0", text: "Kuliner"),
      QuizOptionModel(id: "quiz_050_option_1", text: "Sejarah"),
      QuizOptionModel(id: "quiz_050_option_2", text: "Alam"),
      QuizOptionModel(id: "quiz_050_option_3", text: "Belanja"),
    ],
    correctOptionId: "quiz_050_option_0",
    correctAnswerIndex: 0,
    correctAnswer: "Kuliner",
    explanation:
        "Bakpia Pathok paling sesuai ditampilkan sebagai kategori Kuliner.",
    category: "Kuliner",
    difficulty: "normal",
    destinationId: "bakpia-pathok-25",
    destinationSlug: "bakpia-pathok-25",
    destinationName: "Bakpia Pathok 25",
  ),
  QuizQuestionModel(
    id: "quiz_051",
    question: "Kategori yang paling tepat untuk Angkringan Lik Man adalah apa?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_051_option_0", text: "Sejarah"),
      QuizOptionModel(id: "quiz_051_option_1", text: "Kuliner"),
      QuizOptionModel(id: "quiz_051_option_2", text: "Alam"),
      QuizOptionModel(id: "quiz_051_option_3", text: "Belanja"),
    ],
    correctOptionId: "quiz_051_option_1",
    correctAnswerIndex: 1,
    correctAnswer: "Kuliner",
    explanation:
        "Angkringan Lik Man paling sesuai ditampilkan sebagai kategori Kuliner.",
    category: "Kuliner",
    difficulty: "normal",
    destinationId: "angkringan-lik-man",
    destinationSlug: "angkringan-lik-man",
    destinationName: "Angkringan Lik Man",
  ),
  QuizQuestionModel(
    id: "quiz_052",
    question: "Kategori yang paling tepat untuk Gudeg Wijilan adalah apa?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_052_option_0", text: "Alam"),
      QuizOptionModel(id: "quiz_052_option_1", text: "Sejarah"),
      QuizOptionModel(id: "quiz_052_option_2", text: "Kuliner"),
      QuizOptionModel(id: "quiz_052_option_3", text: "Belanja"),
    ],
    correctOptionId: "quiz_052_option_2",
    correctAnswerIndex: 2,
    correctAnswer: "Kuliner",
    explanation:
        "Gudeg Wijilan paling sesuai ditampilkan sebagai kategori Kuliner.",
    category: "Kuliner",
    difficulty: "normal",
    destinationId: "gudeg-yu-djum-wijilan",
    destinationSlug: "gudeg-yu-djum-wijilan",
    destinationName: "Gudeg Yu Djum Wijilan",
  ),
  QuizQuestionModel(
    id: "quiz_053",
    question: "Kategori yang paling tepat untuk Sate Ratu adalah apa?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_053_option_0", text: "Belanja"),
      QuizOptionModel(id: "quiz_053_option_1", text: "Sejarah"),
      QuizOptionModel(id: "quiz_053_option_2", text: "Alam"),
      QuizOptionModel(id: "quiz_053_option_3", text: "Kuliner"),
    ],
    correctOptionId: "quiz_053_option_3",
    correctAnswerIndex: 3,
    correctAnswer: "Kuliner",
    explanation:
        "Sate Ratu paling sesuai ditampilkan sebagai kategori Kuliner.",
    category: "Kuliner",
    difficulty: "normal",
    destinationId: null,
    destinationSlug: null,
    destinationName: null,
  ),
  QuizQuestionModel(
    id: "quiz_054",
    question:
        "Kategori yang paling tepat untuk Bakmi Jawa Mbah Gito adalah apa?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_054_option_0", text: "Kuliner"),
      QuizOptionModel(id: "quiz_054_option_1", text: "Sejarah"),
      QuizOptionModel(id: "quiz_054_option_2", text: "Alam"),
      QuizOptionModel(id: "quiz_054_option_3", text: "Belanja"),
    ],
    correctOptionId: "quiz_054_option_0",
    correctAnswerIndex: 0,
    correctAnswer: "Kuliner",
    explanation:
        "Bakmi Jawa Mbah Gito paling sesuai ditampilkan sebagai kategori Kuliner.",
    category: "Kuliner",
    difficulty: "normal",
    destinationId: null,
    destinationSlug: null,
    destinationName: null,
  ),
  QuizQuestionModel(
    id: "quiz_055",
    question:
        "Kategori yang paling tepat untuk Soto Bathok Mbah Katro adalah apa?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_055_option_0", text: "Sejarah"),
      QuizOptionModel(id: "quiz_055_option_1", text: "Kuliner"),
      QuizOptionModel(id: "quiz_055_option_2", text: "Alam"),
      QuizOptionModel(id: "quiz_055_option_3", text: "Belanja"),
    ],
    correctOptionId: "quiz_055_option_1",
    correctAnswerIndex: 1,
    correctAnswer: "Kuliner",
    explanation:
        "Soto Bathok Mbah Katro paling sesuai ditampilkan sebagai kategori Kuliner.",
    category: "Kuliner",
    difficulty: "normal",
    destinationId: null,
    destinationSlug: null,
    destinationName: null,
  ),
  QuizQuestionModel(
    id: "quiz_056",
    question:
        "Kategori yang paling tepat untuk Sendratari Ramayana adalah apa?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_056_option_0", text: "Alam"),
      QuizOptionModel(id: "quiz_056_option_1", text: "Kuliner"),
      QuizOptionModel(id: "quiz_056_option_2", text: "Seni"),
      QuizOptionModel(id: "quiz_056_option_3", text: "Belanja"),
    ],
    correctOptionId: "quiz_056_option_2",
    correctAnswerIndex: 2,
    correctAnswer: "Seni",
    explanation:
        "Sendratari Ramayana paling sesuai ditampilkan sebagai kategori Seni.",
    category: "Seni",
    difficulty: "normal",
    destinationId: "sendratari-ramayana-prambanan",
    destinationSlug: "sendratari-ramayana-prambanan",
    destinationName: "Sendratari Ramayana Prambanan",
  ),
  QuizQuestionModel(
    id: "quiz_057",
    question: "Kategori yang paling tepat untuk Museum Affandi adalah apa?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_057_option_0", text: "Belanja"),
      QuizOptionModel(id: "quiz_057_option_1", text: "Kuliner"),
      QuizOptionModel(id: "quiz_057_option_2", text: "Alam"),
      QuizOptionModel(id: "quiz_057_option_3", text: "Seni"),
    ],
    correctOptionId: "quiz_057_option_3",
    correctAnswerIndex: 3,
    correctAnswer: "Seni",
    explanation:
        "Museum Affandi paling sesuai ditampilkan sebagai kategori Seni.",
    category: "Seni",
    difficulty: "normal",
    destinationId: "museum-affandi",
    destinationSlug: "museum-affandi",
    destinationName: "Museum Affandi",
  ),
  QuizQuestionModel(
    id: "quiz_058",
    question: "Kategori yang paling tepat untuk Kasongan adalah apa?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_058_option_0", text: "Kerajinan"),
      QuizOptionModel(id: "quiz_058_option_1", text: "Pantai"),
      QuizOptionModel(id: "quiz_058_option_2", text: "Kuliner"),
      QuizOptionModel(id: "quiz_058_option_3", text: "Religi"),
    ],
    correctOptionId: "quiz_058_option_0",
    correctAnswerIndex: 0,
    correctAnswer: "Kerajinan",
    explanation:
        "Kasongan paling sesuai ditampilkan sebagai kategori Kerajinan.",
    category: "Kerajinan",
    difficulty: "normal",
    destinationId: "desa-wisata-kasongan",
    destinationSlug: "desa-wisata-kasongan",
    destinationName: "Desa Wisata Kasongan",
  ),
  QuizQuestionModel(
    id: "quiz_059",
    question: "Kategori yang paling tepat untuk Krebet adalah apa?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_059_option_0", text: "Pantai"),
      QuizOptionModel(id: "quiz_059_option_1", text: "Kerajinan"),
      QuizOptionModel(id: "quiz_059_option_2", text: "Kuliner"),
      QuizOptionModel(id: "quiz_059_option_3", text: "Religi"),
    ],
    correctOptionId: "quiz_059_option_1",
    correctAnswerIndex: 1,
    correctAnswer: "Kerajinan",
    explanation: "Krebet paling sesuai ditampilkan sebagai kategori Kerajinan.",
    category: "Kerajinan",
    difficulty: "normal",
    destinationId: "desa-wisata-krebet",
    destinationSlug: "desa-wisata-krebet",
    destinationName: "Desa Wisata Krebet",
  ),
  QuizQuestionModel(
    id: "quiz_060",
    question: "Kategori yang paling tepat untuk Pentingsari adalah apa?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_060_option_0", text: "Pantai"),
      QuizOptionModel(id: "quiz_060_option_1", text: "Museum"),
      QuizOptionModel(id: "quiz_060_option_2", text: "Desa Wisata"),
      QuizOptionModel(id: "quiz_060_option_3", text: "Belanja"),
    ],
    correctOptionId: "quiz_060_option_2",
    correctAnswerIndex: 2,
    correctAnswer: "Desa Wisata",
    explanation:
        "Pentingsari paling sesuai ditampilkan sebagai kategori Desa Wisata.",
    category: "Desa Wisata",
    difficulty: "normal",
    destinationId: "desa-wisata-pentingsari",
    destinationSlug: "desa-wisata-pentingsari",
    destinationName: "Desa Wisata Pentingsari",
  ),
  QuizQuestionModel(
    id: "quiz_061",
    question:
        "Dalam konteks Jogja, apa makna atau ciri utama Garis imajiner Jogja?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_061_option_0",
        text: "Membagi wilayah pajak kota",
      ),
      QuizOptionModel(
        id: "quiz_061_option_1",
        text: "Menandai rute kereta wisata",
      ),
      QuizOptionModel(
        id: "quiz_061_option_2",
        text: "Menghubungkan Merapi, Tugu, Keraton, dan Laut Selatan",
      ),
      QuizOptionModel(
        id: "quiz_061_option_3",
        text: "Menentukan jam buka pasar",
      ),
    ],
    correctOptionId: "quiz_061_option_2",
    correctAnswerIndex: 2,
    correctAnswer: "Menghubungkan Merapi, Tugu, Keraton, dan Laut Selatan",
    explanation:
        "Garis imajiner sering dipahami sebagai filosofi tata ruang Yogyakarta.",
    category: "Budaya",
    difficulty: "normal",
    destinationId: null,
    destinationSlug: null,
    destinationName: null,
  ),
  QuizQuestionModel(
    id: "quiz_062",
    question: "Dalam konteks Jogja, apa makna atau ciri utama Sumbu filosofi?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_062_option_0", text: "Membatasi area kuliner"),
      QuizOptionModel(
        id: "quiz_062_option_1",
        text: "Mengatur tarif tiket wisata",
      ),
      QuizOptionModel(
        id: "quiz_062_option_2",
        text: "Menentukan jalur bus malam",
      ),
      QuizOptionModel(
        id: "quiz_062_option_3",
        text: "Menjelaskan relasi simbolik ruang kota",
      ),
    ],
    correctOptionId: "quiz_062_option_3",
    correctAnswerIndex: 3,
    correctAnswer: "Menjelaskan relasi simbolik ruang kota",
    explanation: "Sumbu filosofi berkaitan dengan makna tata ruang Jogja.",
    category: "Budaya",
    difficulty: "normal",
    destinationId: null,
    destinationSlug: null,
    destinationName: null,
  ),
  QuizQuestionModel(
    id: "quiz_063",
    question: "Dalam konteks Jogja, apa makna atau ciri utama Gudeg?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_063_option_0",
        text: "Olahan nangka muda bercita rasa manis gurih",
      ),
      QuizOptionModel(
        id: "quiz_063_option_1",
        text: "Minuman kopi dengan arang",
      ),
      QuizOptionModel(
        id: "quiz_063_option_2",
        text: "Kue lapis berisi kacang hijau",
      ),
      QuizOptionModel(id: "quiz_063_option_3", text: "Sate ayam bumbu merah"),
    ],
    correctOptionId: "quiz_063_option_0",
    correctAnswerIndex: 0,
    correctAnswer: "Olahan nangka muda bercita rasa manis gurih",
    explanation: "Gudeg dikenal sebagai salah satu kuliner khas Yogyakarta.",
    category: "Kuliner",
    difficulty: "normal",
    destinationId: "gudeg-yu-djum-wijilan",
    destinationSlug: "gudeg-yu-djum-wijilan",
    destinationName: "Gudeg Yu Djum Wijilan",
  ),
  QuizQuestionModel(
    id: "quiz_064",
    question: "Dalam konteks Jogja, apa makna atau ciri utama Kopi joss?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_064_option_0",
        text: "Teh rempah dengan santan",
      ),
      QuizOptionModel(
        id: "quiz_064_option_1",
        text: "Kopi panas yang diberi arang membara",
      ),
      QuizOptionModel(
        id: "quiz_064_option_2",
        text: "Es buah dari pantai selatan",
      ),
      QuizOptionModel(
        id: "quiz_064_option_3",
        text: "Minuman cokelat dari kakao",
      ),
    ],
    correctOptionId: "quiz_064_option_1",
    correctAnswerIndex: 1,
    correctAnswer: "Kopi panas yang diberi arang membara",
    explanation: "Kopi joss populer di angkringan sekitar Tugu dan Malioboro.",
    category: "Kuliner",
    difficulty: "normal",
    destinationId: "malioboro",
    destinationSlug: "malioboro",
    destinationName: "Malioboro",
  ),
  QuizQuestionModel(
    id: "quiz_065",
    question: "Dalam konteks Jogja, apa makna atau ciri utama Bakpia?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_065_option_0", text: "Minuman rempah keraton"),
      QuizOptionModel(
        id: "quiz_065_option_1",
        text: "Nasi kecil lauk sederhana",
      ),
      QuizOptionModel(
        id: "quiz_065_option_2",
        text: "Kue oleh-oleh berisi kacang atau varian lain",
      ),
      QuizOptionModel(id: "quiz_065_option_3", text: "Olahan daging kambing"),
    ],
    correctOptionId: "quiz_065_option_2",
    correctAnswerIndex: 2,
    correctAnswer: "Kue oleh-oleh berisi kacang atau varian lain",
    explanation: "Bakpia banyak dikenal sebagai oleh-oleh khas Jogja.",
    category: "Kuliner",
    difficulty: "normal",
    destinationId: "bakpia-pathok-25",
    destinationSlug: "bakpia-pathok-25",
    destinationName: "Bakpia Pathok 25",
  ),
  QuizQuestionModel(
    id: "quiz_066",
    question: "Dalam konteks Jogja, apa makna atau ciri utama Nasi kucing?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_066_option_0", text: "Nasi bakar laut selatan"),
      QuizOptionModel(
        id: "quiz_066_option_1",
        text: "Nasi kuning untuk kenduri",
      ),
      QuizOptionModel(id: "quiz_066_option_2", text: "Nasi liwet khas keraton"),
      QuizOptionModel(
        id: "quiz_066_option_3",
        text: "Porsi nasi kecil khas angkringan",
      ),
    ],
    correctOptionId: "quiz_066_option_3",
    correctAnswerIndex: 3,
    correctAnswer: "Porsi nasi kecil khas angkringan",
    explanation: "Nasi kucing melekat dengan budaya angkringan.",
    category: "Kuliner",
    difficulty: "normal",
    destinationId: "angkringan-lik-man",
    destinationSlug: "angkringan-lik-man",
    destinationName: "Angkringan Lik Man",
  ),
  QuizQuestionModel(
    id: "quiz_067",
    question: "Dalam konteks Jogja, apa makna atau ciri utama Blangkon?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_067_option_0",
        text: "Penutup kepala tradisional pria Jawa",
      ),
      QuizOptionModel(id: "quiz_067_option_1", text: "Alat musik petik Jawa"),
      QuizOptionModel(id: "quiz_067_option_2", text: "Motif batik pesisir"),
      QuizOptionModel(id: "quiz_067_option_3", text: "Senjata pusaka keraton"),
    ],
    correctOptionId: "quiz_067_option_0",
    correctAnswerIndex: 0,
    correctAnswer: "Penutup kepala tradisional pria Jawa",
    explanation: "Blangkon adalah bagian dari busana tradisional Jawa.",
    category: "Budaya",
    difficulty: "normal",
    destinationId: null,
    destinationSlug: null,
    destinationName: null,
  ),
  QuizQuestionModel(
    id: "quiz_068",
    question: "Dalam konteks Jogja, apa makna atau ciri utama Batik parang?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_068_option_0",
        text: "Alat musik gamelan utama",
      ),
      QuizOptionModel(
        id: "quiz_068_option_1",
        text: "Motif batik dengan filosofi keteguhan",
      ),
      QuizOptionModel(id: "quiz_068_option_2", text: "Makanan ritual keraton"),
      QuizOptionModel(
        id: "quiz_068_option_3",
        text: "Arsitektur pintu gerbang",
      ),
    ],
    correctOptionId: "quiz_068_option_1",
    correctAnswerIndex: 1,
    correctAnswer: "Motif batik dengan filosofi keteguhan",
    explanation:
        "Batik parang dikenal memiliki makna simbolik dalam budaya Jawa.",
    category: "Budaya",
    difficulty: "normal",
    destinationId: null,
    destinationSlug: null,
    destinationName: null,
  ),
  QuizQuestionModel(
    id: "quiz_069",
    question: "Dalam konteks Jogja, apa makna atau ciri utama Wayang kulit?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_069_option_0", text: "Alat musik bambu Sunda"),
      QuizOptionModel(id: "quiz_069_option_1", text: "Tari perang dari Bali"),
      QuizOptionModel(
        id: "quiz_069_option_2",
        text: "Seni pertunjukan bayangan dengan dalang",
      ),
      QuizOptionModel(id: "quiz_069_option_3", text: "Permainan anak pantai"),
    ],
    correctOptionId: "quiz_069_option_2",
    correctAnswerIndex: 2,
    correctAnswer: "Seni pertunjukan bayangan dengan dalang",
    explanation:
        "Wayang kulit adalah seni pertunjukan yang kuat dalam budaya Jawa.",
    category: "Seni",
    difficulty: "normal",
    destinationId: null,
    destinationSlug: null,
    destinationName: null,
  ),
  QuizQuestionModel(
    id: "quiz_070",
    question: "Dalam konteks Jogja, apa makna atau ciri utama Gamelan?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_070_option_0", text: "Perahu nelayan selatan"),
      QuizOptionModel(
        id: "quiz_070_option_1",
        text: "Senjata tradisional Madura",
      ),
      QuizOptionModel(id: "quiz_070_option_2", text: "Kain tenun khas timur"),
      QuizOptionModel(
        id: "quiz_070_option_3",
        text: "Ansambel musik tradisional Jawa",
      ),
    ],
    correctOptionId: "quiz_070_option_3",
    correctAnswerIndex: 3,
    correctAnswer: "Ansambel musik tradisional Jawa",
    explanation: "Gamelan menjadi pengiring penting dalam seni Jawa.",
    category: "Seni",
    difficulty: "normal",
    destinationId: null,
    destinationSlug: null,
    destinationName: null,
  ),
  QuizQuestionModel(
    id: "quiz_071",
    question: "Dalam konteks Jogja, apa makna atau ciri utama Labuhan?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_071_option_0",
        text: "Tradisi persembahan simbolik dalam budaya keraton",
      ),
      QuizOptionModel(id: "quiz_071_option_1", text: "Festival kuliner modern"),
      QuizOptionModel(id: "quiz_071_option_2", text: "Lomba lari malam kota"),
      QuizOptionModel(
        id: "quiz_071_option_3",
        text: "Pameran otomotif tahunan",
      ),
    ],
    correctOptionId: "quiz_071_option_0",
    correctAnswerIndex: 0,
    correctAnswer: "Tradisi persembahan simbolik dalam budaya keraton",
    explanation: "Labuhan berkaitan dengan tradisi dan spiritualitas keraton.",
    category: "Budaya",
    difficulty: "normal",
    destinationId: "keraton-yogyakarta",
    destinationSlug: "keraton-yogyakarta",
    destinationName: "Keraton Yogyakarta",
  ),
  QuizQuestionModel(
    id: "quiz_072",
    question: "Dalam konteks Jogja, apa makna atau ciri utama Sekaten?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_072_option_0",
        text: "Pameran fotografi pantai",
      ),
      QuizOptionModel(
        id: "quiz_072_option_1",
        text: "Tradisi peringatan Maulid di lingkungan Keraton",
      ),
      QuizOptionModel(id: "quiz_072_option_2", text: "Festival kopi modern"),
      QuizOptionModel(id: "quiz_072_option_3", text: "Lomba sepeda gunung"),
    ],
    correctOptionId: "quiz_072_option_1",
    correctAnswerIndex: 1,
    correctAnswer: "Tradisi peringatan Maulid di lingkungan Keraton",
    explanation:
        "Sekaten terkait tradisi keagamaan dan budaya Keraton Yogyakarta.",
    category: "Budaya",
    difficulty: "normal",
    destinationId: "keraton-yogyakarta",
    destinationSlug: "keraton-yogyakarta",
    destinationName: "Keraton Yogyakarta",
  ),
  QuizQuestionModel(
    id: "quiz_073",
    question: "Dalam konteks Jogja, apa makna atau ciri utama Grebeg?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_073_option_0", text: "Pameran kerajinan logam"),
      QuizOptionModel(id: "quiz_073_option_1", text: "Permainan pasir pantai"),
      QuizOptionModel(
        id: "quiz_073_option_2",
        text: "Upacara dengan gunungan dari Keraton",
      ),
      QuizOptionModel(id: "quiz_073_option_3", text: "Ritual membuka museum"),
    ],
    correctOptionId: "quiz_073_option_2",
    correctAnswerIndex: 2,
    correctAnswer: "Upacara dengan gunungan dari Keraton",
    explanation: "Grebeg dikenal melalui gunungan dan tradisi keraton.",
    category: "Budaya",
    difficulty: "normal",
    destinationId: "keraton-yogyakarta",
    destinationSlug: "keraton-yogyakarta",
    destinationName: "Keraton Yogyakarta",
  ),
  QuizQuestionModel(
    id: "quiz_074",
    question: "Dalam konteks Jogja, apa makna atau ciri utama Kraton?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_074_option_0",
        text: "Pelabuhan wisata selatan",
      ),
      QuizOptionModel(id: "quiz_074_option_1", text: "Terminal utama bus kota"),
      QuizOptionModel(id: "quiz_074_option_2", text: "Pusat industri modern"),
      QuizOptionModel(
        id: "quiz_074_option_3",
        text: "Pusat tradisi dan simbol pemerintahan budaya",
      ),
    ],
    correctOptionId: "quiz_074_option_3",
    correctAnswerIndex: 3,
    correctAnswer: "Pusat tradisi dan simbol pemerintahan budaya",
    explanation: "Kraton merupakan pusat budaya Kesultanan Yogyakarta.",
    category: "Budaya",
    difficulty: "normal",
    destinationId: null,
    destinationSlug: null,
    destinationName: null,
  ),
  QuizQuestionModel(
    id: "quiz_075",
    question: "Dalam konteks Jogja, apa makna atau ciri utama Alun-Alun Kidul?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_075_option_0",
        text: "Ruang publik yang lekat dengan tradisi kota",
      ),
      QuizOptionModel(id: "quiz_075_option_1", text: "Candi di puncak bukit"),
      QuizOptionModel(id: "quiz_075_option_2", text: "Museum seni modern"),
      QuizOptionModel(id: "quiz_075_option_3", text: "Desa wisata gerabah"),
    ],
    correctOptionId: "quiz_075_option_0",
    correctAnswerIndex: 0,
    correctAnswer: "Ruang publik yang lekat dengan tradisi kota",
    explanation:
        "Alun-Alun Kidul merupakan ruang publik yang populer di malam hari.",
    category: "Ikonik",
    difficulty: "normal",
    destinationId: "alun-alun-kidul",
    destinationSlug: "alun-alun-kidul",
    destinationName: "Alun-Alun Kidul",
  ),
  QuizQuestionModel(
    id: "quiz_076",
    question: "Dalam konteks Jogja, apa makna atau ciri utama Masangin?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_076_option_0", text: "Tari pembuka keraton"),
      QuizOptionModel(
        id: "quiz_076_option_1",
        text: "Tradisi berjalan di antara dua beringin",
      ),
      QuizOptionModel(
        id: "quiz_076_option_2",
        text: "Ritual membuat batik kayu",
      ),
      QuizOptionModel(id: "quiz_076_option_3", text: "Cara memasak gudeg"),
    ],
    correctOptionId: "quiz_076_option_1",
    correctAnswerIndex: 1,
    correctAnswer: "Tradisi berjalan di antara dua beringin",
    explanation: "Masangin berkaitan dengan dua beringin di Alun-Alun Kidul.",
    category: "Budaya",
    difficulty: "normal",
    destinationId: "alun-alun-kidul",
    destinationSlug: "alun-alun-kidul",
    destinationName: "Alun-Alun Kidul",
  ),
  QuizQuestionModel(
    id: "quiz_077",
    question:
        "Dalam konteks Jogja, apa makna atau ciri utama Pasar Beringharjo?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_077_option_0", text: "Pantai populer Bantul"),
      QuizOptionModel(id: "quiz_077_option_1", text: "Museum lukisan modern"),
      QuizOptionModel(
        id: "quiz_077_option_2",
        text: "Pasar tradisional dekat Malioboro",
      ),
      QuizOptionModel(id: "quiz_077_option_3", text: "Desa wisata Merapi"),
    ],
    correctOptionId: "quiz_077_option_2",
    correctAnswerIndex: 2,
    correctAnswer: "Pasar tradisional dekat Malioboro",
    explanation:
        "Beringharjo dikenal sebagai pasar tradisional di kawasan Malioboro.",
    category: "Belanja",
    difficulty: "normal",
    destinationId: "pasar-beringharjo",
    destinationSlug: "pasar-beringharjo",
    destinationName: "Pasar Beringharjo",
  ),
  QuizQuestionModel(
    id: "quiz_078",
    question: "Dalam konteks Jogja, apa makna atau ciri utama Jalan Malioboro?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_078_option_0", text: "Desa kerajinan gerabah"),
      QuizOptionModel(id: "quiz_078_option_1", text: "Jalur pendakian Merapi"),
      QuizOptionModel(id: "quiz_078_option_2", text: "Pantai selatan Bantul"),
      QuizOptionModel(
        id: "quiz_078_option_3",
        text: "Koridor kota untuk belanja dan jalan kaki",
      ),
    ],
    correctOptionId: "quiz_078_option_3",
    correctAnswerIndex: 3,
    correctAnswer: "Koridor kota untuk belanja dan jalan kaki",
    explanation:
        "Malioboro adalah salah satu koridor wisata kota paling dikenal.",
    category: "Ikonik",
    difficulty: "normal",
    destinationId: "malioboro",
    destinationSlug: "malioboro",
    destinationName: "Malioboro",
  ),
  QuizQuestionModel(
    id: "quiz_079",
    question:
        "Dalam konteks Jogja, apa makna atau ciri utama Titik Nol Kilometer?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_079_option_0",
        text: "Ruang kota dekat Vredeburg dan Malioboro",
      ),
      QuizOptionModel(
        id: "quiz_079_option_1",
        text: "Pintu masuk Pantai Selatan",
      ),
      QuizOptionModel(id: "quiz_079_option_2", text: "Situs candi tersembunyi"),
      QuizOptionModel(
        id: "quiz_079_option_3",
        text: "Desa wisata lereng Merapi",
      ),
    ],
    correctOptionId: "quiz_079_option_0",
    correctAnswerIndex: 0,
    correctAnswer: "Ruang kota dekat Vredeburg dan Malioboro",
    explanation: "Titik Nol berada di kawasan pusat kota yang strategis.",
    category: "Ikonik",
    difficulty: "normal",
    destinationId: "titik-nol-kilometer-yogyakarta",
    destinationSlug: "titik-nol-kilometer-yogyakarta",
    destinationName: "Titik Nol Kilometer Yogyakarta",
  ),
  QuizQuestionModel(
    id: "quiz_080",
    question: "Dalam konteks Jogja, apa makna atau ciri utama Prawirotaman?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_080_option_0",
        text: "Sentra tambang batu bara",
      ),
      QuizOptionModel(
        id: "quiz_080_option_1",
        text: "Kawasan penginapan dan kafe wisatawan",
      ),
      QuizOptionModel(id: "quiz_080_option_2", text: "Kompleks keraton utama"),
      QuizOptionModel(id: "quiz_080_option_3", text: "Pantai pasir putih"),
    ],
    correctOptionId: "quiz_080_option_1",
    correctAnswerIndex: 1,
    correctAnswer: "Kawasan penginapan dan kafe wisatawan",
    explanation:
        "Prawirotaman dikenal sebagai kawasan wisatawan dengan kafe dan penginapan.",
    category: "Kawasan",
    difficulty: "normal",
    destinationId: "tempo-gelato-prawirotaman",
    destinationSlug: "tempo-gelato-prawirotaman",
    destinationName: "Tempo Gelato Prawirotaman",
  ),
  QuizQuestionModel(
    id: "quiz_081",
    question:
        "Destinasi mana yang paling sesuai jika wisatawan ingin belajar sejarah Keraton dalam waktu singkat?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_081_option_0", text: "Kopi Klotok"),
      QuizOptionModel(id: "quiz_081_option_1", text: "Tempo Gelato"),
      QuizOptionModel(id: "quiz_081_option_2", text: "Pantai Drini"),
      QuizOptionModel(id: "quiz_081_option_3", text: "Keraton Yogyakarta"),
    ],
    correctOptionId: "quiz_081_option_3",
    correctAnswerIndex: 3,
    correctAnswer: "Keraton Yogyakarta",
    explanation: "Keraton cocok untuk memahami budaya Kesultanan.",
    category: "Budaya",
    difficulty: "normal",
    destinationId: "keraton-yogyakarta",
    destinationSlug: "keraton-yogyakarta",
    destinationName: "Keraton Yogyakarta",
  ),
  QuizQuestionModel(
    id: "quiz_082",
    question:
        "Destinasi mana yang paling sesuai jika pengunjung ingin jalan santai dan belanja oleh-oleh malam?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_082_option_0", text: "Malioboro"),
      QuizOptionModel(id: "quiz_082_option_1", text: "Candi Ijo"),
      QuizOptionModel(id: "quiz_082_option_2", text: "Hutan Pinus"),
      QuizOptionModel(id: "quiz_082_option_3", text: "Museum Affandi"),
    ],
    correctOptionId: "quiz_082_option_0",
    correctAnswerIndex: 0,
    correctAnswer: "Malioboro",
    explanation: "Malioboro cocok untuk belanja dan menikmati suasana kota.",
    category: "Ikonik",
    difficulty: "normal",
    destinationId: "malioboro",
    destinationSlug: "malioboro",
    destinationName: "Malioboro",
  ),
  QuizQuestionModel(
    id: "quiz_083",
    question:
        "Destinasi mana yang paling sesuai jika keluarga ingin museum sejarah dekat pusat kota?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_083_option_0", text: "Kopi Klotok"),
      QuizOptionModel(id: "quiz_083_option_1", text: "Benteng Vredeburg"),
      QuizOptionModel(id: "quiz_083_option_2", text: "Pantai Indrayanti"),
      QuizOptionModel(id: "quiz_083_option_3", text: "HeHa Sky View"),
    ],
    correctOptionId: "quiz_083_option_1",
    correctAnswerIndex: 1,
    correctAnswer: "Benteng Vredeburg",
    explanation:
        "Vredeburg berada dekat pusat kota dan menyajikan sejarah perjuangan.",
    category: "Sejarah",
    difficulty: "normal",
    destinationId: "museum-benteng-vredeburg",
    destinationSlug: "museum-benteng-vredeburg",
    destinationName: "Museum Benteng Vredeburg",
  ),
  QuizQuestionModel(
    id: "quiz_084",
    question:
        "Destinasi mana yang paling sesuai jika wisatawan ingin pemandangan sunset di situs arkeologi?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_084_option_0", text: "Sonobudoyo"),
      QuizOptionModel(id: "quiz_084_option_1", text: "Pasar Beringharjo"),
      QuizOptionModel(id: "quiz_084_option_2", text: "Ratu Boko"),
      QuizOptionModel(id: "quiz_084_option_3", text: "Gudeg Wijilan"),
    ],
    correctOptionId: "quiz_084_option_2",
    correctAnswerIndex: 2,
    correctAnswer: "Ratu Boko",
    explanation: "Ratu Boko dikenal dengan panorama senja dan situs arkeologi.",
    category: "Sejarah",
    difficulty: "normal",
    destinationId: "ratu-boko",
    destinationSlug: "ratu-boko",
    destinationName: "Ratu Boko",
  ),
  QuizQuestionModel(
    id: "quiz_085",
    question:
        "Destinasi mana yang paling sesuai jika pengunjung ingin kuliner rumahan di suasana pedesaan?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_085_option_0", text: "Kasongan"),
      QuizOptionModel(id: "quiz_085_option_1", text: "Candi Sambisari"),
      QuizOptionModel(id: "quiz_085_option_2", text: "Titik Nol"),
      QuizOptionModel(id: "quiz_085_option_3", text: "Kopi Klotok"),
    ],
    correctOptionId: "quiz_085_option_3",
    correctAnswerIndex: 3,
    correctAnswer: "Kopi Klotok",
    explanation: "Kopi Klotok menawarkan suasana rumahan dan menu sederhana.",
    category: "Kuliner",
    difficulty: "normal",
    destinationId: "kopi-klotok",
    destinationSlug: "kopi-klotok",
    destinationName: "Kopi Klotok",
  ),
  QuizQuestionModel(
    id: "quiz_086",
    question:
        "Destinasi mana yang paling sesuai jika wisatawan mencari pertunjukan budaya malam?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_086_option_0", text: "Sendratari Ramayana"),
      QuizOptionModel(id: "quiz_086_option_1", text: "Museum Affandi"),
      QuizOptionModel(id: "quiz_086_option_2", text: "Pantai Glagah"),
      QuizOptionModel(id: "quiz_086_option_3", text: "Pasar Satwa"),
    ],
    correctOptionId: "quiz_086_option_0",
    correctAnswerIndex: 0,
    correctAnswer: "Sendratari Ramayana",
    explanation: "Sendratari Ramayana adalah pertunjukan budaya malam.",
    category: "Seni",
    difficulty: "normal",
    destinationId: "sendratari-ramayana-prambanan",
    destinationSlug: "sendratari-ramayana-prambanan",
    destinationName: "Sendratari Ramayana Prambanan",
  ),
  QuizQuestionModel(
    id: "quiz_087",
    question:
        "Destinasi mana yang paling sesuai jika pengunjung ingin belajar kerajinan gerabah?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_087_option_0", text: "Prambanan"),
      QuizOptionModel(id: "quiz_087_option_1", text: "Kasongan"),
      QuizOptionModel(id: "quiz_087_option_2", text: "Malioboro"),
      QuizOptionModel(id: "quiz_087_option_3", text: "Alun-Alun Kidul"),
    ],
    correctOptionId: "quiz_087_option_1",
    correctAnswerIndex: 1,
    correctAnswer: "Kasongan",
    explanation: "Kasongan dikenal sebagai sentra gerabah Bantul.",
    category: "Kerajinan",
    difficulty: "normal",
    destinationId: "desa-wisata-kasongan",
    destinationSlug: "desa-wisata-kasongan",
    destinationName: "Desa Wisata Kasongan",
  ),
  QuizQuestionModel(
    id: "quiz_088",
    question:
        "Destinasi mana yang paling sesuai jika wisatawan mencari foto kota dari ketinggian malam?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_088_option_0", text: "Kauman"),
      QuizOptionModel(id: "quiz_088_option_1", text: "Sonobudoyo"),
      QuizOptionModel(id: "quiz_088_option_2", text: "Bukit Bintang"),
      QuizOptionModel(id: "quiz_088_option_3", text: "Kotagede"),
    ],
    correctOptionId: "quiz_088_option_2",
    correctAnswerIndex: 2,
    correctAnswer: "Bukit Bintang",
    explanation: "Bukit Bintang populer untuk melihat lampu kota malam.",
    category: "Alam",
    difficulty: "normal",
    destinationId: "bukit-bintang",
    destinationSlug: "bukit-bintang",
    destinationName: "Bukit Bintang",
  ),
  QuizQuestionModel(
    id: "quiz_089",
    question:
        "Destinasi mana yang paling sesuai jika pengunjung ingin memahami karya pelukis Affandi?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_089_option_0", text: "Kalibiru"),
      QuizOptionModel(id: "quiz_089_option_1", text: "Taman Sari"),
      QuizOptionModel(id: "quiz_089_option_2", text: "Bakpia Pathok"),
      QuizOptionModel(id: "quiz_089_option_3", text: "Museum Affandi"),
    ],
    correctOptionId: "quiz_089_option_3",
    correctAnswerIndex: 3,
    correctAnswer: "Museum Affandi",
    explanation: "Museum Affandi menyimpan karya dan kisah pelukis Affandi.",
    category: "Seni",
    difficulty: "normal",
    destinationId: "museum-affandi",
    destinationSlug: "museum-affandi",
    destinationName: "Museum Affandi",
  ),
  QuizQuestionModel(
    id: "quiz_090",
    question:
        "Destinasi mana yang paling sesuai jika wisatawan ingin menjelajah desa wisata lereng Merapi?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_090_option_0", text: "Pentingsari"),
      QuizOptionModel(id: "quiz_090_option_1", text: "Malioboro"),
      QuizOptionModel(id: "quiz_090_option_2", text: "Wijilan"),
      QuizOptionModel(id: "quiz_090_option_3", text: "Vredeburg"),
    ],
    correctOptionId: "quiz_090_option_0",
    correctAnswerIndex: 0,
    correctAnswer: "Pentingsari",
    explanation: "Pentingsari menawarkan pengalaman desa wisata lereng Merapi.",
    category: "Desa Wisata",
    difficulty: "normal",
    destinationId: "lava-tour-merapi",
    destinationSlug: "lava-tour-merapi",
    destinationName: "Lava Tour Merapi",
  ),
  QuizQuestionModel(
    id: "quiz_091",
    question:
        "Manakah pilihan yang paling tepat: Waktu yang nyaman untuk mengunjungi Tugu Yogyakarta?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_091_option_0",
        text: "Malam hari atau pagi sangat awal",
      ),
      QuizOptionModel(
        id: "quiz_091_option_1",
        text: "Siang terik tanpa trotoar",
      ),
      QuizOptionModel(id: "quiz_091_option_2", text: "Saat museum tutup total"),
      QuizOptionModel(
        id: "quiz_091_option_3",
        text: "Hanya tengah malam Jumat",
      ),
    ],
    correctOptionId: "quiz_091_option_0",
    correctAnswerIndex: 0,
    correctAnswer: "Malam hari atau pagi sangat awal",
    explanation:
        "Tugu lebih nyaman dinikmati saat tidak terlalu ramai dan cuaca teduh.",
    category: "Ikonik",
    difficulty: "normal",
    destinationId: "tugu-yogyakarta",
    destinationSlug: "tugu-yogyakarta",
    destinationName: "Tugu Yogyakarta",
  ),
  QuizQuestionModel(
    id: "quiz_092",
    question:
        "Manakah pilihan yang paling tepat: Waktu yang sering disarankan untuk Ratu Boko?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_092_option_0",
        text: "Pagi buta saat loket tutup",
      ),
      QuizOptionModel(
        id: "quiz_092_option_1",
        text: "Sore hari menjelang sunset",
      ),
      QuizOptionModel(
        id: "quiz_092_option_2",
        text: "Siang bolong tanpa persiapan",
      ),
      QuizOptionModel(
        id: "quiz_092_option_3",
        text: "Malam larut tanpa penerangan",
      ),
    ],
    correctOptionId: "quiz_092_option_1",
    correctAnswerIndex: 1,
    correctAnswer: "Sore hari menjelang sunset",
    explanation: "Ratu Boko terkenal dengan panorama senja.",
    category: "Sejarah",
    difficulty: "normal",
    destinationId: "ratu-boko",
    destinationSlug: "ratu-boko",
    destinationName: "Ratu Boko",
  ),
  QuizQuestionModel(
    id: "quiz_093",
    question:
        "Manakah pilihan yang paling tepat: Sikap yang tepat saat masuk area masjid bersejarah?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_093_option_0",
        text: "Memotret tanpa izin jamaah",
      ),
      QuizOptionModel(id: "quiz_093_option_1", text: "Berlari di ruang utama"),
      QuizOptionModel(
        id: "quiz_093_option_2",
        text: "Berpakaian sopan dan menjaga tenang",
      ),
      QuizOptionModel(id: "quiz_093_option_3", text: "Makan di area ibadah"),
    ],
    correctOptionId: "quiz_093_option_2",
    correctAnswerIndex: 2,
    correctAnswer: "Berpakaian sopan dan menjaga tenang",
    explanation: "Tempat ibadah perlu dikunjungi dengan sopan dan tenang.",
    category: "Religi",
    difficulty: "normal",
    destinationId: "masjid-gedhe-kauman",
    destinationSlug: "masjid-gedhe-kauman",
    destinationName: "Masjid Gedhe Kauman",
  ),
  QuizQuestionModel(
    id: "quiz_094",
    question:
        "Manakah pilihan yang paling tepat: Hal yang perlu diperhatikan saat berkunjung ke kampung wisata?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_094_option_0", text: "Membuang sampah di gang"),
      QuizOptionModel(
        id: "quiz_094_option_1",
        text: "Masuk rumah warga sembarangan",
      ),
      QuizOptionModel(id: "quiz_094_option_2", text: "Membunyikan musik keras"),
      QuizOptionModel(
        id: "quiz_094_option_3",
        text: "Menghormati warga dan meminta izin foto",
      ),
    ],
    correctOptionId: "quiz_094_option_3",
    correctAnswerIndex: 3,
    correctAnswer: "Menghormati warga dan meminta izin foto",
    explanation: "Kampung wisata tetap ruang hidup warga.",
    category: "Budaya",
    difficulty: "normal",
    destinationId: null,
    destinationSlug: null,
    destinationName: null,
  ),
  QuizQuestionModel(
    id: "quiz_095",
    question:
        "Manakah pilihan yang paling tepat: Cara aman menikmati foto di Tugu Jogja?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_095_option_0",
        text: "Berfoto dari trotoar dan area aman",
      ),
      QuizOptionModel(
        id: "quiz_095_option_1",
        text: "Berdiri lama di tengah jalan",
      ),
      QuizOptionModel(
        id: "quiz_095_option_2",
        text: "Menghambat kendaraan sekitar",
      ),
      QuizOptionModel(id: "quiz_095_option_3", text: "Memanjat bagian monumen"),
    ],
    correctOptionId: "quiz_095_option_0",
    correctAnswerIndex: 0,
    correctAnswer: "Berfoto dari trotoar dan area aman",
    explanation:
        "Tugu berada di area lalu lintas aktif sehingga keselamatan perlu dijaga.",
    category: "Ikonik",
    difficulty: "normal",
    destinationId: null,
    destinationSlug: null,
    destinationName: null,
  ),
  QuizQuestionModel(
    id: "quiz_096",
    question:
        "Manakah pilihan yang paling tepat: Hal yang disarankan saat membeli oleh-oleh bakpia?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_096_option_0",
        text: "Membeli tanpa melihat kemasan",
      ),
      QuizOptionModel(
        id: "quiz_096_option_1",
        text: "Cek tanggal produksi dan varian rasa",
      ),
      QuizOptionModel(
        id: "quiz_096_option_2",
        text: "Menaruh di tempat sangat panas",
      ),
      QuizOptionModel(
        id: "quiz_096_option_3",
        text: "Membuka semua kotak dahulu",
      ),
    ],
    correctOptionId: "quiz_096_option_1",
    correctAnswerIndex: 1,
    correctAnswer: "Cek tanggal produksi dan varian rasa",
    explanation: "Bakpia sebaiknya dibeli dengan memperhatikan kesegaran.",
    category: "Kuliner",
    difficulty: "normal",
    destinationId: "bakpia-pathok-25",
    destinationSlug: "bakpia-pathok-25",
    destinationName: "Bakpia Pathok 25",
  ),
  QuizQuestionModel(
    id: "quiz_097",
    question:
        "Manakah pilihan yang paling tepat: Saran saat menikmati pantai selatan Jogja?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_097_option_0",
        text: "Mengabaikan peringatan petugas",
      ),
      QuizOptionModel(
        id: "quiz_097_option_1",
        text: "Berenang jauh dari pengawasan",
      ),
      QuizOptionModel(
        id: "quiz_097_option_2",
        text: "Mematuhi rambu dan waspada ombak",
      ),
      QuizOptionModel(id: "quiz_097_option_3", text: "Bermain dekat arus kuat"),
    ],
    correctOptionId: "quiz_097_option_2",
    correctAnswerIndex: 2,
    correctAnswer: "Mematuhi rambu dan waspada ombak",
    explanation: "Pantai selatan memiliki ombak yang perlu diwaspadai.",
    category: "Alam",
    difficulty: "normal",
    destinationId: null,
    destinationSlug: null,
    destinationName: null,
  ),
  QuizQuestionModel(
    id: "quiz_098",
    question:
        "Manakah pilihan yang paling tepat: Pilihan transportasi nyaman untuk Malioboro?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_098_option_0",
        text: "Motor di area pedestrian",
      ),
      QuizOptionModel(
        id: "quiz_098_option_1",
        text: "Mobil berhenti di semua titik",
      ),
      QuizOptionModel(
        id: "quiz_098_option_2",
        text: "Truk barang masuk trotoar",
      ),
      QuizOptionModel(
        id: "quiz_098_option_3",
        text: "Jalan kaki atau transportasi umum sekitar",
      ),
    ],
    correctOptionId: "quiz_098_option_3",
    correctAnswerIndex: 3,
    correctAnswer: "Jalan kaki atau transportasi umum sekitar",
    explanation: "Malioboro nyaman dinikmati dengan berjalan kaki.",
    category: "Ikonik",
    difficulty: "normal",
    destinationId: "malioboro",
    destinationSlug: "malioboro",
    destinationName: "Malioboro",
  ),
  QuizQuestionModel(
    id: "quiz_099",
    question:
        "Manakah pilihan yang paling tepat: Sikap saat mengikuti tur museum?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_099_option_0",
        text: "Mengikuti arahan pemandu dan aturan foto",
      ),
      QuizOptionModel(
        id: "quiz_099_option_1",
        text: "Menyentuh koleksi sembarangan",
      ),
      QuizOptionModel(
        id: "quiz_099_option_2",
        text: "Memotong jalur tur sesuka hati",
      ),
      QuizOptionModel(
        id: "quiz_099_option_3",
        text: "Berteriak di ruang pamer",
      ),
    ],
    correctOptionId: "quiz_099_option_0",
    correctAnswerIndex: 0,
    correctAnswer: "Mengikuti arahan pemandu dan aturan foto",
    explanation: "Museum memiliki aturan untuk menjaga koleksi dan kenyamanan.",
    category: "Budaya",
    difficulty: "normal",
    destinationId: null,
    destinationSlug: null,
    destinationName: null,
  ),
  QuizQuestionModel(
    id: "quiz_100",
    question:
        "Manakah pilihan yang paling tepat: Saran saat ke Tebing Breksi siang hari?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_100_option_0",
        text: "Memakai jaket tebal saja",
      ),
      QuizOptionModel(
        id: "quiz_100_option_1",
        text: "Membawa topi dan air minum",
      ),
      QuizOptionModel(
        id: "quiz_100_option_2",
        text: "Menghindari alas kaki nyaman",
      ),
      QuizOptionModel(
        id: "quiz_100_option_3",
        text: "Datang tanpa pelindung panas",
      ),
    ],
    correctOptionId: "quiz_100_option_1",
    correctAnswerIndex: 1,
    correctAnswer: "Membawa topi dan air minum",
    explanation:
        "Area terbuka seperti Tebing Breksi dapat terasa panas saat siang.",
    category: "Alam",
    difficulty: "normal",
    destinationId: "tebing-breksi",
    destinationSlug: "tebing-breksi",
    destinationName: "Tebing Breksi",
  ),
  QuizQuestionModel(
    id: "quiz_101",
    question:
        "Kesamaan yang paling tepat antara Candi Prambanan dan Sendratari Ramayana adalah apa?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_101_option_0",
        text: "Pasar tradisional dan sentra perak",
      ),
      QuizOptionModel(
        id: "quiz_101_option_1",
        text: "Candi Hindu dan pertunjukan kisah Ramayana",
      ),
      QuizOptionModel(
        id: "quiz_101_option_2",
        text: "Desa wisata dan kerajinan gerabah",
      ),
      QuizOptionModel(id: "quiz_101_option_3", text: "Pantai dan hutan pinus"),
    ],
    correctOptionId: "quiz_101_option_1",
    correctAnswerIndex: 1,
    correctAnswer: "Candi Hindu dan pertunjukan kisah Ramayana",
    explanation:
        "Prambanan dan Sendratari Ramayana saling terkait lewat kisah dan lokasi budaya.",
    category: "Sejarah",
    difficulty: "normal",
    destinationId: "candi-prambanan",
    destinationSlug: "candi-prambanan",
    destinationName: "Candi Prambanan",
  ),
  QuizQuestionModel(
    id: "quiz_102",
    question:
        "Kesamaan yang paling tepat antara Malioboro dan Pasar Beringharjo adalah apa?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_102_option_0",
        text: "Museum seni dan galeri lukisan",
      ),
      QuizOptionModel(
        id: "quiz_102_option_1",
        text: "Sunset pantai dan olahraga air",
      ),
      QuizOptionModel(
        id: "quiz_102_option_2",
        text: "Belanja, jalan kaki, dan oleh-oleh",
      ),
      QuizOptionModel(
        id: "quiz_102_option_3",
        text: "Candi bukit dan relief Hindu",
      ),
    ],
    correctOptionId: "quiz_102_option_2",
    correctAnswerIndex: 2,
    correctAnswer: "Belanja, jalan kaki, dan oleh-oleh",
    explanation: "Keduanya cocok untuk suasana kota, belanja, dan oleh-oleh.",
    category: "Belanja",
    difficulty: "normal",
    destinationId: "pasar-beringharjo",
    destinationSlug: "pasar-beringharjo",
    destinationName: "Pasar Beringharjo",
  ),
  QuizQuestionModel(
    id: "quiz_103",
    question:
        "Kesamaan yang paling tepat antara Kotagede dan Kasongan adalah apa?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_103_option_0",
        text: "Kawasan stasiun dan bandara",
      ),
      QuizOptionModel(
        id: "quiz_103_option_1",
        text: "Pantai pasir dan sunset laut",
      ),
      QuizOptionModel(
        id: "quiz_103_option_2",
        text: "Museum modern dan gelato",
      ),
      QuizOptionModel(
        id: "quiz_103_option_3",
        text: "Kawasan heritage dan kerajinan lokal",
      ),
    ],
    correctOptionId: "quiz_103_option_3",
    correctAnswerIndex: 3,
    correctAnswer: "Kawasan heritage dan kerajinan lokal",
    explanation: "Keduanya punya kekuatan kerajinan dan identitas lokal.",
    category: "Kerajinan",
    difficulty: "normal",
    destinationId: "kotagede",
    destinationSlug: "kotagede",
    destinationName: "Kotagede",
  ),
  QuizQuestionModel(
    id: "quiz_104",
    question:
        "Kesamaan yang paling tepat antara Parangtritis dan Gumuk Pasir adalah apa?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_104_option_0",
        text: "Lanskap pesisir dan bentang pasir",
      ),
      QuizOptionModel(id: "quiz_104_option_1", text: "Museum budaya dan keris"),
      QuizOptionModel(id: "quiz_104_option_2", text: "Pasar batik dan kuliner"),
      QuizOptionModel(id: "quiz_104_option_3", text: "Candi Hindu dan Buddha"),
    ],
    correctOptionId: "quiz_104_option_0",
    correctAnswerIndex: 0,
    correctAnswer: "Lanskap pesisir dan bentang pasir",
    explanation: "Keduanya berada dalam kawasan pesisir Bantul yang populer.",
    category: "Alam",
    difficulty: "normal",
    destinationId: "gumuk-pasir-parangkusumo",
    destinationSlug: "gumuk-pasir-parangkusumo",
    destinationName: "Gumuk Pasir Parangkusumo",
  ),
  QuizQuestionModel(
    id: "quiz_105",
    question:
        "Kesamaan yang paling tepat antara Vredeburg dan Titik Nol adalah apa?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_105_option_0",
        text: "Lereng Merapi dan lava tour",
      ),
      QuizOptionModel(
        id: "quiz_105_option_1",
        text: "Pusat kota dan bangunan heritage",
      ),
      QuizOptionModel(id: "quiz_105_option_2", text: "Kuliner desa dan sawah"),
      QuizOptionModel(
        id: "quiz_105_option_3",
        text: "Pantai selatan dan pasir",
      ),
    ],
    correctOptionId: "quiz_105_option_1",
    correctAnswerIndex: 1,
    correctAnswer: "Pusat kota dan bangunan heritage",
    explanation: "Vredeburg dan Titik Nol berada berdekatan di pusat kota.",
    category: "Sejarah",
    difficulty: "normal",
    destinationId: "titik-nol-kilometer-yogyakarta",
    destinationSlug: "titik-nol-kilometer-yogyakarta",
    destinationName: "Titik Nol Kilometer Yogyakarta",
  ),
  QuizQuestionModel(
    id: "quiz_106",
    question:
        "Kesamaan yang paling tepat antara Kopi Klotok dan Soto Bathok adalah apa?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_106_option_0",
        text: "Candi sejarah dan relief",
      ),
      QuizOptionModel(
        id: "quiz_106_option_1",
        text: "Museum lukisan dan galeri",
      ),
      QuizOptionModel(
        id: "quiz_106_option_2",
        text: "Kuliner lokal dengan suasana khas",
      ),
      QuizOptionModel(id: "quiz_106_option_3", text: "Panggung tari dan musik"),
    ],
    correctOptionId: "quiz_106_option_2",
    correctAnswerIndex: 2,
    correctAnswer: "Kuliner lokal dengan suasana khas",
    explanation: "Keduanya menawarkan pengalaman kuliner khas Jogja.",
    category: "Kuliner",
    difficulty: "normal",
    destinationId: "kopi-klotok",
    destinationSlug: "kopi-klotok",
    destinationName: "Kopi Klotok",
  ),
  QuizQuestionModel(
    id: "quiz_107",
    question:
        "Kesamaan yang paling tepat antara Museum Affandi dan Sonobudoyo adalah apa?",
    options: <QuizOptionModel>[
      QuizOptionModel(id: "quiz_107_option_0", text: "Terminal dan stasiun"),
      QuizOptionModel(id: "quiz_107_option_1", text: "Pasar satwa dan tanaman"),
      QuizOptionModel(id: "quiz_107_option_2", text: "Pantai dan bukit karst"),
      QuizOptionModel(
        id: "quiz_107_option_3",
        text: "Ruang belajar seni dan budaya",
      ),
    ],
    correctOptionId: "quiz_107_option_3",
    correctAnswerIndex: 3,
    correctAnswer: "Ruang belajar seni dan budaya",
    explanation: "Keduanya cocok untuk belajar seni, budaya, dan sejarah.",
    category: "Seni",
    difficulty: "normal",
    destinationId: "museum-affandi",
    destinationSlug: "museum-affandi",
    destinationName: "Museum Affandi",
  ),
  QuizQuestionModel(
    id: "quiz_108",
    question:
        "Kesamaan yang paling tepat antara Pentingsari dan Tembi adalah apa?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_108_option_0",
        text: "Desa wisata dan pengalaman lokal",
      ),
      QuizOptionModel(
        id: "quiz_108_option_1",
        text: "Jalan belanja dan mall modern",
      ),
      QuizOptionModel(
        id: "quiz_108_option_2",
        text: "Candi utama dan istana air",
      ),
      QuizOptionModel(
        id: "quiz_108_option_3",
        text: "Pantai pasir dan tebing laut",
      ),
    ],
    correctOptionId: "quiz_108_option_0",
    correctAnswerIndex: 0,
    correctAnswer: "Desa wisata dan pengalaman lokal",
    explanation:
        "Keduanya menawarkan pengalaman desa wisata berbasis kegiatan lokal.",
    category: "Desa Wisata",
    difficulty: "normal",
    destinationId: "desa-wisata-pentingsari",
    destinationSlug: "desa-wisata-pentingsari",
    destinationName: "Desa Wisata Pentingsari",
  ),
  QuizQuestionModel(
    id: "quiz_109",
    question:
        "Kesamaan yang paling tepat antara Candi Sambisari dan Candi Ijo adalah apa?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_109_option_0",
        text: "Kuliner angkringan malam",
      ),
      QuizOptionModel(
        id: "quiz_109_option_1",
        text: "Situs candi di kawasan Sleman",
      ),
      QuizOptionModel(id: "quiz_109_option_2", text: "Sentra bakpia dan gudeg"),
      QuizOptionModel(id: "quiz_109_option_3", text: "Pantai selatan Bantul"),
    ],
    correctOptionId: "quiz_109_option_1",
    correctAnswerIndex: 1,
    correctAnswer: "Situs candi di kawasan Sleman",
    explanation:
        "Keduanya merupakan situs candi di wilayah Sleman-Prambanan sekitarnya.",
    category: "Sejarah",
    difficulty: "normal",
    destinationId: "sendratari-ramayana-prambanan",
    destinationSlug: "sendratari-ramayana-prambanan",
    destinationName: "Sendratari Ramayana Prambanan",
  ),
  QuizQuestionModel(
    id: "quiz_110",
    question:
        "Kesamaan yang paling tepat antara Prawirotaman dan Sosrowijayan adalah apa?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_110_option_0",
        text: "Pantai pasir putih terpencil",
      ),
      QuizOptionModel(
        id: "quiz_110_option_1",
        text: "Desa kerajinan batik kayu",
      ),
      QuizOptionModel(
        id: "quiz_110_option_2",
        text: "Kawasan wisatawan dengan penginapan",
      ),
      QuizOptionModel(
        id: "quiz_110_option_3",
        text: "Museum perjuangan kolonial",
      ),
    ],
    correctOptionId: "quiz_110_option_2",
    correctAnswerIndex: 2,
    correctAnswer: "Kawasan wisatawan dengan penginapan",
    explanation:
        "Keduanya dikenal sebagai kawasan wisatawan dengan penginapan dan kuliner.",
    category: "Kawasan",
    difficulty: "normal",
    destinationId: "tempo-gelato-prawirotaman",
    destinationSlug: "tempo-gelato-prawirotaman",
    destinationName: "Tempo Gelato Prawirotaman",
  ),
  QuizQuestionModel(
    id: "quiz_111",
    question: "Pernyataan mana yang paling tepat tentang Keraton Yogyakarta?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_111_option_0",
        text: "Keraton Yogyakarta utama sebagai terminal barang",
      ),
      QuizOptionModel(
        id: "quiz_111_option_1",
        text: "Keraton Yogyakarta paling tepat disebut kawasan industri",
      ),
      QuizOptionModel(
        id: "quiz_111_option_2",
        text: "Keraton Yogyakarta lebih cocok untuk tema Budaya",
      ),
      QuizOptionModel(
        id: "quiz_111_option_3",
        text: "Keraton Yogyakarta dikenal sebagai pelabuhan besar",
      ),
    ],
    correctOptionId: "quiz_111_option_2",
    correctAnswerIndex: 2,
    correctAnswer: "Keraton Yogyakarta lebih cocok untuk tema Budaya",
    explanation:
        "Keraton Yogyakarta menjadi pusat budaya dan tradisi Kesultanan.",
    category: "Budaya",
    difficulty: "normal",
    destinationId: "keraton-yogyakarta",
    destinationSlug: "keraton-yogyakarta",
    destinationName: "Keraton Yogyakarta",
  ),
  QuizQuestionModel(
    id: "quiz_112",
    question: "Pernyataan mana yang paling tepat tentang Taman Sari?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_112_option_0",
        text: "Taman Sari dikenal sebagai pelabuhan besar",
      ),
      QuizOptionModel(
        id: "quiz_112_option_1",
        text: "Taman Sari paling tepat disebut kawasan industri",
      ),
      QuizOptionModel(
        id: "quiz_112_option_2",
        text: "Taman Sari utama sebagai terminal barang",
      ),
      QuizOptionModel(
        id: "quiz_112_option_3",
        text: "Taman Sari lebih cocok untuk tema Sejarah",
      ),
    ],
    correctOptionId: "quiz_112_option_3",
    correctAnswerIndex: 3,
    correctAnswer: "Taman Sari lebih cocok untuk tema Sejarah",
    explanation:
        "Taman Sari berkaitan dengan kompleks istirahat dan pertahanan Keraton.",
    category: "Sejarah",
    difficulty: "normal",
    destinationId: "taman-sari",
    destinationSlug: "taman-sari",
    destinationName: "Taman Sari",
  ),
  QuizQuestionModel(
    id: "quiz_113",
    question: "Pernyataan mana yang paling tepat tentang Malioboro?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_113_option_0",
        text: "Malioboro lebih cocok untuk tema Ikonik",
      ),
      QuizOptionModel(
        id: "quiz_113_option_1",
        text: "Malioboro paling tepat disebut kawasan industri",
      ),
      QuizOptionModel(
        id: "quiz_113_option_2",
        text: "Malioboro utama sebagai terminal barang",
      ),
      QuizOptionModel(
        id: "quiz_113_option_3",
        text: "Malioboro dikenal sebagai pelabuhan besar",
      ),
    ],
    correctOptionId: "quiz_113_option_0",
    correctAnswerIndex: 0,
    correctAnswer: "Malioboro lebih cocok untuk tema Ikonik",
    explanation: "Malioboro dikenal sebagai koridor wisata kota yang ikonik.",
    category: "Ikonik",
    difficulty: "normal",
    destinationId: "malioboro",
    destinationSlug: "malioboro",
    destinationName: "Malioboro",
  ),
  QuizQuestionModel(
    id: "quiz_114",
    question: "Pernyataan mana yang paling tepat tentang Tugu Yogyakarta?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_114_option_0",
        text: "Tugu Yogyakarta paling tepat disebut kawasan industri",
      ),
      QuizOptionModel(
        id: "quiz_114_option_1",
        text: "Tugu Yogyakarta lebih cocok untuk tema Ikonik",
      ),
      QuizOptionModel(
        id: "quiz_114_option_2",
        text: "Tugu Yogyakarta utama sebagai terminal barang",
      ),
      QuizOptionModel(
        id: "quiz_114_option_3",
        text: "Tugu Yogyakarta dikenal sebagai pelabuhan besar",
      ),
    ],
    correctOptionId: "quiz_114_option_1",
    correctAnswerIndex: 1,
    correctAnswer: "Tugu Yogyakarta lebih cocok untuk tema Ikonik",
    explanation: "Tugu Yogyakarta berkaitan dengan filosofi tata ruang Jogja.",
    category: "Ikonik",
    difficulty: "normal",
    destinationId: "tugu-yogyakarta",
    destinationSlug: "tugu-yogyakarta",
    destinationName: "Tugu Yogyakarta",
  ),
  QuizQuestionModel(
    id: "quiz_115",
    question: "Pernyataan mana yang paling tepat tentang Kotagede?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_115_option_0",
        text: "Kotagede utama sebagai terminal barang",
      ),
      QuizOptionModel(
        id: "quiz_115_option_1",
        text: "Kotagede paling tepat disebut kawasan industri",
      ),
      QuizOptionModel(
        id: "quiz_115_option_2",
        text: "Kotagede lebih cocok untuk tema Sejarah",
      ),
      QuizOptionModel(
        id: "quiz_115_option_3",
        text: "Kotagede dikenal sebagai pelabuhan besar",
      ),
    ],
    correctOptionId: "quiz_115_option_2",
    correctAnswerIndex: 2,
    correctAnswer: "Kotagede lebih cocok untuk tema Sejarah",
    explanation: "Kotagede dikenal sebagai kawasan Mataram Islam dan perak.",
    category: "Sejarah",
    difficulty: "normal",
    destinationId: "kotagede",
    destinationSlug: "kotagede",
    destinationName: "Kotagede",
  ),
  QuizQuestionModel(
    id: "quiz_116",
    question: "Pernyataan mana yang paling tepat tentang Vredeburg?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_116_option_0",
        text: "Vredeburg dikenal sebagai pelabuhan besar",
      ),
      QuizOptionModel(
        id: "quiz_116_option_1",
        text: "Vredeburg paling tepat disebut kawasan industri",
      ),
      QuizOptionModel(
        id: "quiz_116_option_2",
        text: "Vredeburg utama sebagai terminal barang",
      ),
      QuizOptionModel(
        id: "quiz_116_option_3",
        text: "Vredeburg lebih cocok untuk tema Sejarah",
      ),
    ],
    correctOptionId: "quiz_116_option_3",
    correctAnswerIndex: 3,
    correctAnswer: "Vredeburg lebih cocok untuk tema Sejarah",
    explanation:
        "Benteng Vredeburg kini berfungsi sebagai museum sejarah perjuangan.",
    category: "Sejarah",
    difficulty: "normal",
    destinationId: "museum-benteng-vredeburg",
    destinationSlug: "museum-benteng-vredeburg",
    destinationName: "Museum Benteng Vredeburg",
  ),
  QuizQuestionModel(
    id: "quiz_117",
    question: "Pernyataan mana yang paling tepat tentang Sonobudoyo?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_117_option_0",
        text: "Sonobudoyo lebih cocok untuk tema Budaya",
      ),
      QuizOptionModel(
        id: "quiz_117_option_1",
        text: "Sonobudoyo paling tepat disebut kawasan industri",
      ),
      QuizOptionModel(
        id: "quiz_117_option_2",
        text: "Sonobudoyo utama sebagai terminal barang",
      ),
      QuizOptionModel(
        id: "quiz_117_option_3",
        text: "Sonobudoyo dikenal sebagai pelabuhan besar",
      ),
    ],
    correctOptionId: "quiz_117_option_0",
    correctAnswerIndex: 0,
    correctAnswer: "Sonobudoyo lebih cocok untuk tema Budaya",
    explanation: "Museum Sonobudoyo menyimpan koleksi budaya Jawa.",
    category: "Budaya",
    difficulty: "normal",
    destinationId: "museum-sonobudoyo",
    destinationSlug: "museum-sonobudoyo",
    destinationName: "Museum Sonobudoyo",
  ),
  QuizQuestionModel(
    id: "quiz_118",
    question: "Pernyataan mana yang paling tepat tentang Ullen Sentalu?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_118_option_0",
        text: "Ullen Sentalu paling tepat disebut kawasan industri",
      ),
      QuizOptionModel(
        id: "quiz_118_option_1",
        text: "Ullen Sentalu lebih cocok untuk tema Budaya",
      ),
      QuizOptionModel(
        id: "quiz_118_option_2",
        text: "Ullen Sentalu utama sebagai terminal barang",
      ),
      QuizOptionModel(
        id: "quiz_118_option_3",
        text: "Ullen Sentalu dikenal sebagai pelabuhan besar",
      ),
    ],
    correctOptionId: "quiz_118_option_1",
    correctAnswerIndex: 1,
    correctAnswer: "Ullen Sentalu lebih cocok untuk tema Budaya",
    explanation:
        "Ullen Sentalu terkenal dengan narasi budaya Jawa yang elegan.",
    category: "Budaya",
    difficulty: "normal",
    destinationId: "museum-ullen-sentalu",
    destinationSlug: "museum-ullen-sentalu",
    destinationName: "Museum Ullen Sentalu",
  ),
  QuizQuestionModel(
    id: "quiz_119",
    question: "Pernyataan mana yang paling tepat tentang Candi Prambanan?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_119_option_0",
        text: "Candi Prambanan utama sebagai terminal barang",
      ),
      QuizOptionModel(
        id: "quiz_119_option_1",
        text: "Candi Prambanan paling tepat disebut kawasan industri",
      ),
      QuizOptionModel(
        id: "quiz_119_option_2",
        text: "Candi Prambanan lebih cocok untuk tema Sejarah",
      ),
      QuizOptionModel(
        id: "quiz_119_option_3",
        text: "Candi Prambanan dikenal sebagai pelabuhan besar",
      ),
    ],
    correctOptionId: "quiz_119_option_2",
    correctAnswerIndex: 2,
    correctAnswer: "Candi Prambanan lebih cocok untuk tema Sejarah",
    explanation: "Prambanan adalah kompleks candi Hindu penting di Yogyakarta.",
    category: "Sejarah",
    difficulty: "normal",
    destinationId: "candi-prambanan",
    destinationSlug: "candi-prambanan",
    destinationName: "Candi Prambanan",
  ),
  QuizQuestionModel(
    id: "quiz_120",
    question: "Pernyataan mana yang paling tepat tentang Ratu Boko?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_120_option_0",
        text: "Ratu Boko dikenal sebagai pelabuhan besar",
      ),
      QuizOptionModel(
        id: "quiz_120_option_1",
        text: "Ratu Boko paling tepat disebut kawasan industri",
      ),
      QuizOptionModel(
        id: "quiz_120_option_2",
        text: "Ratu Boko utama sebagai terminal barang",
      ),
      QuizOptionModel(
        id: "quiz_120_option_3",
        text: "Ratu Boko lebih cocok untuk tema Sejarah",
      ),
    ],
    correctOptionId: "quiz_120_option_3",
    correctAnswerIndex: 3,
    correctAnswer: "Ratu Boko lebih cocok untuk tema Sejarah",
    explanation: "Ratu Boko dikenal sebagai situs bukit dengan panorama senja.",
    category: "Sejarah",
    difficulty: "normal",
    destinationId: "ratu-boko",
    destinationSlug: "ratu-boko",
    destinationName: "Ratu Boko",
  ),
  QuizQuestionModel(
    id: "quiz_121",
    question: "Pernyataan mana yang paling tepat tentang Candi Sambisari?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_121_option_0",
        text: "Candi Sambisari lebih cocok untuk tema Sejarah",
      ),
      QuizOptionModel(
        id: "quiz_121_option_1",
        text: "Candi Sambisari paling tepat disebut kawasan industri",
      ),
      QuizOptionModel(
        id: "quiz_121_option_2",
        text: "Candi Sambisari utama sebagai terminal barang",
      ),
      QuizOptionModel(
        id: "quiz_121_option_3",
        text: "Candi Sambisari dikenal sebagai pelabuhan besar",
      ),
    ],
    correctOptionId: "quiz_121_option_0",
    correctAnswerIndex: 0,
    correctAnswer: "Candi Sambisari lebih cocok untuk tema Sejarah",
    explanation:
        "Candi Sambisari terkenal karena ditemukan terkubur dan berada lebih rendah dari tanah sekitar.",
    category: "Sejarah",
    difficulty: "normal",
    destinationId: null,
    destinationSlug: null,
    destinationName: null,
  ),
  QuizQuestionModel(
    id: "quiz_122",
    question: "Pernyataan mana yang paling tepat tentang Candi Ijo?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_122_option_0",
        text: "Candi Ijo paling tepat disebut kawasan industri",
      ),
      QuizOptionModel(
        id: "quiz_122_option_1",
        text: "Candi Ijo lebih cocok untuk tema Sejarah",
      ),
      QuizOptionModel(
        id: "quiz_122_option_2",
        text: "Candi Ijo utama sebagai terminal barang",
      ),
      QuizOptionModel(
        id: "quiz_122_option_3",
        text: "Candi Ijo dikenal sebagai pelabuhan besar",
      ),
    ],
    correctOptionId: "quiz_122_option_1",
    correctAnswerIndex: 1,
    correctAnswer: "Candi Ijo lebih cocok untuk tema Sejarah",
    explanation:
        "Candi Ijo berada di area perbukitan dan dikenal dengan pemandangan luas.",
    category: "Sejarah",
    difficulty: "normal",
    destinationId: null,
    destinationSlug: null,
    destinationName: null,
  ),
  QuizQuestionModel(
    id: "quiz_123",
    question: "Pernyataan mana yang paling tepat tentang Kalibiru?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_123_option_0",
        text: "Kalibiru utama sebagai terminal barang",
      ),
      QuizOptionModel(
        id: "quiz_123_option_1",
        text: "Kalibiru paling tepat disebut kawasan industri",
      ),
      QuizOptionModel(
        id: "quiz_123_option_2",
        text: "Kalibiru lebih cocok untuk tema Alam",
      ),
      QuizOptionModel(
        id: "quiz_123_option_3",
        text: "Kalibiru dikenal sebagai pelabuhan besar",
      ),
    ],
    correctOptionId: "quiz_123_option_2",
    correctAnswerIndex: 2,
    correctAnswer: "Kalibiru lebih cocok untuk tema Alam",
    explanation:
        "Kalibiru populer dengan panorama alam dan spot foto ketinggian.",
    category: "Alam",
    difficulty: "normal",
    destinationId: "kalibiru",
    destinationSlug: "kalibiru",
    destinationName: "Kalibiru",
  ),
  QuizQuestionModel(
    id: "quiz_124",
    question: "Pernyataan mana yang paling tepat tentang Pantai Parangtritis?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_124_option_0",
        text: "Pantai Parangtritis dikenal sebagai pelabuhan besar",
      ),
      QuizOptionModel(
        id: "quiz_124_option_1",
        text: "Pantai Parangtritis paling tepat disebut kawasan industri",
      ),
      QuizOptionModel(
        id: "quiz_124_option_2",
        text: "Pantai Parangtritis utama sebagai terminal barang",
      ),
      QuizOptionModel(
        id: "quiz_124_option_3",
        text: "Pantai Parangtritis lebih cocok untuk tema Alam",
      ),
    ],
    correctOptionId: "quiz_124_option_3",
    correctAnswerIndex: 3,
    correctAnswer: "Pantai Parangtritis lebih cocok untuk tema Alam",
    explanation:
        "Parangtritis melekat dengan wisata pantai dan budaya Laut Selatan.",
    category: "Alam",
    difficulty: "normal",
    destinationId: "pantai-parangtritis",
    destinationSlug: "pantai-parangtritis",
    destinationName: "Pantai Parangtritis",
  ),
  QuizQuestionModel(
    id: "quiz_125",
    question:
        "Pernyataan mana yang paling tepat tentang Gumuk Pasir Parangkusumo?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_125_option_0",
        text: "Gumuk Pasir Parangkusumo lebih cocok untuk tema Alam",
      ),
      QuizOptionModel(
        id: "quiz_125_option_1",
        text: "Gumuk Pasir Parangkusumo paling tepat disebut kawasan industri",
      ),
      QuizOptionModel(
        id: "quiz_125_option_2",
        text: "Gumuk Pasir Parangkusumo utama sebagai terminal barang",
      ),
      QuizOptionModel(
        id: "quiz_125_option_3",
        text: "Gumuk Pasir Parangkusumo dikenal sebagai pelabuhan besar",
      ),
    ],
    correctOptionId: "quiz_125_option_0",
    correctAnswerIndex: 0,
    correctAnswer: "Gumuk Pasir Parangkusumo lebih cocok untuk tema Alam",
    explanation:
        "Gumuk Pasir Parangkusumo dikenal sebagai bentang pasir unik di Bantul.",
    category: "Alam",
    difficulty: "normal",
    destinationId: "gumuk-pasir-parangkusumo",
    destinationSlug: "gumuk-pasir-parangkusumo",
    destinationName: "Gumuk Pasir Parangkusumo",
  ),
  QuizQuestionModel(
    id: "quiz_126",
    question: "Pernyataan mana yang paling tepat tentang Hutan Pinus Mangunan?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_126_option_0",
        text: "Hutan Pinus Mangunan paling tepat disebut kawasan industri",
      ),
      QuizOptionModel(
        id: "quiz_126_option_1",
        text: "Hutan Pinus Mangunan lebih cocok untuk tema Alam",
      ),
      QuizOptionModel(
        id: "quiz_126_option_2",
        text: "Hutan Pinus Mangunan utama sebagai terminal barang",
      ),
      QuizOptionModel(
        id: "quiz_126_option_3",
        text: "Hutan Pinus Mangunan dikenal sebagai pelabuhan besar",
      ),
    ],
    correctOptionId: "quiz_126_option_1",
    correctAnswerIndex: 1,
    correctAnswer: "Hutan Pinus Mangunan lebih cocok untuk tema Alam",
    explanation: "Hutan Pinus Mangunan menawarkan suasana alam dan fotografi.",
    category: "Alam",
    difficulty: "normal",
    destinationId: "hutan-pinus-mangunan",
    destinationSlug: "hutan-pinus-mangunan",
    destinationName: "Hutan Pinus Mangunan",
  ),
  QuizQuestionModel(
    id: "quiz_127",
    question: "Pernyataan mana yang paling tepat tentang HeHa Sky View?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_127_option_0",
        text: "HeHa Sky View utama sebagai terminal barang",
      ),
      QuizOptionModel(
        id: "quiz_127_option_1",
        text: "HeHa Sky View paling tepat disebut kawasan industri",
      ),
      QuizOptionModel(
        id: "quiz_127_option_2",
        text: "HeHa Sky View lebih cocok untuk tema Foto",
      ),
      QuizOptionModel(
        id: "quiz_127_option_3",
        text: "HeHa Sky View dikenal sebagai pelabuhan besar",
      ),
    ],
    correctOptionId: "quiz_127_option_2",
    correctAnswerIndex: 2,
    correctAnswer: "HeHa Sky View lebih cocok untuk tema Foto",
    explanation:
        "HeHa Sky View dikenal dengan spot foto modern dan panorama kota.",
    category: "Foto",
    difficulty: "normal",
    destinationId: "heha-sky-view",
    destinationSlug: "heha-sky-view",
    destinationName: "HeHa Sky View",
  ),
  QuizQuestionModel(
    id: "quiz_128",
    question: "Pernyataan mana yang paling tepat tentang Bukit Bintang?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_128_option_0",
        text: "Bukit Bintang dikenal sebagai pelabuhan besar",
      ),
      QuizOptionModel(
        id: "quiz_128_option_1",
        text: "Bukit Bintang paling tepat disebut kawasan industri",
      ),
      QuizOptionModel(
        id: "quiz_128_option_2",
        text: "Bukit Bintang utama sebagai terminal barang",
      ),
      QuizOptionModel(
        id: "quiz_128_option_3",
        text: "Bukit Bintang lebih cocok untuk tema Alam",
      ),
    ],
    correctOptionId: "quiz_128_option_3",
    correctAnswerIndex: 3,
    correctAnswer: "Bukit Bintang lebih cocok untuk tema Alam",
    explanation:
        "Bukit Bintang populer untuk menikmati pemandangan malam dari perbukitan.",
    category: "Alam",
    difficulty: "normal",
    destinationId: "bukit-bintang",
    destinationSlug: "bukit-bintang",
    destinationName: "Bukit Bintang",
  ),
  QuizQuestionModel(
    id: "quiz_129",
    question: "Pernyataan mana yang paling tepat tentang Kopi Klotok?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_129_option_0",
        text: "Kopi Klotok lebih cocok untuk tema Kuliner",
      ),
      QuizOptionModel(
        id: "quiz_129_option_1",
        text: "Kopi Klotok paling tepat disebut kawasan industri",
      ),
      QuizOptionModel(
        id: "quiz_129_option_2",
        text: "Kopi Klotok utama sebagai terminal barang",
      ),
      QuizOptionModel(
        id: "quiz_129_option_3",
        text: "Kopi Klotok dikenal sebagai pelabuhan besar",
      ),
    ],
    correctOptionId: "quiz_129_option_0",
    correctAnswerIndex: 0,
    correctAnswer: "Kopi Klotok lebih cocok untuk tema Kuliner",
    explanation: "Kopi Klotok terkenal dengan menu rumahan dan suasana desa.",
    category: "Kuliner",
    difficulty: "normal",
    destinationId: "kopi-klotok",
    destinationSlug: "kopi-klotok",
    destinationName: "Kopi Klotok",
  ),
  QuizQuestionModel(
    id: "quiz_130",
    question: "Pernyataan mana yang paling tepat tentang Bakpia Pathok?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_130_option_0",
        text: "Bakpia Pathok paling tepat disebut kawasan industri",
      ),
      QuizOptionModel(
        id: "quiz_130_option_1",
        text: "Bakpia Pathok lebih cocok untuk tema Kuliner",
      ),
      QuizOptionModel(
        id: "quiz_130_option_2",
        text: "Bakpia Pathok utama sebagai terminal barang",
      ),
      QuizOptionModel(
        id: "quiz_130_option_3",
        text: "Bakpia Pathok dikenal sebagai pelabuhan besar",
      ),
    ],
    correctOptionId: "quiz_130_option_1",
    correctAnswerIndex: 1,
    correctAnswer: "Bakpia Pathok lebih cocok untuk tema Kuliner",
    explanation:
        "Bakpia Pathok menjadi oleh-oleh yang sangat melekat dengan Jogja.",
    category: "Kuliner",
    difficulty: "normal",
    destinationId: "bakpia-pathok-25",
    destinationSlug: "bakpia-pathok-25",
    destinationName: "Bakpia Pathok 25",
  ),
  QuizQuestionModel(
    id: "quiz_131",
    question: "Pernyataan mana yang paling tepat tentang Angkringan Lik Man?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_131_option_0",
        text: "Angkringan Lik Man utama sebagai terminal barang",
      ),
      QuizOptionModel(
        id: "quiz_131_option_1",
        text: "Angkringan Lik Man paling tepat disebut kawasan industri",
      ),
      QuizOptionModel(
        id: "quiz_131_option_2",
        text: "Angkringan Lik Man lebih cocok untuk tema Kuliner",
      ),
      QuizOptionModel(
        id: "quiz_131_option_3",
        text: "Angkringan Lik Man dikenal sebagai pelabuhan besar",
      ),
    ],
    correctOptionId: "quiz_131_option_2",
    correctAnswerIndex: 2,
    correctAnswer: "Angkringan Lik Man lebih cocok untuk tema Kuliner",
    explanation:
        "Angkringan Lik Man dikenal dengan suasana malam dan kopi joss.",
    category: "Kuliner",
    difficulty: "normal",
    destinationId: "angkringan-lik-man",
    destinationSlug: "angkringan-lik-man",
    destinationName: "Angkringan Lik Man",
  ),
  QuizQuestionModel(
    id: "quiz_132",
    question: "Pernyataan mana yang paling tepat tentang Gudeg Wijilan?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_132_option_0",
        text: "Gudeg Wijilan dikenal sebagai pelabuhan besar",
      ),
      QuizOptionModel(
        id: "quiz_132_option_1",
        text: "Gudeg Wijilan paling tepat disebut kawasan industri",
      ),
      QuizOptionModel(
        id: "quiz_132_option_2",
        text: "Gudeg Wijilan utama sebagai terminal barang",
      ),
      QuizOptionModel(
        id: "quiz_132_option_3",
        text: "Gudeg Wijilan lebih cocok untuk tema Kuliner",
      ),
    ],
    correctOptionId: "quiz_132_option_3",
    correctAnswerIndex: 3,
    correctAnswer: "Gudeg Wijilan lebih cocok untuk tema Kuliner",
    explanation:
        "Wijilan dikenal sebagai salah satu kawasan kuliner gudeg di Jogja.",
    category: "Kuliner",
    difficulty: "normal",
    destinationId: "gudeg-yu-djum-wijilan",
    destinationSlug: "gudeg-yu-djum-wijilan",
    destinationName: "Gudeg Yu Djum Wijilan",
  ),
  QuizQuestionModel(
    id: "quiz_133",
    question: "Pernyataan mana yang paling tepat tentang Sate Ratu?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_133_option_0",
        text: "Sate Ratu lebih cocok untuk tema Kuliner",
      ),
      QuizOptionModel(
        id: "quiz_133_option_1",
        text: "Sate Ratu paling tepat disebut kawasan industri",
      ),
      QuizOptionModel(
        id: "quiz_133_option_2",
        text: "Sate Ratu utama sebagai terminal barang",
      ),
      QuizOptionModel(
        id: "quiz_133_option_3",
        text: "Sate Ratu dikenal sebagai pelabuhan besar",
      ),
    ],
    correctOptionId: "quiz_133_option_0",
    correctAnswerIndex: 0,
    correctAnswer: "Sate Ratu lebih cocok untuk tema Kuliner",
    explanation: "Sate Ratu dikenal sebagai salah satu kuliner populer Jogja.",
    category: "Kuliner",
    difficulty: "normal",
    destinationId: null,
    destinationSlug: null,
    destinationName: null,
  ),
  QuizQuestionModel(
    id: "quiz_134",
    question: "Pernyataan mana yang paling tepat tentang Bakmi Jawa Mbah Gito?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_134_option_0",
        text: "Bakmi Jawa Mbah Gito paling tepat disebut kawasan industri",
      ),
      QuizOptionModel(
        id: "quiz_134_option_1",
        text: "Bakmi Jawa Mbah Gito lebih cocok untuk tema Kuliner",
      ),
      QuizOptionModel(
        id: "quiz_134_option_2",
        text: "Bakmi Jawa Mbah Gito utama sebagai terminal barang",
      ),
      QuizOptionModel(
        id: "quiz_134_option_3",
        text: "Bakmi Jawa Mbah Gito dikenal sebagai pelabuhan besar",
      ),
    ],
    correctOptionId: "quiz_134_option_1",
    correctAnswerIndex: 1,
    correctAnswer: "Bakmi Jawa Mbah Gito lebih cocok untuk tema Kuliner",
    explanation:
        "Bakmi Jawa Mbah Gito dikenal lewat bakmi dan atmosfer tradisional.",
    category: "Kuliner",
    difficulty: "normal",
    destinationId: null,
    destinationSlug: null,
    destinationName: null,
  ),
  QuizQuestionModel(
    id: "quiz_135",
    question:
        "Pernyataan mana yang paling tepat tentang Soto Bathok Mbah Katro?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_135_option_0",
        text: "Soto Bathok Mbah Katro utama sebagai terminal barang",
      ),
      QuizOptionModel(
        id: "quiz_135_option_1",
        text: "Soto Bathok Mbah Katro paling tepat disebut kawasan industri",
      ),
      QuizOptionModel(
        id: "quiz_135_option_2",
        text: "Soto Bathok Mbah Katro lebih cocok untuk tema Kuliner",
      ),
      QuizOptionModel(
        id: "quiz_135_option_3",
        text: "Soto Bathok Mbah Katro dikenal sebagai pelabuhan besar",
      ),
    ],
    correctOptionId: "quiz_135_option_2",
    correctAnswerIndex: 2,
    correctAnswer: "Soto Bathok Mbah Katro lebih cocok untuk tema Kuliner",
    explanation:
        "Soto Bathok Mbah Katro dikenal dengan penyajian soto yang khas.",
    category: "Kuliner",
    difficulty: "normal",
    destinationId: null,
    destinationSlug: null,
    destinationName: null,
  ),
  QuizQuestionModel(
    id: "quiz_136",
    question: "Pernyataan mana yang paling tepat tentang Sendratari Ramayana?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_136_option_0",
        text: "Sendratari Ramayana dikenal sebagai pelabuhan besar",
      ),
      QuizOptionModel(
        id: "quiz_136_option_1",
        text: "Sendratari Ramayana paling tepat disebut kawasan industri",
      ),
      QuizOptionModel(
        id: "quiz_136_option_2",
        text: "Sendratari Ramayana utama sebagai terminal barang",
      ),
      QuizOptionModel(
        id: "quiz_136_option_3",
        text: "Sendratari Ramayana lebih cocok untuk tema Seni",
      ),
    ],
    correctOptionId: "quiz_136_option_3",
    correctAnswerIndex: 3,
    correctAnswer: "Sendratari Ramayana lebih cocok untuk tema Seni",
    explanation:
        "Sendratari Ramayana mengangkat kisah Ramayana lewat tari dan musik.",
    category: "Seni",
    difficulty: "normal",
    destinationId: "sendratari-ramayana-prambanan",
    destinationSlug: "sendratari-ramayana-prambanan",
    destinationName: "Sendratari Ramayana Prambanan",
  ),
  QuizQuestionModel(
    id: "quiz_137",
    question: "Pernyataan mana yang paling tepat tentang Museum Affandi?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_137_option_0",
        text: "Museum Affandi lebih cocok untuk tema Seni",
      ),
      QuizOptionModel(
        id: "quiz_137_option_1",
        text: "Museum Affandi paling tepat disebut kawasan industri",
      ),
      QuizOptionModel(
        id: "quiz_137_option_2",
        text: "Museum Affandi utama sebagai terminal barang",
      ),
      QuizOptionModel(
        id: "quiz_137_option_3",
        text: "Museum Affandi dikenal sebagai pelabuhan besar",
      ),
    ],
    correctOptionId: "quiz_137_option_0",
    correctAnswerIndex: 0,
    correctAnswer: "Museum Affandi lebih cocok untuk tema Seni",
    explanation: "Museum Affandi menyimpan karya dan kisah pelukis Affandi.",
    category: "Seni",
    difficulty: "normal",
    destinationId: "museum-affandi",
    destinationSlug: "museum-affandi",
    destinationName: "Museum Affandi",
  ),
  QuizQuestionModel(
    id: "quiz_138",
    question: "Pernyataan mana yang paling tepat tentang Kasongan?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_138_option_0",
        text: "Kasongan paling tepat disebut kawasan industri",
      ),
      QuizOptionModel(
        id: "quiz_138_option_1",
        text: "Kasongan lebih cocok untuk tema Kerajinan",
      ),
      QuizOptionModel(
        id: "quiz_138_option_2",
        text: "Kasongan utama sebagai terminal barang",
      ),
      QuizOptionModel(
        id: "quiz_138_option_3",
        text: "Kasongan dikenal sebagai pelabuhan besar",
      ),
    ],
    correctOptionId: "quiz_138_option_1",
    correctAnswerIndex: 1,
    correctAnswer: "Kasongan lebih cocok untuk tema Kerajinan",
    explanation:
        "Kasongan terkenal sebagai sentra gerabah dan kerajinan tanah liat.",
    category: "Kerajinan",
    difficulty: "normal",
    destinationId: "desa-wisata-kasongan",
    destinationSlug: "desa-wisata-kasongan",
    destinationName: "Desa Wisata Kasongan",
  ),
  QuizQuestionModel(
    id: "quiz_139",
    question: "Pernyataan mana yang paling tepat tentang Krebet?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_139_option_0",
        text: "Krebet utama sebagai terminal barang",
      ),
      QuizOptionModel(
        id: "quiz_139_option_1",
        text: "Krebet paling tepat disebut kawasan industri",
      ),
      QuizOptionModel(
        id: "quiz_139_option_2",
        text: "Krebet lebih cocok untuk tema Kerajinan",
      ),
      QuizOptionModel(
        id: "quiz_139_option_3",
        text: "Krebet dikenal sebagai pelabuhan besar",
      ),
    ],
    correctOptionId: "quiz_139_option_2",
    correctAnswerIndex: 2,
    correctAnswer: "Krebet lebih cocok untuk tema Kerajinan",
    explanation: "Krebet dikenal dengan kerajinan batik di media kayu.",
    category: "Kerajinan",
    difficulty: "normal",
    destinationId: "desa-wisata-krebet",
    destinationSlug: "desa-wisata-krebet",
    destinationName: "Desa Wisata Krebet",
  ),
  QuizQuestionModel(
    id: "quiz_140",
    question: "Pernyataan mana yang paling tepat tentang Pentingsari?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_140_option_0",
        text: "Pentingsari dikenal sebagai pelabuhan besar",
      ),
      QuizOptionModel(
        id: "quiz_140_option_1",
        text: "Pentingsari paling tepat disebut kawasan industri",
      ),
      QuizOptionModel(
        id: "quiz_140_option_2",
        text: "Pentingsari utama sebagai terminal barang",
      ),
      QuizOptionModel(
        id: "quiz_140_option_3",
        text: "Pentingsari lebih cocok untuk tema Desa Wisata",
      ),
    ],
    correctOptionId: "quiz_140_option_3",
    correctAnswerIndex: 3,
    correctAnswer: "Pentingsari lebih cocok untuk tema Desa Wisata",
    explanation:
        "Pentingsari menawarkan kegiatan edukasi dan suasana desa lereng Merapi.",
    category: "Desa Wisata",
    difficulty: "normal",
    destinationId: "desa-wisata-pentingsari",
    destinationSlug: "desa-wisata-pentingsari",
    destinationName: "Desa Wisata Pentingsari",
  ),
  QuizQuestionModel(
    id: "quiz_141",
    question:
        "Pilih penjelasan yang paling sesuai untuk istilah Garis imajiner Jogja.",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_141_option_0",
        text: "Garis imajiner Jogja dipakai untuk menentukan jam buka pasar",
      ),
      QuizOptionModel(
        id: "quiz_141_option_1",
        text: "Garis imajiner Jogja terutama untuk menandai rute kereta wisata",
      ),
      QuizOptionModel(
        id: "quiz_141_option_2",
        text:
            "Garis imajiner Jogja biasanya berarti membagi wilayah pajak kota",
      ),
      QuizOptionModel(
        id: "quiz_141_option_3",
        text:
            "Garis imajiner Jogja berkaitan dengan menghubungkan Merapi, Tugu, Keraton, dan Laut Selatan",
      ),
    ],
    correctOptionId: "quiz_141_option_3",
    correctAnswerIndex: 3,
    correctAnswer:
        "Garis imajiner Jogja berkaitan dengan menghubungkan Merapi, Tugu, Keraton, dan Laut Selatan",
    explanation:
        "Garis imajiner sering dipahami sebagai filosofi tata ruang Yogyakarta.",
    category: "Budaya",
    difficulty: "normal",
    destinationId: null,
    destinationSlug: null,
    destinationName: null,
  ),
  QuizQuestionModel(
    id: "quiz_142",
    question:
        "Pilih penjelasan yang paling sesuai untuk istilah Sumbu filosofi.",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_142_option_0",
        text:
            "Sumbu filosofi berkaitan dengan menjelaskan relasi simbolik ruang kota",
      ),
      QuizOptionModel(
        id: "quiz_142_option_1",
        text: "Sumbu filosofi terutama untuk mengatur tarif tiket wisata",
      ),
      QuizOptionModel(
        id: "quiz_142_option_2",
        text: "Sumbu filosofi biasanya berarti menentukan jalur bus malam",
      ),
      QuizOptionModel(
        id: "quiz_142_option_3",
        text: "Sumbu filosofi dipakai untuk membatasi area kuliner",
      ),
    ],
    correctOptionId: "quiz_142_option_0",
    correctAnswerIndex: 0,
    correctAnswer:
        "Sumbu filosofi berkaitan dengan menjelaskan relasi simbolik ruang kota",
    explanation: "Sumbu filosofi berkaitan dengan makna tata ruang Jogja.",
    category: "Budaya",
    difficulty: "normal",
    destinationId: null,
    destinationSlug: null,
    destinationName: null,
  ),
  QuizQuestionModel(
    id: "quiz_143",
    question: "Pilih penjelasan yang paling sesuai untuk istilah Gudeg.",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_143_option_0",
        text: "Gudeg terutama untuk minuman kopi dengan arang",
      ),
      QuizOptionModel(
        id: "quiz_143_option_1",
        text:
            "Gudeg berkaitan dengan olahan nangka muda bercita rasa manis gurih",
      ),
      QuizOptionModel(
        id: "quiz_143_option_2",
        text: "Gudeg biasanya berarti kue lapis berisi kacang hijau",
      ),
      QuizOptionModel(
        id: "quiz_143_option_3",
        text: "Gudeg dipakai untuk sate ayam bumbu merah",
      ),
    ],
    correctOptionId: "quiz_143_option_1",
    correctAnswerIndex: 1,
    correctAnswer:
        "Gudeg berkaitan dengan olahan nangka muda bercita rasa manis gurih",
    explanation: "Gudeg dikenal sebagai salah satu kuliner khas Yogyakarta.",
    category: "Kuliner",
    difficulty: "normal",
    destinationId: "gudeg-yu-djum-wijilan",
    destinationSlug: "gudeg-yu-djum-wijilan",
    destinationName: "Gudeg Yu Djum Wijilan",
  ),
  QuizQuestionModel(
    id: "quiz_144",
    question: "Pilih penjelasan yang paling sesuai untuk istilah Kopi joss.",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_144_option_0",
        text: "Kopi joss biasanya berarti es buah dari pantai selatan",
      ),
      QuizOptionModel(
        id: "quiz_144_option_1",
        text: "Kopi joss terutama untuk teh rempah dengan santan",
      ),
      QuizOptionModel(
        id: "quiz_144_option_2",
        text: "Kopi joss berkaitan dengan kopi panas yang diberi arang membara",
      ),
      QuizOptionModel(
        id: "quiz_144_option_3",
        text: "Kopi joss dipakai untuk minuman cokelat dari kakao",
      ),
    ],
    correctOptionId: "quiz_144_option_2",
    correctAnswerIndex: 2,
    correctAnswer:
        "Kopi joss berkaitan dengan kopi panas yang diberi arang membara",
    explanation: "Kopi joss populer di angkringan sekitar Tugu dan Malioboro.",
    category: "Kuliner",
    difficulty: "normal",
    destinationId: "malioboro",
    destinationSlug: "malioboro",
    destinationName: "Malioboro",
  ),
  QuizQuestionModel(
    id: "quiz_145",
    question: "Pilih penjelasan yang paling sesuai untuk istilah Bakpia.",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_145_option_0",
        text: "Bakpia dipakai untuk olahan daging kambing",
      ),
      QuizOptionModel(
        id: "quiz_145_option_1",
        text: "Bakpia terutama untuk nasi kecil lauk sederhana",
      ),
      QuizOptionModel(
        id: "quiz_145_option_2",
        text: "Bakpia biasanya berarti minuman rempah keraton",
      ),
      QuizOptionModel(
        id: "quiz_145_option_3",
        text:
            "Bakpia berkaitan dengan kue oleh-oleh berisi kacang atau varian lain",
      ),
    ],
    correctOptionId: "quiz_145_option_3",
    correctAnswerIndex: 3,
    correctAnswer:
        "Bakpia berkaitan dengan kue oleh-oleh berisi kacang atau varian lain",
    explanation: "Bakpia banyak dikenal sebagai oleh-oleh khas Jogja.",
    category: "Kuliner",
    difficulty: "normal",
    destinationId: "bakpia-pathok-25",
    destinationSlug: "bakpia-pathok-25",
    destinationName: "Bakpia Pathok 25",
  ),
  QuizQuestionModel(
    id: "quiz_146",
    question: "Pilih penjelasan yang paling sesuai untuk istilah Nasi kucing.",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_146_option_0",
        text: "Nasi kucing berkaitan dengan porsi nasi kecil khas angkringan",
      ),
      QuizOptionModel(
        id: "quiz_146_option_1",
        text: "Nasi kucing terutama untuk nasi kuning untuk kenduri",
      ),
      QuizOptionModel(
        id: "quiz_146_option_2",
        text: "Nasi kucing biasanya berarti nasi liwet khas keraton",
      ),
      QuizOptionModel(
        id: "quiz_146_option_3",
        text: "Nasi kucing dipakai untuk nasi bakar laut selatan",
      ),
    ],
    correctOptionId: "quiz_146_option_0",
    correctAnswerIndex: 0,
    correctAnswer:
        "Nasi kucing berkaitan dengan porsi nasi kecil khas angkringan",
    explanation: "Nasi kucing melekat dengan budaya angkringan.",
    category: "Kuliner",
    difficulty: "normal",
    destinationId: "angkringan-lik-man",
    destinationSlug: "angkringan-lik-man",
    destinationName: "Angkringan Lik Man",
  ),
  QuizQuestionModel(
    id: "quiz_147",
    question: "Pilih penjelasan yang paling sesuai untuk istilah Blangkon.",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_147_option_0",
        text: "Blangkon terutama untuk alat musik petik Jawa",
      ),
      QuizOptionModel(
        id: "quiz_147_option_1",
        text: "Blangkon berkaitan dengan penutup kepala tradisional pria Jawa",
      ),
      QuizOptionModel(
        id: "quiz_147_option_2",
        text: "Blangkon biasanya berarti motif batik pesisir",
      ),
      QuizOptionModel(
        id: "quiz_147_option_3",
        text: "Blangkon dipakai untuk senjata pusaka keraton",
      ),
    ],
    correctOptionId: "quiz_147_option_1",
    correctAnswerIndex: 1,
    correctAnswer:
        "Blangkon berkaitan dengan penutup kepala tradisional pria Jawa",
    explanation: "Blangkon adalah bagian dari busana tradisional Jawa.",
    category: "Budaya",
    difficulty: "normal",
    destinationId: null,
    destinationSlug: null,
    destinationName: null,
  ),
  QuizQuestionModel(
    id: "quiz_148",
    question: "Pilih penjelasan yang paling sesuai untuk istilah Batik parang.",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_148_option_0",
        text: "Batik parang biasanya berarti makanan ritual keraton",
      ),
      QuizOptionModel(
        id: "quiz_148_option_1",
        text: "Batik parang terutama untuk alat musik gamelan utama",
      ),
      QuizOptionModel(
        id: "quiz_148_option_2",
        text:
            "Batik parang berkaitan dengan motif batik dengan filosofi keteguhan",
      ),
      QuizOptionModel(
        id: "quiz_148_option_3",
        text: "Batik parang dipakai untuk arsitektur pintu gerbang",
      ),
    ],
    correctOptionId: "quiz_148_option_2",
    correctAnswerIndex: 2,
    correctAnswer:
        "Batik parang berkaitan dengan motif batik dengan filosofi keteguhan",
    explanation:
        "Batik parang dikenal memiliki makna simbolik dalam budaya Jawa.",
    category: "Budaya",
    difficulty: "normal",
    destinationId: null,
    destinationSlug: null,
    destinationName: null,
  ),
  QuizQuestionModel(
    id: "quiz_149",
    question: "Pilih penjelasan yang paling sesuai untuk istilah Wayang kulit.",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_149_option_0",
        text: "Wayang kulit dipakai untuk permainan anak pantai",
      ),
      QuizOptionModel(
        id: "quiz_149_option_1",
        text: "Wayang kulit terutama untuk tari perang dari Bali",
      ),
      QuizOptionModel(
        id: "quiz_149_option_2",
        text: "Wayang kulit biasanya berarti alat musik bambu Sunda",
      ),
      QuizOptionModel(
        id: "quiz_149_option_3",
        text:
            "Wayang kulit berkaitan dengan seni pertunjukan bayangan dengan dalang",
      ),
    ],
    correctOptionId: "quiz_149_option_3",
    correctAnswerIndex: 3,
    correctAnswer:
        "Wayang kulit berkaitan dengan seni pertunjukan bayangan dengan dalang",
    explanation:
        "Wayang kulit adalah seni pertunjukan yang kuat dalam budaya Jawa.",
    category: "Seni",
    difficulty: "normal",
    destinationId: null,
    destinationSlug: null,
    destinationName: null,
  ),
  QuizQuestionModel(
    id: "quiz_150",
    question: "Pilih penjelasan yang paling sesuai untuk istilah Gamelan.",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_150_option_0",
        text: "Gamelan berkaitan dengan ansambel musik tradisional Jawa",
      ),
      QuizOptionModel(
        id: "quiz_150_option_1",
        text: "Gamelan terutama untuk senjata tradisional Madura",
      ),
      QuizOptionModel(
        id: "quiz_150_option_2",
        text: "Gamelan biasanya berarti kain tenun khas timur",
      ),
      QuizOptionModel(
        id: "quiz_150_option_3",
        text: "Gamelan dipakai untuk perahu nelayan selatan",
      ),
    ],
    correctOptionId: "quiz_150_option_0",
    correctAnswerIndex: 0,
    correctAnswer: "Gamelan berkaitan dengan ansambel musik tradisional Jawa",
    explanation: "Gamelan menjadi pengiring penting dalam seni Jawa.",
    category: "Seni",
    difficulty: "normal",
    destinationId: null,
    destinationSlug: null,
    destinationName: null,
  ),
  QuizQuestionModel(
    id: "quiz_151",
    question: "Pilih penjelasan yang paling sesuai untuk istilah Labuhan.",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_151_option_0",
        text: "Labuhan terutama untuk festival kuliner modern",
      ),
      QuizOptionModel(
        id: "quiz_151_option_1",
        text:
            "Labuhan berkaitan dengan tradisi persembahan simbolik dalam budaya keraton",
      ),
      QuizOptionModel(
        id: "quiz_151_option_2",
        text: "Labuhan biasanya berarti lomba lari malam kota",
      ),
      QuizOptionModel(
        id: "quiz_151_option_3",
        text: "Labuhan dipakai untuk pameran otomotif tahunan",
      ),
    ],
    correctOptionId: "quiz_151_option_1",
    correctAnswerIndex: 1,
    correctAnswer:
        "Labuhan berkaitan dengan tradisi persembahan simbolik dalam budaya keraton",
    explanation: "Labuhan berkaitan dengan tradisi dan spiritualitas keraton.",
    category: "Budaya",
    difficulty: "normal",
    destinationId: "keraton-yogyakarta",
    destinationSlug: "keraton-yogyakarta",
    destinationName: "Keraton Yogyakarta",
  ),
  QuizQuestionModel(
    id: "quiz_152",
    question: "Pilih penjelasan yang paling sesuai untuk istilah Sekaten.",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_152_option_0",
        text: "Sekaten biasanya berarti festival kopi modern",
      ),
      QuizOptionModel(
        id: "quiz_152_option_1",
        text: "Sekaten terutama untuk pameran fotografi pantai",
      ),
      QuizOptionModel(
        id: "quiz_152_option_2",
        text:
            "Sekaten berkaitan dengan tradisi peringatan Maulid di lingkungan Keraton",
      ),
      QuizOptionModel(
        id: "quiz_152_option_3",
        text: "Sekaten dipakai untuk lomba sepeda gunung",
      ),
    ],
    correctOptionId: "quiz_152_option_2",
    correctAnswerIndex: 2,
    correctAnswer:
        "Sekaten berkaitan dengan tradisi peringatan Maulid di lingkungan Keraton",
    explanation:
        "Sekaten terkait tradisi keagamaan dan budaya Keraton Yogyakarta.",
    category: "Budaya",
    difficulty: "normal",
    destinationId: "keraton-yogyakarta",
    destinationSlug: "keraton-yogyakarta",
    destinationName: "Keraton Yogyakarta",
  ),
  QuizQuestionModel(
    id: "quiz_153",
    question: "Pilih penjelasan yang paling sesuai untuk istilah Grebeg.",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_153_option_0",
        text: "Grebeg dipakai untuk ritual membuka museum",
      ),
      QuizOptionModel(
        id: "quiz_153_option_1",
        text: "Grebeg terutama untuk permainan pasir pantai",
      ),
      QuizOptionModel(
        id: "quiz_153_option_2",
        text: "Grebeg biasanya berarti pameran kerajinan logam",
      ),
      QuizOptionModel(
        id: "quiz_153_option_3",
        text: "Grebeg berkaitan dengan upacara dengan gunungan dari Keraton",
      ),
    ],
    correctOptionId: "quiz_153_option_3",
    correctAnswerIndex: 3,
    correctAnswer:
        "Grebeg berkaitan dengan upacara dengan gunungan dari Keraton",
    explanation: "Grebeg dikenal melalui gunungan dan tradisi keraton.",
    category: "Budaya",
    difficulty: "normal",
    destinationId: "keraton-yogyakarta",
    destinationSlug: "keraton-yogyakarta",
    destinationName: "Keraton Yogyakarta",
  ),
  QuizQuestionModel(
    id: "quiz_154",
    question: "Pilih penjelasan yang paling sesuai untuk istilah Kraton.",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_154_option_0",
        text:
            "Kraton berkaitan dengan pusat tradisi dan simbol pemerintahan budaya",
      ),
      QuizOptionModel(
        id: "quiz_154_option_1",
        text: "Kraton terutama untuk terminal utama bus kota",
      ),
      QuizOptionModel(
        id: "quiz_154_option_2",
        text: "Kraton biasanya berarti pusat industri modern",
      ),
      QuizOptionModel(
        id: "quiz_154_option_3",
        text: "Kraton dipakai untuk pelabuhan wisata selatan",
      ),
    ],
    correctOptionId: "quiz_154_option_0",
    correctAnswerIndex: 0,
    correctAnswer:
        "Kraton berkaitan dengan pusat tradisi dan simbol pemerintahan budaya",
    explanation: "Kraton merupakan pusat budaya Kesultanan Yogyakarta.",
    category: "Budaya",
    difficulty: "normal",
    destinationId: null,
    destinationSlug: null,
    destinationName: null,
  ),
  QuizQuestionModel(
    id: "quiz_155",
    question:
        "Pilih penjelasan yang paling sesuai untuk istilah Alun-Alun Kidul.",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_155_option_0",
        text: "Alun-Alun Kidul terutama untuk candi di puncak bukit",
      ),
      QuizOptionModel(
        id: "quiz_155_option_1",
        text:
            "Alun-Alun Kidul berkaitan dengan ruang publik yang lekat dengan tradisi kota",
      ),
      QuizOptionModel(
        id: "quiz_155_option_2",
        text: "Alun-Alun Kidul biasanya berarti museum seni modern",
      ),
      QuizOptionModel(
        id: "quiz_155_option_3",
        text: "Alun-Alun Kidul dipakai untuk desa wisata gerabah",
      ),
    ],
    correctOptionId: "quiz_155_option_1",
    correctAnswerIndex: 1,
    correctAnswer:
        "Alun-Alun Kidul berkaitan dengan ruang publik yang lekat dengan tradisi kota",
    explanation:
        "Alun-Alun Kidul merupakan ruang publik yang populer di malam hari.",
    category: "Ikonik",
    difficulty: "normal",
    destinationId: "alun-alun-kidul",
    destinationSlug: "alun-alun-kidul",
    destinationName: "Alun-Alun Kidul",
  ),
  QuizQuestionModel(
    id: "quiz_156",
    question: "Pilih penjelasan yang paling sesuai untuk istilah Masangin.",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_156_option_0",
        text: "Masangin biasanya berarti ritual membuat batik kayu",
      ),
      QuizOptionModel(
        id: "quiz_156_option_1",
        text: "Masangin terutama untuk tari pembuka keraton",
      ),
      QuizOptionModel(
        id: "quiz_156_option_2",
        text:
            "Masangin berkaitan dengan tradisi berjalan di antara dua beringin",
      ),
      QuizOptionModel(
        id: "quiz_156_option_3",
        text: "Masangin dipakai untuk cara memasak gudeg",
      ),
    ],
    correctOptionId: "quiz_156_option_2",
    correctAnswerIndex: 2,
    correctAnswer:
        "Masangin berkaitan dengan tradisi berjalan di antara dua beringin",
    explanation: "Masangin berkaitan dengan dua beringin di Alun-Alun Kidul.",
    category: "Budaya",
    difficulty: "normal",
    destinationId: "alun-alun-kidul",
    destinationSlug: "alun-alun-kidul",
    destinationName: "Alun-Alun Kidul",
  ),
  QuizQuestionModel(
    id: "quiz_157",
    question:
        "Pilih penjelasan yang paling sesuai untuk istilah Pasar Beringharjo.",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_157_option_0",
        text: "Pasar Beringharjo dipakai untuk desa wisata Merapi",
      ),
      QuizOptionModel(
        id: "quiz_157_option_1",
        text: "Pasar Beringharjo terutama untuk museum lukisan modern",
      ),
      QuizOptionModel(
        id: "quiz_157_option_2",
        text: "Pasar Beringharjo biasanya berarti pantai populer Bantul",
      ),
      QuizOptionModel(
        id: "quiz_157_option_3",
        text:
            "Pasar Beringharjo berkaitan dengan pasar tradisional dekat Malioboro",
      ),
    ],
    correctOptionId: "quiz_157_option_3",
    correctAnswerIndex: 3,
    correctAnswer:
        "Pasar Beringharjo berkaitan dengan pasar tradisional dekat Malioboro",
    explanation:
        "Beringharjo dikenal sebagai pasar tradisional di kawasan Malioboro.",
    category: "Belanja",
    difficulty: "normal",
    destinationId: "pasar-beringharjo",
    destinationSlug: "pasar-beringharjo",
    destinationName: "Pasar Beringharjo",
  ),
  QuizQuestionModel(
    id: "quiz_158",
    question:
        "Pilih penjelasan yang paling sesuai untuk istilah Jalan Malioboro.",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_158_option_0",
        text:
            "Jalan Malioboro berkaitan dengan koridor kota untuk belanja dan jalan kaki",
      ),
      QuizOptionModel(
        id: "quiz_158_option_1",
        text: "Jalan Malioboro terutama untuk jalur pendakian Merapi",
      ),
      QuizOptionModel(
        id: "quiz_158_option_2",
        text: "Jalan Malioboro biasanya berarti pantai selatan Bantul",
      ),
      QuizOptionModel(
        id: "quiz_158_option_3",
        text: "Jalan Malioboro dipakai untuk desa kerajinan gerabah",
      ),
    ],
    correctOptionId: "quiz_158_option_0",
    correctAnswerIndex: 0,
    correctAnswer:
        "Jalan Malioboro berkaitan dengan koridor kota untuk belanja dan jalan kaki",
    explanation:
        "Malioboro adalah salah satu koridor wisata kota paling dikenal.",
    category: "Ikonik",
    difficulty: "normal",
    destinationId: "malioboro",
    destinationSlug: "malioboro",
    destinationName: "Malioboro",
  ),
  QuizQuestionModel(
    id: "quiz_159",
    question:
        "Pilih penjelasan yang paling sesuai untuk istilah Titik Nol Kilometer.",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_159_option_0",
        text: "Titik Nol Kilometer terutama untuk pintu masuk Pantai Selatan",
      ),
      QuizOptionModel(
        id: "quiz_159_option_1",
        text:
            "Titik Nol Kilometer berkaitan dengan ruang kota dekat Vredeburg dan Malioboro",
      ),
      QuizOptionModel(
        id: "quiz_159_option_2",
        text: "Titik Nol Kilometer biasanya berarti situs candi tersembunyi",
      ),
      QuizOptionModel(
        id: "quiz_159_option_3",
        text: "Titik Nol Kilometer dipakai untuk desa wisata lereng Merapi",
      ),
    ],
    correctOptionId: "quiz_159_option_1",
    correctAnswerIndex: 1,
    correctAnswer:
        "Titik Nol Kilometer berkaitan dengan ruang kota dekat Vredeburg dan Malioboro",
    explanation: "Titik Nol berada di kawasan pusat kota yang strategis.",
    category: "Ikonik",
    difficulty: "normal",
    destinationId: "titik-nol-kilometer-yogyakarta",
    destinationSlug: "titik-nol-kilometer-yogyakarta",
    destinationName: "Titik Nol Kilometer Yogyakarta",
  ),
  QuizQuestionModel(
    id: "quiz_160",
    question: "Pilih penjelasan yang paling sesuai untuk istilah Prawirotaman.",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_160_option_0",
        text: "Prawirotaman biasanya berarti kompleks keraton utama",
      ),
      QuizOptionModel(
        id: "quiz_160_option_1",
        text: "Prawirotaman terutama untuk sentra tambang batu bara",
      ),
      QuizOptionModel(
        id: "quiz_160_option_2",
        text:
            "Prawirotaman berkaitan dengan kawasan penginapan dan kafe wisatawan",
      ),
      QuizOptionModel(
        id: "quiz_160_option_3",
        text: "Prawirotaman dipakai untuk pantai pasir putih",
      ),
    ],
    correctOptionId: "quiz_160_option_2",
    correctAnswerIndex: 2,
    correctAnswer:
        "Prawirotaman berkaitan dengan kawasan penginapan dan kafe wisatawan",
    explanation:
        "Prawirotaman dikenal sebagai kawasan wisatawan dengan kafe dan penginapan.",
    category: "Kawasan",
    difficulty: "normal",
    destinationId: "tempo-gelato-prawirotaman",
    destinationSlug: "tempo-gelato-prawirotaman",
    destinationName: "Tempo Gelato Prawirotaman",
  ),
  QuizQuestionModel(
    id: "quiz_161",
    question:
        "Jika Gudeg Wijilan muncul di aplikasi, tema apa yang paling cocok ditonjolkan?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_161_option_0",
        text: "Kuliner, karena daya tariknya selaras dengan tema itu",
      ),
      QuizOptionModel(
        id: "quiz_161_option_1",
        text: "Sejarah, karena fokusnya bukan pada kuliner",
      ),
      QuizOptionModel(
        id: "quiz_161_option_2",
        text: "Budaya, karena lebih cocok untuk tema lain",
      ),
      QuizOptionModel(
        id: "quiz_161_option_3",
        text: "Alam, karena tidak terkait konteks kuliner",
      ),
    ],
    correctOptionId: "quiz_161_option_0",
    correctAnswerIndex: 0,
    correctAnswer: "Kuliner, karena daya tariknya selaras dengan tema itu",
    explanation: "Gudeg Wijilan paling mudah dipahami dalam kategori Kuliner.",
    category: "Kuliner",
    difficulty: "normal",
    destinationId: "gudeg-yu-djum-wijilan",
    destinationSlug: "gudeg-yu-djum-wijilan",
    destinationName: "Gudeg Yu Djum Wijilan",
  ),
  QuizQuestionModel(
    id: "quiz_162",
    question:
        "Jika Kopi Klotok muncul di aplikasi, tema apa yang paling cocok ditonjolkan?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_162_option_0",
        text: "Sejarah, karena fokusnya bukan pada kuliner",
      ),
      QuizOptionModel(
        id: "quiz_162_option_1",
        text: "Kuliner, karena daya tariknya selaras dengan tema itu",
      ),
      QuizOptionModel(
        id: "quiz_162_option_2",
        text: "Budaya, karena lebih cocok untuk tema lain",
      ),
      QuizOptionModel(
        id: "quiz_162_option_3",
        text: "Alam, karena tidak terkait konteks kuliner",
      ),
    ],
    correctOptionId: "quiz_162_option_1",
    correctAnswerIndex: 1,
    correctAnswer: "Kuliner, karena daya tariknya selaras dengan tema itu",
    explanation: "Kopi Klotok paling mudah dipahami dalam kategori Kuliner.",
    category: "Kuliner",
    difficulty: "normal",
    destinationId: "kopi-klotok",
    destinationSlug: "kopi-klotok",
    destinationName: "Kopi Klotok",
  ),
  QuizQuestionModel(
    id: "quiz_163",
    question:
        "Jika Bakpia Pathok muncul di aplikasi, tema apa yang paling cocok ditonjolkan?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_163_option_0",
        text: "Budaya, karena lebih cocok untuk tema lain",
      ),
      QuizOptionModel(
        id: "quiz_163_option_1",
        text: "Sejarah, karena fokusnya bukan pada kuliner",
      ),
      QuizOptionModel(
        id: "quiz_163_option_2",
        text: "Kuliner, karena daya tariknya selaras dengan tema itu",
      ),
      QuizOptionModel(
        id: "quiz_163_option_3",
        text: "Alam, karena tidak terkait konteks kuliner",
      ),
    ],
    correctOptionId: "quiz_163_option_2",
    correctAnswerIndex: 2,
    correctAnswer: "Kuliner, karena daya tariknya selaras dengan tema itu",
    explanation: "Bakpia Pathok paling mudah dipahami dalam kategori Kuliner.",
    category: "Kuliner",
    difficulty: "normal",
    destinationId: "bakpia-pathok-25",
    destinationSlug: "bakpia-pathok-25",
    destinationName: "Bakpia Pathok 25",
  ),
  QuizQuestionModel(
    id: "quiz_164",
    question:
        "Jika Angkringan Lik Man muncul di aplikasi, tema apa yang paling cocok ditonjolkan?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_164_option_0",
        text: "Alam, karena tidak terkait konteks kuliner",
      ),
      QuizOptionModel(
        id: "quiz_164_option_1",
        text: "Sejarah, karena fokusnya bukan pada kuliner",
      ),
      QuizOptionModel(
        id: "quiz_164_option_2",
        text: "Budaya, karena lebih cocok untuk tema lain",
      ),
      QuizOptionModel(
        id: "quiz_164_option_3",
        text: "Kuliner, karena daya tariknya selaras dengan tema itu",
      ),
    ],
    correctOptionId: "quiz_164_option_3",
    correctAnswerIndex: 3,
    correctAnswer: "Kuliner, karena daya tariknya selaras dengan tema itu",
    explanation:
        "Angkringan Lik Man paling mudah dipahami dalam kategori Kuliner.",
    category: "Kuliner",
    difficulty: "normal",
    destinationId: "angkringan-lik-man",
    destinationSlug: "angkringan-lik-man",
    destinationName: "Angkringan Lik Man",
  ),
  QuizQuestionModel(
    id: "quiz_165",
    question:
        "Jika Sate Ratu muncul di aplikasi, tema apa yang paling cocok ditonjolkan?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_165_option_0",
        text: "Kuliner, karena daya tariknya selaras dengan tema itu",
      ),
      QuizOptionModel(
        id: "quiz_165_option_1",
        text: "Sejarah, karena fokusnya bukan pada kuliner",
      ),
      QuizOptionModel(
        id: "quiz_165_option_2",
        text: "Budaya, karena lebih cocok untuk tema lain",
      ),
      QuizOptionModel(
        id: "quiz_165_option_3",
        text: "Alam, karena tidak terkait konteks kuliner",
      ),
    ],
    correctOptionId: "quiz_165_option_0",
    correctAnswerIndex: 0,
    correctAnswer: "Kuliner, karena daya tariknya selaras dengan tema itu",
    explanation: "Sate Ratu paling mudah dipahami dalam kategori Kuliner.",
    category: "Kuliner",
    difficulty: "normal",
    destinationId: null,
    destinationSlug: null,
    destinationName: null,
  ),
  QuizQuestionModel(
    id: "quiz_166",
    question:
        "Jika Bakmi Jawa Mbah Gito muncul di aplikasi, tema apa yang paling cocok ditonjolkan?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_166_option_0",
        text: "Sejarah, karena fokusnya bukan pada kuliner",
      ),
      QuizOptionModel(
        id: "quiz_166_option_1",
        text: "Kuliner, karena daya tariknya selaras dengan tema itu",
      ),
      QuizOptionModel(
        id: "quiz_166_option_2",
        text: "Budaya, karena lebih cocok untuk tema lain",
      ),
      QuizOptionModel(
        id: "quiz_166_option_3",
        text: "Alam, karena tidak terkait konteks kuliner",
      ),
    ],
    correctOptionId: "quiz_166_option_1",
    correctAnswerIndex: 1,
    correctAnswer: "Kuliner, karena daya tariknya selaras dengan tema itu",
    explanation:
        "Bakmi Jawa Mbah Gito paling mudah dipahami dalam kategori Kuliner.",
    category: "Kuliner",
    difficulty: "normal",
    destinationId: null,
    destinationSlug: null,
    destinationName: null,
  ),
  QuizQuestionModel(
    id: "quiz_167",
    question:
        "Jika Soto Bathok Mbah Katro muncul di aplikasi, tema apa yang paling cocok ditonjolkan?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_167_option_0",
        text: "Budaya, karena lebih cocok untuk tema lain",
      ),
      QuizOptionModel(
        id: "quiz_167_option_1",
        text: "Sejarah, karena fokusnya bukan pada kuliner",
      ),
      QuizOptionModel(
        id: "quiz_167_option_2",
        text: "Kuliner, karena daya tariknya selaras dengan tema itu",
      ),
      QuizOptionModel(
        id: "quiz_167_option_3",
        text: "Alam, karena tidak terkait konteks kuliner",
      ),
    ],
    correctOptionId: "quiz_167_option_2",
    correctAnswerIndex: 2,
    correctAnswer: "Kuliner, karena daya tariknya selaras dengan tema itu",
    explanation:
        "Soto Bathok Mbah Katro paling mudah dipahami dalam kategori Kuliner.",
    category: "Kuliner",
    difficulty: "normal",
    destinationId: null,
    destinationSlug: null,
    destinationName: null,
  ),
  QuizQuestionModel(
    id: "quiz_168",
    question:
        "Jika Candi Prambanan muncul di aplikasi, tema apa yang paling cocok ditonjolkan?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_168_option_0",
        text: "Kuliner, karena fokusnya bukan pada sejarah",
      ),
      QuizOptionModel(
        id: "quiz_168_option_1",
        text: "Sejarah, karena daya tariknya selaras dengan tema itu",
      ),
      QuizOptionModel(
        id: "quiz_168_option_2",
        text: "Budaya, karena lebih cocok untuk tema lain",
      ),
      QuizOptionModel(
        id: "quiz_168_option_3",
        text: "Alam, karena tidak terkait konteks sejarah",
      ),
    ],
    correctOptionId: "quiz_168_option_1",
    correctAnswerIndex: 1,
    correctAnswer: "Sejarah, karena daya tariknya selaras dengan tema itu",
    explanation:
        "Candi Prambanan paling mudah dipahami dalam kategori Sejarah.",
    category: "Sejarah",
    difficulty: "normal",
    destinationId: "candi-prambanan",
    destinationSlug: "candi-prambanan",
    destinationName: "Candi Prambanan",
  ),
  QuizQuestionModel(
    id: "quiz_169",
    question:
        "Jika Ratu Boko muncul di aplikasi, tema apa yang paling cocok ditonjolkan?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_169_option_0",
        text: "Budaya, karena lebih cocok untuk tema lain",
      ),
      QuizOptionModel(
        id: "quiz_169_option_1",
        text: "Kuliner, karena fokusnya bukan pada sejarah",
      ),
      QuizOptionModel(
        id: "quiz_169_option_2",
        text: "Sejarah, karena daya tariknya selaras dengan tema itu",
      ),
      QuizOptionModel(
        id: "quiz_169_option_3",
        text: "Alam, karena tidak terkait konteks sejarah",
      ),
    ],
    correctOptionId: "quiz_169_option_2",
    correctAnswerIndex: 2,
    correctAnswer: "Sejarah, karena daya tariknya selaras dengan tema itu",
    explanation: "Ratu Boko paling mudah dipahami dalam kategori Sejarah.",
    category: "Sejarah",
    difficulty: "normal",
    destinationId: "ratu-boko",
    destinationSlug: "ratu-boko",
    destinationName: "Ratu Boko",
  ),
  QuizQuestionModel(
    id: "quiz_170",
    question:
        "Jika Candi Sambisari muncul di aplikasi, tema apa yang paling cocok ditonjolkan?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_170_option_0",
        text: "Alam, karena tidak terkait konteks sejarah",
      ),
      QuizOptionModel(
        id: "quiz_170_option_1",
        text: "Kuliner, karena fokusnya bukan pada sejarah",
      ),
      QuizOptionModel(
        id: "quiz_170_option_2",
        text: "Budaya, karena lebih cocok untuk tema lain",
      ),
      QuizOptionModel(
        id: "quiz_170_option_3",
        text: "Sejarah, karena daya tariknya selaras dengan tema itu",
      ),
    ],
    correctOptionId: "quiz_170_option_3",
    correctAnswerIndex: 3,
    correctAnswer: "Sejarah, karena daya tariknya selaras dengan tema itu",
    explanation:
        "Candi Sambisari paling mudah dipahami dalam kategori Sejarah.",
    category: "Sejarah",
    difficulty: "normal",
    destinationId: null,
    destinationSlug: null,
    destinationName: null,
  ),
  QuizQuestionModel(
    id: "quiz_171",
    question:
        "Jika Vredeburg muncul di aplikasi, tema apa yang paling cocok ditonjolkan?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_171_option_0",
        text: "Sejarah, karena daya tariknya selaras dengan tema itu",
      ),
      QuizOptionModel(
        id: "quiz_171_option_1",
        text: "Kuliner, karena fokusnya bukan pada sejarah",
      ),
      QuizOptionModel(
        id: "quiz_171_option_2",
        text: "Budaya, karena lebih cocok untuk tema lain",
      ),
      QuizOptionModel(
        id: "quiz_171_option_3",
        text: "Alam, karena tidak terkait konteks sejarah",
      ),
    ],
    correctOptionId: "quiz_171_option_0",
    correctAnswerIndex: 0,
    correctAnswer: "Sejarah, karena daya tariknya selaras dengan tema itu",
    explanation: "Vredeburg paling mudah dipahami dalam kategori Sejarah.",
    category: "Sejarah",
    difficulty: "normal",
    destinationId: "museum-benteng-vredeburg",
    destinationSlug: "museum-benteng-vredeburg",
    destinationName: "Museum Benteng Vredeburg",
  ),
  QuizQuestionModel(
    id: "quiz_172",
    question:
        "Jika Kotagede muncul di aplikasi, tema apa yang paling cocok ditonjolkan?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_172_option_0",
        text: "Kuliner, karena fokusnya bukan pada sejarah",
      ),
      QuizOptionModel(
        id: "quiz_172_option_1",
        text: "Sejarah, karena daya tariknya selaras dengan tema itu",
      ),
      QuizOptionModel(
        id: "quiz_172_option_2",
        text: "Budaya, karena lebih cocok untuk tema lain",
      ),
      QuizOptionModel(
        id: "quiz_172_option_3",
        text: "Alam, karena tidak terkait konteks sejarah",
      ),
    ],
    correctOptionId: "quiz_172_option_1",
    correctAnswerIndex: 1,
    correctAnswer: "Sejarah, karena daya tariknya selaras dengan tema itu",
    explanation: "Kotagede paling mudah dipahami dalam kategori Sejarah.",
    category: "Sejarah",
    difficulty: "normal",
    destinationId: "kotagede",
    destinationSlug: "kotagede",
    destinationName: "Kotagede",
  ),
  QuizQuestionModel(
    id: "quiz_173",
    question:
        "Jika Gedung Agung muncul di aplikasi, tema apa yang paling cocok ditonjolkan?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_173_option_0",
        text: "Budaya, karena lebih cocok untuk tema lain",
      ),
      QuizOptionModel(
        id: "quiz_173_option_1",
        text: "Kuliner, karena fokusnya bukan pada sejarah",
      ),
      QuizOptionModel(
        id: "quiz_173_option_2",
        text: "Sejarah, karena daya tariknya selaras dengan tema itu",
      ),
      QuizOptionModel(
        id: "quiz_173_option_3",
        text: "Alam, karena tidak terkait konteks sejarah",
      ),
    ],
    correctOptionId: "quiz_173_option_2",
    correctAnswerIndex: 2,
    correctAnswer: "Sejarah, karena daya tariknya selaras dengan tema itu",
    explanation: "Gedung Agung paling mudah dipahami dalam kategori Sejarah.",
    category: "Sejarah",
    difficulty: "normal",
    destinationId: "gedung-agung-yogyakarta",
    destinationSlug: "gedung-agung-yogyakarta",
    destinationName: "Gedung Agung Yogyakarta",
  ),
  QuizQuestionModel(
    id: "quiz_174",
    question:
        "Jika Taman Sari muncul di aplikasi, tema apa yang paling cocok ditonjolkan?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_174_option_0",
        text: "Alam, karena tidak terkait konteks sejarah",
      ),
      QuizOptionModel(
        id: "quiz_174_option_1",
        text: "Kuliner, karena fokusnya bukan pada sejarah",
      ),
      QuizOptionModel(
        id: "quiz_174_option_2",
        text: "Budaya, karena lebih cocok untuk tema lain",
      ),
      QuizOptionModel(
        id: "quiz_174_option_3",
        text: "Sejarah, karena daya tariknya selaras dengan tema itu",
      ),
    ],
    correctOptionId: "quiz_174_option_3",
    correctAnswerIndex: 3,
    correctAnswer: "Sejarah, karena daya tariknya selaras dengan tema itu",
    explanation: "Taman Sari paling mudah dipahami dalam kategori Sejarah.",
    category: "Sejarah",
    difficulty: "normal",
    destinationId: "taman-sari",
    destinationSlug: "taman-sari",
    destinationName: "Taman Sari",
  ),
  QuizQuestionModel(
    id: "quiz_175",
    question:
        "Jika Keraton Yogyakarta muncul di aplikasi, tema apa yang paling cocok ditonjolkan?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_175_option_0",
        text: "Sejarah, karena lebih cocok untuk tema lain",
      ),
      QuizOptionModel(
        id: "quiz_175_option_1",
        text: "Kuliner, karena fokusnya bukan pada budaya",
      ),
      QuizOptionModel(
        id: "quiz_175_option_2",
        text: "Budaya, karena daya tariknya selaras dengan tema itu",
      ),
      QuizOptionModel(
        id: "quiz_175_option_3",
        text: "Alam, karena tidak terkait konteks budaya",
      ),
    ],
    correctOptionId: "quiz_175_option_2",
    correctAnswerIndex: 2,
    correctAnswer: "Budaya, karena daya tariknya selaras dengan tema itu",
    explanation:
        "Keraton Yogyakarta paling mudah dipahami dalam kategori Budaya.",
    category: "Budaya",
    difficulty: "normal",
    destinationId: "keraton-yogyakarta",
    destinationSlug: "keraton-yogyakarta",
    destinationName: "Keraton Yogyakarta",
  ),
  QuizQuestionModel(
    id: "quiz_176",
    question:
        "Jika Sonobudoyo muncul di aplikasi, tema apa yang paling cocok ditonjolkan?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_176_option_0",
        text: "Alam, karena tidak terkait konteks budaya",
      ),
      QuizOptionModel(
        id: "quiz_176_option_1",
        text: "Kuliner, karena fokusnya bukan pada budaya",
      ),
      QuizOptionModel(
        id: "quiz_176_option_2",
        text: "Sejarah, karena lebih cocok untuk tema lain",
      ),
      QuizOptionModel(
        id: "quiz_176_option_3",
        text: "Budaya, karena daya tariknya selaras dengan tema itu",
      ),
    ],
    correctOptionId: "quiz_176_option_3",
    correctAnswerIndex: 3,
    correctAnswer: "Budaya, karena daya tariknya selaras dengan tema itu",
    explanation: "Sonobudoyo paling mudah dipahami dalam kategori Budaya.",
    category: "Budaya",
    difficulty: "normal",
    destinationId: "museum-sonobudoyo",
    destinationSlug: "museum-sonobudoyo",
    destinationName: "Museum Sonobudoyo",
  ),
  QuizQuestionModel(
    id: "quiz_177",
    question:
        "Jika Ullen Sentalu muncul di aplikasi, tema apa yang paling cocok ditonjolkan?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_177_option_0",
        text: "Budaya, karena daya tariknya selaras dengan tema itu",
      ),
      QuizOptionModel(
        id: "quiz_177_option_1",
        text: "Kuliner, karena fokusnya bukan pada budaya",
      ),
      QuizOptionModel(
        id: "quiz_177_option_2",
        text: "Sejarah, karena lebih cocok untuk tema lain",
      ),
      QuizOptionModel(
        id: "quiz_177_option_3",
        text: "Alam, karena tidak terkait konteks budaya",
      ),
    ],
    correctOptionId: "quiz_177_option_0",
    correctAnswerIndex: 0,
    correctAnswer: "Budaya, karena daya tariknya selaras dengan tema itu",
    explanation: "Ullen Sentalu paling mudah dipahami dalam kategori Budaya.",
    category: "Budaya",
    difficulty: "normal",
    destinationId: "museum-ullen-sentalu",
    destinationSlug: "museum-ullen-sentalu",
    destinationName: "Museum Ullen Sentalu",
  ),
  QuizQuestionModel(
    id: "quiz_178",
    question:
        "Jika Kauman muncul di aplikasi, tema apa yang paling cocok ditonjolkan?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_178_option_0",
        text: "Kuliner, karena fokusnya bukan pada budaya",
      ),
      QuizOptionModel(
        id: "quiz_178_option_1",
        text: "Budaya, karena daya tariknya selaras dengan tema itu",
      ),
      QuizOptionModel(
        id: "quiz_178_option_2",
        text: "Sejarah, karena lebih cocok untuk tema lain",
      ),
      QuizOptionModel(
        id: "quiz_178_option_3",
        text: "Alam, karena tidak terkait konteks budaya",
      ),
    ],
    correctOptionId: "quiz_178_option_1",
    correctAnswerIndex: 1,
    correctAnswer: "Budaya, karena daya tariknya selaras dengan tema itu",
    explanation: "Kauman paling mudah dipahami dalam kategori Budaya.",
    category: "Budaya",
    difficulty: "normal",
    destinationId: "masjid-gedhe-kauman",
    destinationSlug: "masjid-gedhe-kauman",
    destinationName: "Masjid Gedhe Kauman",
  ),
  QuizQuestionModel(
    id: "quiz_179",
    question:
        "Jika Tembi muncul di aplikasi, tema apa yang paling cocok ditonjolkan?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_179_option_0",
        text: "Sejarah, karena lebih cocok untuk tema lain",
      ),
      QuizOptionModel(
        id: "quiz_179_option_1",
        text: "Kuliner, karena fokusnya bukan pada budaya",
      ),
      QuizOptionModel(
        id: "quiz_179_option_2",
        text: "Budaya, karena daya tariknya selaras dengan tema itu",
      ),
      QuizOptionModel(
        id: "quiz_179_option_3",
        text: "Alam, karena tidak terkait konteks budaya",
      ),
    ],
    correctOptionId: "quiz_179_option_2",
    correctAnswerIndex: 2,
    correctAnswer: "Budaya, karena daya tariknya selaras dengan tema itu",
    explanation: "Tembi paling mudah dipahami dalam kategori Budaya.",
    category: "Budaya",
    difficulty: "normal",
    destinationId: "desa-wisata-tembi",
    destinationSlug: "desa-wisata-tembi",
    destinationName: "Desa Wisata Tembi",
  ),
  QuizQuestionModel(
    id: "quiz_180",
    question:
        "Jika Pentingsari muncul di aplikasi, tema apa yang paling cocok ditonjolkan?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_180_option_0",
        text: "Alam, karena tidak terkait konteks budaya",
      ),
      QuizOptionModel(
        id: "quiz_180_option_1",
        text: "Kuliner, karena fokusnya bukan pada budaya",
      ),
      QuizOptionModel(
        id: "quiz_180_option_2",
        text: "Sejarah, karena lebih cocok untuk tema lain",
      ),
      QuizOptionModel(
        id: "quiz_180_option_3",
        text: "Budaya, karena daya tariknya selaras dengan tema itu",
      ),
    ],
    correctOptionId: "quiz_180_option_3",
    correctAnswerIndex: 3,
    correctAnswer: "Budaya, karena daya tariknya selaras dengan tema itu",
    explanation: "Pentingsari paling mudah dipahami dalam kategori Budaya.",
    category: "Budaya",
    difficulty: "normal",
    destinationId: "desa-wisata-pentingsari",
    destinationSlug: "desa-wisata-pentingsari",
    destinationName: "Desa Wisata Pentingsari",
  ),
  QuizQuestionModel(
    id: "quiz_181",
    question:
        "Jika Sekaten muncul di aplikasi, tema apa yang paling cocok ditonjolkan?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_181_option_0",
        text: "Budaya, karena daya tariknya selaras dengan tema itu",
      ),
      QuizOptionModel(
        id: "quiz_181_option_1",
        text: "Kuliner, karena fokusnya bukan pada budaya",
      ),
      QuizOptionModel(
        id: "quiz_181_option_2",
        text: "Sejarah, karena lebih cocok untuk tema lain",
      ),
      QuizOptionModel(
        id: "quiz_181_option_3",
        text: "Alam, karena tidak terkait konteks budaya",
      ),
    ],
    correctOptionId: "quiz_181_option_0",
    correctAnswerIndex: 0,
    correctAnswer: "Budaya, karena daya tariknya selaras dengan tema itu",
    explanation: "Sekaten paling mudah dipahami dalam kategori Budaya.",
    category: "Budaya",
    difficulty: "normal",
    destinationId: null,
    destinationSlug: null,
    destinationName: null,
  ),
  QuizQuestionModel(
    id: "quiz_182",
    question:
        "Jika Parangtritis muncul di aplikasi, tema apa yang paling cocok ditonjolkan?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_182_option_0",
        text: "Budaya, karena tidak terkait konteks alam",
      ),
      QuizOptionModel(
        id: "quiz_182_option_1",
        text: "Kuliner, karena fokusnya bukan pada alam",
      ),
      QuizOptionModel(
        id: "quiz_182_option_2",
        text: "Sejarah, karena lebih cocok untuk tema lain",
      ),
      QuizOptionModel(
        id: "quiz_182_option_3",
        text: "Alam, karena daya tariknya selaras dengan tema itu",
      ),
    ],
    correctOptionId: "quiz_182_option_3",
    correctAnswerIndex: 3,
    correctAnswer: "Alam, karena daya tariknya selaras dengan tema itu",
    explanation: "Parangtritis paling mudah dipahami dalam kategori Alam.",
    category: "Alam",
    difficulty: "normal",
    destinationId: "pantai-parangtritis",
    destinationSlug: "pantai-parangtritis",
    destinationName: "Pantai Parangtritis",
  ),
  QuizQuestionModel(
    id: "quiz_183",
    question:
        "Jika Gumuk Pasir muncul di aplikasi, tema apa yang paling cocok ditonjolkan?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_183_option_0",
        text: "Alam, karena daya tariknya selaras dengan tema itu",
      ),
      QuizOptionModel(
        id: "quiz_183_option_1",
        text: "Kuliner, karena fokusnya bukan pada alam",
      ),
      QuizOptionModel(
        id: "quiz_183_option_2",
        text: "Sejarah, karena lebih cocok untuk tema lain",
      ),
      QuizOptionModel(
        id: "quiz_183_option_3",
        text: "Budaya, karena tidak terkait konteks alam",
      ),
    ],
    correctOptionId: "quiz_183_option_0",
    correctAnswerIndex: 0,
    correctAnswer: "Alam, karena daya tariknya selaras dengan tema itu",
    explanation: "Gumuk Pasir paling mudah dipahami dalam kategori Alam.",
    category: "Alam",
    difficulty: "normal",
    destinationId: "gumuk-pasir-parangkusumo",
    destinationSlug: "gumuk-pasir-parangkusumo",
    destinationName: "Gumuk Pasir Parangkusumo",
  ),
  QuizQuestionModel(
    id: "quiz_184",
    question:
        "Jika Kalibiru muncul di aplikasi, tema apa yang paling cocok ditonjolkan?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_184_option_0",
        text: "Kuliner, karena fokusnya bukan pada alam",
      ),
      QuizOptionModel(
        id: "quiz_184_option_1",
        text: "Alam, karena daya tariknya selaras dengan tema itu",
      ),
      QuizOptionModel(
        id: "quiz_184_option_2",
        text: "Sejarah, karena lebih cocok untuk tema lain",
      ),
      QuizOptionModel(
        id: "quiz_184_option_3",
        text: "Budaya, karena tidak terkait konteks alam",
      ),
    ],
    correctOptionId: "quiz_184_option_1",
    correctAnswerIndex: 1,
    correctAnswer: "Alam, karena daya tariknya selaras dengan tema itu",
    explanation: "Kalibiru paling mudah dipahami dalam kategori Alam.",
    category: "Alam",
    difficulty: "normal",
    destinationId: "kalibiru",
    destinationSlug: "kalibiru",
    destinationName: "Kalibiru",
  ),
  QuizQuestionModel(
    id: "quiz_185",
    question:
        "Jika Hutan Pinus Mangunan muncul di aplikasi, tema apa yang paling cocok ditonjolkan?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_185_option_0",
        text: "Sejarah, karena lebih cocok untuk tema lain",
      ),
      QuizOptionModel(
        id: "quiz_185_option_1",
        text: "Kuliner, karena fokusnya bukan pada alam",
      ),
      QuizOptionModel(
        id: "quiz_185_option_2",
        text: "Alam, karena daya tariknya selaras dengan tema itu",
      ),
      QuizOptionModel(
        id: "quiz_185_option_3",
        text: "Budaya, karena tidak terkait konteks alam",
      ),
    ],
    correctOptionId: "quiz_185_option_2",
    correctAnswerIndex: 2,
    correctAnswer: "Alam, karena daya tariknya selaras dengan tema itu",
    explanation:
        "Hutan Pinus Mangunan paling mudah dipahami dalam kategori Alam.",
    category: "Alam",
    difficulty: "normal",
    destinationId: "hutan-pinus-mangunan",
    destinationSlug: "hutan-pinus-mangunan",
    destinationName: "Hutan Pinus Mangunan",
  ),
  QuizQuestionModel(
    id: "quiz_186",
    question:
        "Jika Bukit Bintang muncul di aplikasi, tema apa yang paling cocok ditonjolkan?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_186_option_0",
        text: "Budaya, karena tidak terkait konteks alam",
      ),
      QuizOptionModel(
        id: "quiz_186_option_1",
        text: "Kuliner, karena fokusnya bukan pada alam",
      ),
      QuizOptionModel(
        id: "quiz_186_option_2",
        text: "Sejarah, karena lebih cocok untuk tema lain",
      ),
      QuizOptionModel(
        id: "quiz_186_option_3",
        text: "Alam, karena daya tariknya selaras dengan tema itu",
      ),
    ],
    correctOptionId: "quiz_186_option_3",
    correctAnswerIndex: 3,
    correctAnswer: "Alam, karena daya tariknya selaras dengan tema itu",
    explanation: "Bukit Bintang paling mudah dipahami dalam kategori Alam.",
    category: "Alam",
    difficulty: "normal",
    destinationId: "bukit-bintang",
    destinationSlug: "bukit-bintang",
    destinationName: "Bukit Bintang",
  ),
  QuizQuestionModel(
    id: "quiz_187",
    question:
        "Jika Tebing Breksi muncul di aplikasi, tema apa yang paling cocok ditonjolkan?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_187_option_0",
        text: "Alam, karena daya tariknya selaras dengan tema itu",
      ),
      QuizOptionModel(
        id: "quiz_187_option_1",
        text: "Kuliner, karena fokusnya bukan pada alam",
      ),
      QuizOptionModel(
        id: "quiz_187_option_2",
        text: "Sejarah, karena lebih cocok untuk tema lain",
      ),
      QuizOptionModel(
        id: "quiz_187_option_3",
        text: "Budaya, karena tidak terkait konteks alam",
      ),
    ],
    correctOptionId: "quiz_187_option_0",
    correctAnswerIndex: 0,
    correctAnswer: "Alam, karena daya tariknya selaras dengan tema itu",
    explanation: "Tebing Breksi paling mudah dipahami dalam kategori Alam.",
    category: "Alam",
    difficulty: "normal",
    destinationId: "tebing-breksi",
    destinationSlug: "tebing-breksi",
    destinationName: "Tebing Breksi",
  ),
  QuizQuestionModel(
    id: "quiz_188",
    question:
        "Jika Candi Ijo muncul di aplikasi, tema apa yang paling cocok ditonjolkan?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_188_option_0",
        text: "Kuliner, karena fokusnya bukan pada alam",
      ),
      QuizOptionModel(
        id: "quiz_188_option_1",
        text: "Alam, karena daya tariknya selaras dengan tema itu",
      ),
      QuizOptionModel(
        id: "quiz_188_option_2",
        text: "Sejarah, karena lebih cocok untuk tema lain",
      ),
      QuizOptionModel(
        id: "quiz_188_option_3",
        text: "Budaya, karena tidak terkait konteks alam",
      ),
    ],
    correctOptionId: "quiz_188_option_1",
    correctAnswerIndex: 1,
    correctAnswer: "Alam, karena daya tariknya selaras dengan tema itu",
    explanation: "Candi Ijo paling mudah dipahami dalam kategori Alam.",
    category: "Alam",
    difficulty: "normal",
    destinationId: null,
    destinationSlug: null,
    destinationName: null,
  ),
  QuizQuestionModel(
    id: "quiz_189",
    question:
        "Jika Museum Affandi muncul di aplikasi, tema apa yang paling cocok ditonjolkan?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_189_option_0",
        text: "Seni, karena daya tariknya selaras dengan tema itu",
      ),
      QuizOptionModel(
        id: "quiz_189_option_1",
        text: "Kuliner, karena fokusnya bukan pada seni",
      ),
      QuizOptionModel(
        id: "quiz_189_option_2",
        text: "Sejarah, karena lebih cocok untuk tema lain",
      ),
      QuizOptionModel(
        id: "quiz_189_option_3",
        text: "Budaya, karena tidak terkait konteks seni",
      ),
    ],
    correctOptionId: "quiz_189_option_0",
    correctAnswerIndex: 0,
    correctAnswer: "Seni, karena daya tariknya selaras dengan tema itu",
    explanation: "Museum Affandi paling mudah dipahami dalam kategori Seni.",
    category: "Seni",
    difficulty: "normal",
    destinationId: "museum-affandi",
    destinationSlug: "museum-affandi",
    destinationName: "Museum Affandi",
  ),
  QuizQuestionModel(
    id: "quiz_190",
    question:
        "Jika Sendratari Ramayana muncul di aplikasi, tema apa yang paling cocok ditonjolkan?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_190_option_0",
        text: "Kuliner, karena fokusnya bukan pada seni",
      ),
      QuizOptionModel(
        id: "quiz_190_option_1",
        text: "Seni, karena daya tariknya selaras dengan tema itu",
      ),
      QuizOptionModel(
        id: "quiz_190_option_2",
        text: "Sejarah, karena lebih cocok untuk tema lain",
      ),
      QuizOptionModel(
        id: "quiz_190_option_3",
        text: "Budaya, karena tidak terkait konteks seni",
      ),
    ],
    correctOptionId: "quiz_190_option_1",
    correctAnswerIndex: 1,
    correctAnswer: "Seni, karena daya tariknya selaras dengan tema itu",
    explanation:
        "Sendratari Ramayana paling mudah dipahami dalam kategori Seni.",
    category: "Seni",
    difficulty: "normal",
    destinationId: "sendratari-ramayana-prambanan",
    destinationSlug: "sendratari-ramayana-prambanan",
    destinationName: "Sendratari Ramayana Prambanan",
  ),
  QuizQuestionModel(
    id: "quiz_191",
    question:
        "Jika Wayang Kulit muncul di aplikasi, tema apa yang paling cocok ditonjolkan?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_191_option_0",
        text: "Sejarah, karena lebih cocok untuk tema lain",
      ),
      QuizOptionModel(
        id: "quiz_191_option_1",
        text: "Kuliner, karena fokusnya bukan pada seni",
      ),
      QuizOptionModel(
        id: "quiz_191_option_2",
        text: "Seni, karena daya tariknya selaras dengan tema itu",
      ),
      QuizOptionModel(
        id: "quiz_191_option_3",
        text: "Budaya, karena tidak terkait konteks seni",
      ),
    ],
    correctOptionId: "quiz_191_option_2",
    correctAnswerIndex: 2,
    correctAnswer: "Seni, karena daya tariknya selaras dengan tema itu",
    explanation: "Wayang Kulit paling mudah dipahami dalam kategori Seni.",
    category: "Seni",
    difficulty: "normal",
    destinationId: null,
    destinationSlug: null,
    destinationName: null,
  ),
  QuizQuestionModel(
    id: "quiz_192",
    question:
        "Jika Gamelan muncul di aplikasi, tema apa yang paling cocok ditonjolkan?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_192_option_0",
        text: "Budaya, karena tidak terkait konteks seni",
      ),
      QuizOptionModel(
        id: "quiz_192_option_1",
        text: "Kuliner, karena fokusnya bukan pada seni",
      ),
      QuizOptionModel(
        id: "quiz_192_option_2",
        text: "Sejarah, karena lebih cocok untuk tema lain",
      ),
      QuizOptionModel(
        id: "quiz_192_option_3",
        text: "Seni, karena daya tariknya selaras dengan tema itu",
      ),
    ],
    correctOptionId: "quiz_192_option_3",
    correctAnswerIndex: 3,
    correctAnswer: "Seni, karena daya tariknya selaras dengan tema itu",
    explanation: "Gamelan paling mudah dipahami dalam kategori Seni.",
    category: "Seni",
    difficulty: "normal",
    destinationId: null,
    destinationSlug: null,
    destinationName: null,
  ),
  QuizQuestionModel(
    id: "quiz_193",
    question:
        "Jika Batik Parang muncul di aplikasi, tema apa yang paling cocok ditonjolkan?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_193_option_0",
        text: "Seni, karena daya tariknya selaras dengan tema itu",
      ),
      QuizOptionModel(
        id: "quiz_193_option_1",
        text: "Kuliner, karena fokusnya bukan pada seni",
      ),
      QuizOptionModel(
        id: "quiz_193_option_2",
        text: "Sejarah, karena lebih cocok untuk tema lain",
      ),
      QuizOptionModel(
        id: "quiz_193_option_3",
        text: "Budaya, karena tidak terkait konteks seni",
      ),
    ],
    correctOptionId: "quiz_193_option_0",
    correctAnswerIndex: 0,
    correctAnswer: "Seni, karena daya tariknya selaras dengan tema itu",
    explanation: "Batik Parang paling mudah dipahami dalam kategori Seni.",
    category: "Seni",
    difficulty: "normal",
    destinationId: null,
    destinationSlug: null,
    destinationName: null,
  ),
  QuizQuestionModel(
    id: "quiz_194",
    question:
        "Jika Kasongan muncul di aplikasi, tema apa yang paling cocok ditonjolkan?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_194_option_0",
        text: "Kuliner, karena fokusnya bukan pada seni",
      ),
      QuizOptionModel(
        id: "quiz_194_option_1",
        text: "Seni, karena daya tariknya selaras dengan tema itu",
      ),
      QuizOptionModel(
        id: "quiz_194_option_2",
        text: "Sejarah, karena lebih cocok untuk tema lain",
      ),
      QuizOptionModel(
        id: "quiz_194_option_3",
        text: "Budaya, karena tidak terkait konteks seni",
      ),
    ],
    correctOptionId: "quiz_194_option_1",
    correctAnswerIndex: 1,
    correctAnswer: "Seni, karena daya tariknya selaras dengan tema itu",
    explanation: "Kasongan paling mudah dipahami dalam kategori Seni.",
    category: "Seni",
    difficulty: "normal",
    destinationId: "desa-wisata-kasongan",
    destinationSlug: "desa-wisata-kasongan",
    destinationName: "Desa Wisata Kasongan",
  ),
  QuizQuestionModel(
    id: "quiz_195",
    question:
        "Jika Krebet muncul di aplikasi, tema apa yang paling cocok ditonjolkan?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_195_option_0",
        text: "Sejarah, karena lebih cocok untuk tema lain",
      ),
      QuizOptionModel(
        id: "quiz_195_option_1",
        text: "Kuliner, karena fokusnya bukan pada seni",
      ),
      QuizOptionModel(
        id: "quiz_195_option_2",
        text: "Seni, karena daya tariknya selaras dengan tema itu",
      ),
      QuizOptionModel(
        id: "quiz_195_option_3",
        text: "Budaya, karena tidak terkait konteks seni",
      ),
    ],
    correctOptionId: "quiz_195_option_2",
    correctAnswerIndex: 2,
    correctAnswer: "Seni, karena daya tariknya selaras dengan tema itu",
    explanation: "Krebet paling mudah dipahami dalam kategori Seni.",
    category: "Seni",
    difficulty: "normal",
    destinationId: "desa-wisata-krebet",
    destinationSlug: "desa-wisata-krebet",
    destinationName: "Desa Wisata Krebet",
  ),
  QuizQuestionModel(
    id: "quiz_196",
    question:
        "Apa simpulan paling tepat tentang Keraton Yogyakarta dalam konteks wisata Jogja?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_196_option_0",
        text: "Keraton Yogyakarta lebih tepat disebut area industri",
      ),
      QuizOptionModel(
        id: "quiz_196_option_1",
        text: "Keraton Yogyakarta terkait kuat dengan tema Budaya",
      ),
      QuizOptionModel(
        id: "quiz_196_option_2",
        text: "Keraton Yogyakarta biasanya menjadi pelabuhan utama",
      ),
      QuizOptionModel(
        id: "quiz_196_option_3",
        text: "Keraton Yogyakarta dikenal sebagai pusat tambang",
      ),
    ],
    correctOptionId: "quiz_196_option_1",
    correctAnswerIndex: 1,
    correctAnswer: "Keraton Yogyakarta terkait kuat dengan tema Budaya",
    explanation:
        "Keraton Yogyakarta menjadi pusat budaya dan tradisi Kesultanan.",
    category: "Budaya",
    difficulty: "normal",
    destinationId: "keraton-yogyakarta",
    destinationSlug: "keraton-yogyakarta",
    destinationName: "Keraton Yogyakarta",
  ),
  QuizQuestionModel(
    id: "quiz_197",
    question:
        "Apa simpulan paling tepat tentang Taman Sari dalam konteks wisata Jogja?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_197_option_0",
        text: "Taman Sari biasanya menjadi pelabuhan utama",
      ),
      QuizOptionModel(
        id: "quiz_197_option_1",
        text: "Taman Sari lebih tepat disebut area industri",
      ),
      QuizOptionModel(
        id: "quiz_197_option_2",
        text: "Taman Sari terkait kuat dengan tema Sejarah",
      ),
      QuizOptionModel(
        id: "quiz_197_option_3",
        text: "Taman Sari dikenal sebagai pusat tambang",
      ),
    ],
    correctOptionId: "quiz_197_option_2",
    correctAnswerIndex: 2,
    correctAnswer: "Taman Sari terkait kuat dengan tema Sejarah",
    explanation:
        "Taman Sari berkaitan dengan kompleks istirahat dan pertahanan Keraton.",
    category: "Sejarah",
    difficulty: "normal",
    destinationId: "taman-sari",
    destinationSlug: "taman-sari",
    destinationName: "Taman Sari",
  ),
  QuizQuestionModel(
    id: "quiz_198",
    question:
        "Apa simpulan paling tepat tentang Malioboro dalam konteks wisata Jogja?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_198_option_0",
        text: "Malioboro dikenal sebagai pusat tambang",
      ),
      QuizOptionModel(
        id: "quiz_198_option_1",
        text: "Malioboro lebih tepat disebut area industri",
      ),
      QuizOptionModel(
        id: "quiz_198_option_2",
        text: "Malioboro biasanya menjadi pelabuhan utama",
      ),
      QuizOptionModel(
        id: "quiz_198_option_3",
        text: "Malioboro terkait kuat dengan tema Ikonik",
      ),
    ],
    correctOptionId: "quiz_198_option_3",
    correctAnswerIndex: 3,
    correctAnswer: "Malioboro terkait kuat dengan tema Ikonik",
    explanation: "Malioboro dikenal sebagai koridor wisata kota yang ikonik.",
    category: "Ikonik",
    difficulty: "normal",
    destinationId: "malioboro",
    destinationSlug: "malioboro",
    destinationName: "Malioboro",
  ),
  QuizQuestionModel(
    id: "quiz_199",
    question:
        "Apa simpulan paling tepat tentang Tugu Yogyakarta dalam konteks wisata Jogja?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_199_option_0",
        text: "Tugu Yogyakarta terkait kuat dengan tema Ikonik",
      ),
      QuizOptionModel(
        id: "quiz_199_option_1",
        text: "Tugu Yogyakarta lebih tepat disebut area industri",
      ),
      QuizOptionModel(
        id: "quiz_199_option_2",
        text: "Tugu Yogyakarta biasanya menjadi pelabuhan utama",
      ),
      QuizOptionModel(
        id: "quiz_199_option_3",
        text: "Tugu Yogyakarta dikenal sebagai pusat tambang",
      ),
    ],
    correctOptionId: "quiz_199_option_0",
    correctAnswerIndex: 0,
    correctAnswer: "Tugu Yogyakarta terkait kuat dengan tema Ikonik",
    explanation: "Tugu Yogyakarta berkaitan dengan filosofi tata ruang Jogja.",
    category: "Ikonik",
    difficulty: "normal",
    destinationId: "tugu-yogyakarta",
    destinationSlug: "tugu-yogyakarta",
    destinationName: "Tugu Yogyakarta",
  ),
  QuizQuestionModel(
    id: "quiz_200",
    question:
        "Apa simpulan paling tepat tentang Kotagede dalam konteks wisata Jogja?",
    options: <QuizOptionModel>[
      QuizOptionModel(
        id: "quiz_200_option_0",
        text: "Kotagede lebih tepat disebut area industri",
      ),
      QuizOptionModel(
        id: "quiz_200_option_1",
        text: "Kotagede terkait kuat dengan tema Sejarah",
      ),
      QuizOptionModel(
        id: "quiz_200_option_2",
        text: "Kotagede biasanya menjadi pelabuhan utama",
      ),
      QuizOptionModel(
        id: "quiz_200_option_3",
        text: "Kotagede dikenal sebagai pusat tambang",
      ),
    ],
    correctOptionId: "quiz_200_option_1",
    correctAnswerIndex: 1,
    correctAnswer: "Kotagede terkait kuat dengan tema Sejarah",
    explanation: "Kotagede dikenal sebagai kawasan Mataram Islam dan perak.",
    category: "Sejarah",
    difficulty: "normal",
    destinationId: "kotagede",
    destinationSlug: "kotagede",
    destinationName: "Kotagede",
  ),
];
