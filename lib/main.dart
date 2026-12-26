<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>القرآن الكريم - المنشاوي مجود</title>
    <link href="https://fonts.googleapis.com/css2?family=Amiri:wght@400;700&family=Tajawal:wght@400;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #0f4c3a;
            --primary-light: #1a7a5e;
            --gold: #d4af37;
            --bg: #f4f7f5;
            --card-bg: #ffffff;
            --text: #1f2937;
        }

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: 'Tajawal', sans-serif;
        }

        body {
            background-color: var(--bg);
            color: var(--text);
            padding-bottom: 110px; /* مساحة للمشغل السفلي */
        }

        /* الهيدر */
        header {
            background: linear-gradient(135deg, var(--primary), var(--primary-light));
            color: white;
            text-align: center;
            padding: 25px 15px 20px;
            border-bottom: 4px solid var(--gold);
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            position: sticky;
            top: 0;
            z-index: 10;
        }

        header h1 {
            font-family: 'Amiri', serif;
            font-size: 28px;
            margin-bottom: 5px;
            color: #fff;
        }

        header p {
            font-size: 14px;
            color: #e2e8f0;
            margin-bottom: 15px;
        }

        /* شريط البحث */
        .search-box {
            max-width: 500px;
            margin: 0 auto;
        }

        .search-box input {
            width: 100%;
            padding: 12px 15px;
            border-radius: 25px;
            border: 2px solid var(--gold);
            outline: none;
            font-size: 15px;
            text-align: center;
            background: rgba(255, 255, 255, 0.95);
        }

        /* قائمة السور */
        .surah-list {
            max-width: 600px;
            margin: 15px auto;
            padding: 0 15px;
            display: grid;
            grid-template-columns: 1fr;
            gap: 10px;
        }

        .surah-card {
            background: var(--card-bg);
            border-radius: 12px;
            padding: 15px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            box-shadow: 0 2px 5px rgba(0,0,0,0.05);
            cursor: pointer;
            transition: transform 0.2s, border-color 0.2s;
            border-right: 4px solid transparent;
        }

        .surah-card:active {
            transform: scale(0.98);
        }

        .surah-card.active {
            border-right: 4px solid var(--gold);
            background-color: #eef6f3;
        }

        .surah-info {
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .surah-number {
            background: var(--primary);
            color: var(--gold);
            width: 38px;
            height: 38px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
            font-size: 14px;
            border: 1px solid var(--gold);
        }

        .surah-name {
            font-family: 'Amiri', serif;
            font-size: 22px;
            font-weight: bold;
            color: var(--primary);
        }

        .play-icon {
            color: var(--primary);
            font-size: 14px;
            font-weight: bold;
            background: #e6f2ee;
            padding: 6px 12px;
            border-radius: 20px;
        }

        /* المشغل السفلي الثابت */
        .player-bar {
            position: fixed;
            bottom: 0;
            left: 0;
            right: 0;
            background: var(--primary);
            color: white;
            padding: 12px 15px;
            border-top: 3px solid var(--gold);
            box-shadow: 0 -4px 15px rgba(0,0,0,0.2);
            z-index: 100;
        }

        .player-content {
            max-width: 600px;
            margin: 0 auto;
            text-align: center;
        }

        .now-playing {
            font-family: 'Amiri', serif;
            font-size: 18px;
            color: var(--gold);
            margin-bottom: 8px;
        }

        audio {
            width: 100%;
            height: 40px;
            outline: none;
            border-radius: 20px;
        }
    </style>
</head>
<body>

    <header>
        <h1>القرآن الكريم</h1>
        <p>بصوت القارئ الشيخ محمد صديق المنشاوي (المصحف المجود)</p>
        <div class="search-box">
            <input type="text" id="searchInput" placeholder="ابحث عن اسم السورة... (مثال: الكهف، البقرة)">
        </div>
    </header>

    <div class="surah-list" id="surahList">
        <!-- سيتم توليد السور هنا تلقائياً -->
    </div>

    <div class="player-bar">
        <div class="player-content">
            <div class="now-playing" id="nowPlaying">اختر سورة لبدء الاستماع</div>
            <audio id="audioPlayer" controls controlsList="nodownload">
                متصفحك لا يدعم مشغل الصوت.
            </audio>
        </div>
    </div>

    <script>
        // سيرفر الصوت الخاص بالشيخ محمد صديق المنشاوي (مجود)
        const baseUrl = "https://server10.mp3quran.net/minsh/Almusshaf-Al-Mojawwad/";

        // قائمة السور الـ 114
        const surahs = [
            "الفاتحة", "البقرة", "آل عمران", "النساء", "المائدة", "الأنعام", "الأعراف", "الأنفال", "التوبة", "يونس",
            "هود", "يوسف", "الرعد", "إبراهيم", "الحجر", "النحل", "الإسراء", "الكهف", "مريم", "طه",
            "الأنبياء", "الحج", "المؤمنون", "النور", "الفرقان", "الشعراء", "النمل", "القصص", "العنكبوت", "الروم",
            "لقمان", "السجدة", "الأحزاب", "سبأ", "فاطر", "يس", "الصافات", "ص", "الزمر", "غافر",
            "فصلت", "الشورى", "الزخرف", "الدخان", "الجاثية", "الأحقاف", "محمد", "الفتح", "الحجرات", "ق",
            "الذاريات", "الطور", "النجم", "القمر", "الرحمن", "الواقعة", "الحديد", "المجادلة", "الحشر", "الممتحنة",
            "الصف", "الجمعة", "المنافقون", "التغابن", "الطلاق", "التحريم", "الملك", "القلم", "الحاقة", "المعارج",
            "نوح", "الجن", "المزمل", "المدثر", "القيامة", "الإنسان", "المرسلات", "النبأ", "النازعات", "عبس",
            "التكوير", "الانفطار", "المطففين", "الانشقاق", "البروج", "الطارق", "الأعلى", "الغاشية", "الفجر", "البلد",
            "الشمس", "الليل", "الضحى", "الشرح", "التين", "العلق", "القدر", "البينة", "الزلزلة", "العاديات",
            "القارعة", "التكاثر", "العصر", "الهمزة", "الفيل", "قريش", "الماعون", "الكوثر", "الكافرون", "النصر",
            "المسد", "الإخلاص", "الفلق", "الناس"
        ];

        const surahListEl = document.getElementById('surahList');
        const audioPlayer = document.getElementById('audioPlayer');
        const nowPlayingEl = document.getElementById('nowPlaying');
        const searchInput = document.getElementById('searchInput');

        // دالة لتنسيق رقم السورة ليصبح 3 خانات (001, 002, ... 114)
        function formatNumber(num) {
            return num.toString().padStart(3, '0');
        }

        // دالة عرض السور
        function renderSurahs(filter = "") {
            surahListEl.innerHTML = "";
            surahs.forEach((name, index) => {
                if (name.includes(filter)) {
                    const num = index + 1;
                    const card = document.createElement('div');
                    card.className = 'surah-card';
                    card.id = `surah-${num}`;
                    card.innerHTML = `
                        <div class="surah-info">
                            <div class="surah-number">${num}</div>
                            <div class="surah-name">سورة ${name}</div>
                        </div>
                        <div class="play-icon">استماع ▶</div>
                    `;
                    card.addEventListener('click', () => playSurah(num, name));
                    surahListEl.appendChild(card);
                }
            });
        }

        // دالة تشغيل السورة
        function playSurah(num, name) {
            // إزالة التحديد من جميع الكروت
            document.querySelectorAll('.surah-card').forEach(c => c.classList.remove('active'));
            // تحديد الكارت الحالي
            const activeCard = document.getElementById(`surah-${num}`);
            if (activeCard) activeCard.classList.add('active');

            const audioUrl = `${baseUrl}${formatNumber(num)}.mp3`;
            audioPlayer.src = audioUrl;
            audioPlayer.play();
            nowPlayingEl.textContent = `جاري تشغيل: سورة ${name} - المنشاوي مجود`;
        }

        // البحث الفوري
        searchInput.addEventListener('input', (e) => {
            renderSurahs(e.target.value.trim());
        });

        // تشغيل الدالة عند فتح الصفحة
        renderSurahs();
    </script>
</body>
</html>
