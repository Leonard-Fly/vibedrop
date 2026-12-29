// VibeDrop 多语言支持
// 以中文原文为 key；数组顺序对应 LANGS 中除中文外的 9 种语言。新增界面文案时在 UI 中补一行即可，缺失时回退显示中文。
(function () {
  const LANGS = [
    ['zh', '中文', 'zh-CN'],
    ['en', 'English', 'en'],
    ['ja', '日本語', 'ja'],
    ['ko', '한국어', 'ko'],
    ['es', 'Español', 'es'],
    ['pt', 'Português', 'pt-BR'],
    ['fr', 'Français', 'fr'],
    ['de', 'Deutsch', 'de'],
    ['it', 'Italiano', 'it'],
    ['ru', 'Русский', 'ru']
  ];
  const STORAGE_KEY = 'vibedrop_lang_v1';

  // key: [en, ja, ko, es, pt, fr, de, it, ru]
  const UI = {
    // 页面信息
    "VibeDrop 灵感集市 (vibe.recodot.app) — Vibe Coding 应用与独立游戏发现及宣发平台": ["VibeDrop — Discover and launch vibe-coded apps and indie games", "VibeDrop — バイブコーディング製アプリとインディーゲームの発見・公開プラットフォーム", "VibeDrop — 바이브 코딩 앱과 인디 게임을 발견하고 알리는 플랫폼", "VibeDrop — Descubre y lanza apps y juegos indie creados con vibe coding", "VibeDrop — Descubra e lance apps e jogos indie feitos com vibe coding", "VibeDrop — Découvrez et lancez des apps et jeux indés créés en vibe coding", "VibeDrop — Vibe-Coding-Apps und Indie-Games entdecken und veröffentlichen", "VibeDrop — Scopri e lancia app e giochi indie creati con il vibe coding", "VibeDrop — приложения и инди-игры, созданные вайб-кодингом"],
    "聚合小红书、V2EX、Reddit、X 与 Vibe Jam 的真实 Vibe Coding 应用与独立游戏。标明 AI 工具栈、真实开发故事与上架安全自检，支持创作者免费快速上架。": ["Real vibe-coded apps and indie games from Xiaohongshu, V2EX, Reddit, X and Vibe Jam, with AI tool stacks, build stories and safety self-checks. Free listing for creators.", "小紅書、V2EX、Reddit、X、Vibe Jam から集めた本物のバイブコーディング作品。AI ツール、開発ストーリー、安全セルフチェックを掲載。掲載は無料です。", "샤오홍슈, V2EX, Reddit, X, Vibe Jam에서 모은 실제 바이브 코딩 앱과 인디 게임. AI 도구 스택, 개발 이야기, 보안 자가 점검을 제공하며 등록은 무료입니다.", "Apps y juegos indie reales creados con vibe coding, de Xiaohongshu, V2EX, Reddit, X y Vibe Jam, con sus herramientas de IA, su historia y una autorrevisión de seguridad. Publicación gratuita.", "Apps e jogos indie reais feitos com vibe coding, do Xiaohongshu, V2EX, Reddit, X e Vibe Jam, com ferramentas de IA, histórias de criação e autoverificação de segurança. Publicação gratuita.", "De vraies apps et jeux indés créés en vibe coding, issus de Xiaohongshu, V2EX, Reddit, X et Vibe Jam, avec outils IA, récits de création et autocontrôle de sécurité. Publication gratuite.", "Echte Vibe-Coding-Apps und Indie-Games von Xiaohongshu, V2EX, Reddit, X und Vibe Jam – mit KI-Tools, Entstehungsgeschichten und Sicherheits-Selbstcheck. Kostenlos eintragen.", "Vere app e giochi indie creati con il vibe coding da Xiaohongshu, V2EX, Reddit, X e Vibe Jam, con strumenti IA, storie di sviluppo e autoverifica di sicurezza. Pubblicazione gratuita.", "Реальные приложения и инди-игры на вайб-кодинге из Xiaohongshu, V2EX, Reddit, X и Vibe Jam: ИИ-инструменты, истории разработки и самопроверка безопасности. Публикация бесплатна."],

    // 导航
    "灵感集市": ["Idea Market", "アイデア市場", "아이디어 마켓", "Mercado de ideas", "Mercado de ideias", "Marché d’idées", "Ideenmarkt", "Mercato di idee", "Маркет идей"],
    "Vibe Coding 应用与独立游戏发现平台": ["Discover vibe-coded apps and indie games", "バイブコーディング作品の発見プラットフォーム", "바이브 코딩 앱·인디 게임 발견 플랫폼", "Descubre apps y juegos indie de vibe coding", "Descubra apps e jogos indie de vibe coding", "Découvrez apps et jeux indés en vibe coding", "Vibe-Coding-Apps und Indie-Games entdecken", "Scopri app e giochi indie in vibe coding", "Приложения и инди-игры на вайб-кодинге"],
    "主导航": ["Main navigation", "メインナビゲーション", "주 메뉴", "Navegación principal", "Navegação principal", "Navigation principale", "Hauptnavigation", "Navigazione principale", "Основная навигация"],
    "切换导航菜单": ["Toggle menu", "メニューを開閉", "메뉴 열기/닫기", "Abrir o cerrar menú", "Abrir ou fechar menu", "Ouvrir ou fermer le menu", "Menü ein-/ausblenden", "Apri o chiudi menu", "Открыть или закрыть меню"],
    "选择语言": ["Choose language", "言語を選択", "언어 선택", "Elegir idioma", "Escolher idioma", "Choisir la langue", "Sprache wählen", "Scegli la lingua", "Выбрать язык"],
    "发现广场": ["Explore", "見つける", "둘러보기", "Explorar", "Explorar", "Explorer", "Entdecken", "Esplora", "Обзор"],
    "生态洞察": ["Insights", "分析", "인사이트", "Análisis", "Análises", "Analyses", "Einblicke", "Analisi", "Аналитика"],
    "我的收藏": ["Saved", "保存済み", "저장함", "Guardados", "Salvos", "Favoris", "Gemerkt", "Salvati", "Избранное"],
    "我的收藏 (": ["Saved (", "保存済み (", "저장함 (", "Guardados (", "Salvos (", "Favoris (", "Gemerkt (", "Salvati (", "Избранное ("],
    "免费上架": ["Submit", "無料で掲載", "무료 등록", "Publicar", "Publicar", "Publier", "Eintragen", "Pubblica", "Добавить"],

    // 主题与访问量
    "外观主题": ["Theme", "テーマ", "테마", "Tema", "Tema", "Thème", "Design", "Tema", "Тема"],
    "跟随系统": ["System", "システムに合わせる", "시스템 설정", "Sistema", "Sistema", "Système", "System", "Sistema", "Как в системе"],
    "白天模式": ["Light", "ライト", "라이트", "Claro", "Claro", "Clair", "Hell", "Chiaro", "Светлая"],
    "夜晚模式": ["Dark", "ダーク", "다크", "Oscuro", "Escuro", "Sombre", "Dunkel", "Scuro", "Тёмная"],
    "累计访问 {total} 次 · 今日 {today} 次": ["Visits: {total} total · {today} today", "累計訪問 {total} 回 · 今日 {today} 回", "누적 방문 {total}회 · 오늘 {today}회", "Visitas: {total} en total · {today} hoy", "Visitas: {total} no total · {today} hoje", "Visites : {total} au total · {today} aujourd’hui", "Besuche: {total} insgesamt · {today} heute", "Visite: {total} in totale · {today} oggi", "Посещений: {total} всего · {today} сегодня"],

    // 首屏
    "已收录 2025–2026 中文与海外真实 Vibe Coding 作品 ·": ["Real vibe-coded projects from China and worldwide, 2025–2026 ·", "2025–2026年、中国語圏と海外の本物のバイブコーディング作品を収録 ·", "2025–2026년 중국어권과 해외의 실제 바이브 코딩 작품 수록 ·", "Proyectos reales de vibe coding de China y del mundo, 2025–2026 ·", "Projetos reais de vibe coding da China e do mundo, 2025–2026 ·", "De vrais projets en vibe coding de Chine et du monde, 2025–2026 ·", "Echte Vibe-Coding-Projekte aus China und aller Welt, 2025–2026 ·", "Veri progetti in vibe coding dalla Cina e dal mondo, 2025–2026 ·", "Реальные вайб-кодинг-проекты из Китая и со всего мира, 2025–2026 ·"],
    "本地模式": ["Local mode", "ローカルモード", "로컬 모드", "Modo local", "Modo local", "Mode local", "Lokaler Modus", "Modalità locale", "Локальный режим"],
    "让每一个用 AI 敲出来的 App 和独立游戏，都被真正玩到": ["Every app and indie game built with AI deserves to be played", "AI で生まれたすべてのアプリとインディーゲームを、ちゃんと遊んでもらえるように", "AI로 만든 모든 앱과 인디 게임이 실제로 플레이되도록", "Que cada app y juego indie creado con IA llegue de verdad a sus jugadores", "Para que cada app e jogo indie criado com IA seja jogado de verdade", "Pour que chaque app et jeu indé créé avec l’IA trouve vraiment ses joueurs", "Damit jede mit KI gebaute App und jedes Indie-Game wirklich gespielt wird", "Perché ogni app e gioco indie creato con l’IA venga giocato davvero", "Чтобы в каждое приложение и инди-игру, созданные с ИИ, действительно играли"],
    "聚合小红书、V2EX、Reddit、X 与 Vibe Jam 的真实上线作品。标明真实工具栈、开发耗时与防坑核验，告别小红书禁外链与海外发布漫长排队。": ["Live projects from Xiaohongshu, V2EX, Reddit, X and Vibe Jam, with their real tool stacks, build times and checks. No more banned links or long launch queues.", "小紅書、V2EX、Reddit、X、Vibe Jam で公開中の作品を集約。実際のツール、開発期間、確認結果を明記。外部リンク禁止や長い公開待ちとはお別れです。", "샤오홍슈, V2EX, Reddit, X, Vibe Jam에 실제 출시된 작품을 모았습니다. 도구 스택, 개발 기간, 검증 정보를 표시합니다. 외부 링크 금지와 긴 출시 대기는 이제 그만.", "Proyectos ya publicados de Xiaohongshu, V2EX, Reddit, X y Vibe Jam, con sus herramientas, tiempos de desarrollo y verificaciones reales. Sin enlaces prohibidos ni largas colas de lanzamiento.", "Projetos no ar do Xiaohongshu, V2EX, Reddit, X e Vibe Jam, com ferramentas, tempo de desenvolvimento e verificações reais. Sem links proibidos nem longas filas de lançamento.", "Des projets en ligne issus de Xiaohongshu, V2EX, Reddit, X et Vibe Jam, avec outils, temps de développement et vérifications. Fini les liens interdits et les longues files d’attente.", "Veröffentlichte Projekte von Xiaohongshu, V2EX, Reddit, X und Vibe Jam – mit echten Tools, Entwicklungszeiten und Prüfungen. Schluss mit Linkverboten und langen Launch-Warteschlangen.", "Progetti già online da Xiaohongshu, V2EX, Reddit, X e Vibe Jam, con strumenti, tempi di sviluppo e verifiche reali. Basta link vietati e lunghe code di lancio.", "Запущенные проекты из Xiaohongshu, V2EX, Reddit, X и Vibe Jam с реальными инструментами, сроками разработки и проверками. Без запрета ссылок и долгих очередей на публикацию."],
    "精选作品": ["Projects", "作品", "작품", "Proyectos", "Projetos", "Projets", "Projekte", "Progetti", "Проекты"],
    "独立游戏": ["Indie games", "インディーゲーム", "인디 게임", "Juegos indie", "Jogos indie", "Jeux indés", "Indie-Games", "Giochi indie", "Инди-игры"],
    "效率与应用": ["Apps", "アプリ", "앱", "Apps", "Apps", "Apps", "Apps", "App", "Приложения"],

    // 收藏页
    "我的收藏夹": ["My saved projects", "保存した作品", "내 저장함", "Mis guardados", "Meus salvos", "Mes favoris", "Meine Merkliste", "I miei salvati", "Моё избранное"],
    "你标记想要深度体验或研究技术栈的 Vibe Coding 作品。": ["Vibe-coded projects you want to try or study more closely.", "じっくり試したい、技術を調べたいと印を付けた作品です。", "직접 써보거나 기술 스택을 살펴보려고 표시한 작품입니다.", "Proyectos que quieres probar o estudiar con más detalle.", "Projetos que você quer testar ou estudar melhor.", "Les projets que vous voulez essayer ou étudier de plus près.", "Projekte, die du ausprobieren oder genauer ansehen möchtest.", "Progetti che vuoi provare o studiare meglio.", "Проекты, которые вы хотите попробовать или изучить подробнее."],
    "返回发现广场": ["Back to Explore", "一覧に戻る", "둘러보기로 돌아가기", "Volver a Explorar", "Voltar para Explorar", "Retour à Explorer", "Zurück zu Entdecken", "Torna a Esplora", "Назад к обзору"],

    // 搜索与筛选
    "搜索作品名、玩法、AI 工具栈（如 Cursor、Claude、Three.js）或作者...": ["Search by name, gameplay, AI tool (Cursor, Claude, Three.js) or creator...", "作品名、遊び方、AI ツール（Cursor、Claude、Three.js など）、作者で検索...", "작품명, 플레이 방식, AI 도구(Cursor, Claude, Three.js 등), 제작자 검색...", "Busca por nombre, jugabilidad, herramienta de IA (Cursor, Claude, Three.js) o autor...", "Busque por nome, jogabilidade, ferramenta de IA (Cursor, Claude, Three.js) ou autor...", "Rechercher par nom, gameplay, outil IA (Cursor, Claude, Three.js) ou auteur...", "Suche nach Name, Spielidee, KI-Tool (Cursor, Claude, Three.js) oder Ersteller...", "Cerca per nome, gameplay, strumento IA (Cursor, Claude, Three.js) o autore...", "Поиск по названию, геймплею, ИИ-инструменту (Cursor, Claude, Three.js) или автору..."],
    "清空搜索": ["Clear search", "検索をクリア", "검색어 지우기", "Borrar búsqueda", "Limpar busca", "Effacer la recherche", "Suche löschen", "Cancella ricerca", "Очистить поиск"],
    "全部": ["All", "すべて", "전체", "Todo", "Tudo", "Tout", "Alle", "Tutti", "Все"],
    "应用工具": ["Apps", "アプリ", "앱", "Apps", "Apps", "Apps", "Apps", "App", "Приложения"],
    "全球": ["Worldwide", "全世界", "전 세계", "Todo el mundo", "Mundo todo", "Monde entier", "Weltweit", "Tutto il mondo", "Весь мир"],
    "中文生态": ["Chinese", "中国語圏", "중국어권", "En chino", "Em chinês", "Chinois", "Chinesisch", "Cinesi", "Китайские"],
    "海外精选": ["International", "海外", "해외", "Internacional", "Internacional", "International", "International", "Internazionali", "Зарубежные"],
    "全部分类": ["All categories", "全カテゴリ", "전체 카테고리", "Todas las categorías", "Todas as categorias", "Toutes les catégories", "Alle Kategorien", "Tutte le categorie", "Все категории"],
    "游戏": ["Games", "ゲーム", "게임", "Juegos", "Jogos", "Jeux", "Spiele", "Giochi", "Игры"],
    "创意设计": ["Creative & design", "クリエイティブ", "크리에이티브·디자인", "Creatividad y diseño", "Criação e design", "Création et design", "Kreativ & Design", "Creatività e design", "Творчество и дизайн"],
    "效率工具": ["Productivity", "仕事効率化", "생산성", "Productividad", "Produtividade", "Productivité", "Produktivität", "Produttività", "Продуктивность"],
    "开发与安全": ["Dev & security", "開発・セキュリティ", "개발·보안", "Desarrollo y seguridad", "Dev e segurança", "Dev et sécurité", "Entwicklung & Sicherheit", "Sviluppo e sicurezza", "Разработка и безопасность"],
    "生活与出行": ["Lifestyle & travel", "暮らし・旅行", "생활·여행", "Vida y viajes", "Vida e viagens", "Vie et voyages", "Alltag & Reisen", "Vita e viaggi", "Жизнь и поездки"],
    "AI与学习": ["AI & learning", "AI・学習", "AI·학습", "IA y aprendizaje", "IA e aprendizado", "IA et apprentissage", "KI & Lernen", "IA e apprendimento", "ИИ и обучение"],
    "按AI工具栈筛选": ["Filter by AI tool", "AI ツールで絞り込む", "AI 도구로 필터", "Filtrar por herramienta de IA", "Filtrar por ferramenta de IA", "Filtrer par outil IA", "Nach KI-Tool filtern", "Filtra per strumento IA", "Фильтр по ИИ-инструменту"],
    "全部 AI 工具栈": ["All AI tools", "すべての AI ツール", "모든 AI 도구", "Todas las herramientas de IA", "Todas as ferramentas de IA", "Tous les outils IA", "Alle KI-Tools", "Tutti gli strumenti IA", "Все ИИ-инструменты"],
    "按来源平台筛选": ["Filter by source", "掲載元で絞り込む", "출처로 필터", "Filtrar por origen", "Filtrar por origem", "Filtrer par source", "Nach Quelle filtern", "Filtra per fonte", "Фильтр по источнику"],
    "全部来源社区": ["All sources", "すべての掲載元", "모든 출처", "Todos los orígenes", "Todas as origens", "Toutes les sources", "Alle Quellen", "Tutte le fonti", "Все источники"],
    "小红书": ["Xiaohongshu", "小紅書", "샤오홍슈", "Xiaohongshu", "Xiaohongshu", "Xiaohongshu", "Xiaohongshu", "Xiaohongshu", "Xiaohongshu"],
    "Vibe Jam / 导航站": ["Vibe Jam / directories", "Vibe Jam / ディレクトリ", "Vibe Jam / 디렉터리", "Vibe Jam / directorios", "Vibe Jam / diretórios", "Vibe Jam / annuaires", "Vibe Jam / Verzeichnisse", "Vibe Jam / directory", "Vibe Jam / каталоги"],
    "站长自研 / 自主上架": ["By our founder / self-submitted", "運営者制作 / 自主掲載", "운영자 제작 / 직접 등록", "Del fundador / envío propio", "Do fundador / envio próprio", "Du fondateur / envoi direct", "Vom Betreiber / selbst eingereicht", "Del fondatore / invio diretto", "От основателя / от авторов"],
    "自主上架": ["Self-submitted", "自主掲載", "직접 등록", "Envío propio", "Envio próprio", "Envoi direct", "Selbst eingereicht", "Invio diretto", "От автора"],
    "排序方式": ["Sort by", "並べ替え", "정렬", "Ordenar por", "Ordenar por", "Trier par", "Sortieren nach", "Ordina per", "Сортировка"],
    "精选优先": ["Featured first", "注目順", "추천순", "Destacados primero", "Destaques primeiro", "À la une d’abord", "Empfohlene zuerst", "In evidenza", "Сначала избранные"],
    "热度最高": ["Most upvoted", "人気順", "인기순", "Más votados", "Mais votados", "Les plus votés", "Beliebteste", "Più votati", "Популярные"],
    "最新收录": ["Newest", "新着順", "최신순", "Más recientes", "Mais recentes", "Les plus récents", "Neueste", "Più recenti", "Новые"],
    "重置筛选": ["Reset filters", "絞り込みを解除", "필터 초기화", "Restablecer filtros", "Limpar filtros", "Réinitialiser", "Filter zurücksetzen", "Reimposta filtri", "Сбросить фильтры"],
    "当前展示": ["Showing", "表示中：確認済み作品", "검증된 작품", "Mostrando", "Mostrando", "Affichage :", "Angezeigt:", "Mostrati:", "Показано проверенных проектов:"],
    "款已核验作品": ["verified projects", "件", "개 표시 중", "proyectos verificados", "projetos verificados", "projets vérifiés", "geprüfte Projekte", "progetti verificati", ""],
    "点击卡片查看完整开发故事与直达体验链接": ["Click a card for the full build story and a direct link", "カードをクリックすると開発ストーリーとリンクを表示", "카드를 클릭하면 개발 이야기와 바로가기 링크를 볼 수 있습니다", "Haz clic en una tarjeta para ver su historia y el enlace directo", "Clique em um card para ver a história e o link direto", "Cliquez sur une carte pour lire son histoire et ouvrir le lien", "Karte anklicken für Entstehungsgeschichte und Direktlink", "Clicca una scheda per la storia completa e il link diretto", "Нажмите на карточку, чтобы увидеть историю и ссылку"],

    // 空状态
    "没有找到匹配的作品": ["No matching projects", "該当する作品がありません", "일치하는 작품이 없습니다", "No hay proyectos que coincidan", "Nenhum projeto encontrado", "Aucun projet correspondant", "Keine passenden Projekte", "Nessun progetto trovato", "Ничего не найдено"],
    "试试放宽筛选条件，或者直接免费上架你自己的 Vibe Coding 作品。": ["Try loosening the filters, or submit your own vibe-coded project for free.", "条件をゆるめるか、あなたの作品を無料で掲載してみましょう。", "필터를 완화하거나 직접 만든 작품을 무료로 등록해 보세요.", "Prueba con menos filtros o publica gratis tu propio proyecto.", "Tente usar menos filtros ou publique seu próprio projeto grátis.", "Élargissez les filtres ou publiez gratuitement votre propre projet.", "Lockere die Filter oder trage dein eigenes Projekt kostenlos ein.", "Prova ad allentare i filtri o pubblica gratis il tuo progetto.", "Смягчите фильтры или бесплатно добавьте свой проект."],
    "收藏夹还是空的": ["Nothing saved yet", "保存した作品はまだありません", "아직 저장한 작품이 없습니다", "Aún no has guardado nada", "Nada salvo ainda", "Aucun favori pour l’instant", "Noch nichts gemerkt", "Ancora nessun salvato", "В избранном пока пусто"],
    "在发现广场点击作品卡片上的书签图标，即可将感兴趣的 App 或独立游戏加入收藏。": ["Tap the bookmark icon on any card in Explore to save it here.", "一覧のカードにあるブックマークアイコンを押すと、ここに保存されます。", "둘러보기에서 카드의 북마크 아이콘을 누르면 여기에 저장됩니다.", "Toca el icono de marcador en cualquier tarjeta de Explorar para guardarla aquí.", "Toque no ícone de marcador em qualquer card de Explorar para salvá-lo aqui.", "Touchez l’icône de signet sur une carte dans Explorer pour l’ajouter ici.", "Tippe unter Entdecken auf das Lesezeichen einer Karte, um sie hier zu speichern.", "Tocca l’icona segnalibro su una scheda in Esplora per salvarla qui.", "Нажмите на закладку на карточке в обзоре, чтобы сохранить проект здесь."],
    "清除全部筛选": ["Clear all filters", "すべての条件を解除", "모든 필터 지우기", "Quitar todos los filtros", "Limpar todos os filtros", "Effacer tous les filtres", "Alle Filter löschen", "Rimuovi tutti i filtri", "Сбросить все фильтры"],
    "上架我的作品": ["Submit my project", "作品を掲載する", "내 작품 등록", "Publicar mi proyecto", "Publicar meu projeto", "Publier mon projet", "Mein Projekt eintragen", "Pubblica il mio progetto", "Добавить мой проект"],

    // 洞察页
    "Vibe Coding 作品生态洞察": ["Vibe coding ecosystem insights", "バイブコーディング作品の動向", "바이브 코딩 생태계 인사이트", "Análisis del ecosistema de vibe coding", "Análises do ecossistema de vibe coding", "L’écosystème du vibe coding en chiffres", "Einblicke ins Vibe-Coding-Ökosystem", "Analisi dell’ecosistema vibe coding", "Экосистема вайб-кодинга в цифрах"],
    "基于平台当前已收录的真实项目数据实时统计，帮助你观察最活跃的工具栈与品类分布。": ["Live statistics from the projects listed here, showing the most active tools and categories.", "掲載中の作品データをリアルタイムで集計し、よく使われるツールとカテゴリの分布を示します。", "등록된 작품 데이터를 실시간으로 집계해 가장 활발한 도구와 카테고리를 보여줍니다.", "Estadísticas en vivo de los proyectos publicados: las herramientas y categorías más activas.", "Estatísticas ao vivo dos projetos publicados: as ferramentas e categorias mais ativas.", "Statistiques en direct sur les projets publiés : outils et catégories les plus actifs.", "Live-Statistik der gelisteten Projekte: die aktivsten Tools und Kategorien.", "Statistiche in tempo reale sui progetti pubblicati: strumenti e categorie più attivi.", "Статистика по проектам каталога в реальном времени: самые активные инструменты и категории."],
    "已收录作品分类分布": ["Projects by category", "カテゴリ別の作品数", "카테고리별 작품 수", "Proyectos por categoría", "Projetos por categoria", "Projets par catégorie", "Projekte nach Kategorie", "Progetti per categoria", "Проекты по категориям"],
    "真实项目高频 AI 编程工具栈": ["Most-used AI coding tools", "よく使われる AI コーディングツール", "가장 많이 쓰인 AI 코딩 도구", "Herramientas de programación con IA más usadas", "Ferramentas de programação com IA mais usadas", "Outils de code IA les plus utilisés", "Meistgenutzte KI-Coding-Tools", "Strumenti di programmazione IA più usati", "Самые популярные ИИ-инструменты"],
    "已收录作品数": ["Projects listed", "掲載作品数", "등록 작품 수", "Proyectos publicados", "Projetos publicados", "Projets publiés", "Gelistete Projekte", "Progetti pubblicati", "Проектов в каталоге"],
    "使用项目数": ["Projects using it", "使用作品数", "사용 작품 수", "Proyectos que la usan", "Projetos que usam", "Projets l’utilisant", "Projekte damit", "Progetti che lo usano", "Проектов с инструментом"],
    "Tripo3D / Suno / 音频": ["Tripo3D / Suno / audio", "Tripo3D / Suno / 音声", "Tripo3D / Suno / 오디오", "Tripo3D / Suno / audio", "Tripo3D / Suno / áudio", "Tripo3D / Suno / audio", "Tripo3D / Suno / Audio", "Tripo3D / Suno / audio", "Tripo3D / Suno / аудио"],
    "上架前安全自查（核心护城河）": ["Check security before you launch", "公開前のセキュリティ確認", "출시 전 보안 점검", "Revisa la seguridad antes de lanzar", "Verifique a segurança antes de lançar", "Vérifiez la sécurité avant le lancement", "Sicherheitscheck vor dem Launch", "Controlla la sicurezza prima del lancio", "Проверьте безопасность до запуска"],
    "2026年8月对 30,998 款 Vibe Coding 应用的扫描显示，57% 的 Supabase 后端未正确开启 RLS，每 23 款就有 1 款在前端泄露密钥。上架前请务必用 ShipSafe 等只读扫描器检查前端打包产物。": ["An August 2026 scan of 30,998 vibe-coded apps found that 57% of Supabase backends did not have RLS properly enabled, and 1 in 23 apps leaked keys in the front end. Check your front-end bundle with a read-only scanner such as ShipSafe before launching.", "2026年8月に 30,998 本のバイブコーディングアプリを調べたところ、Supabase バックエンドの 57% で RLS が正しく有効化されておらず、23 本に 1 本がフロントエンドで鍵を漏らしていました。公開前に ShipSafe などの読み取り専用スキャナーでビルド結果を確認しましょう。", "2026년 8월 바이브 코딩 앱 30,998개를 스캔한 결과, Supabase 백엔드의 57%가 RLS를 제대로 켜지 않았고 23개 중 1개는 프런트엔드에서 키를 노출했습니다. 출시 전 ShipSafe 같은 읽기 전용 스캐너로 빌드 결과를 점검하세요.", "Un análisis de agosto de 2026 sobre 30.998 apps de vibe coding reveló que el 57 % de los backends de Supabase no tenía RLS bien activado y que 1 de cada 23 apps filtraba claves en el frontend. Antes de lanzar, revisa tu bundle con un escáner de solo lectura como ShipSafe.", "Uma análise de agosto de 2026 com 30.998 apps de vibe coding mostrou que 57% dos backends Supabase não tinham RLS ativado corretamente e que 1 em cada 23 apps vazava chaves no frontend. Antes de lançar, verifique seu bundle com um scanner somente leitura, como o ShipSafe.", "Une analyse d’août 2026 portant sur 30 998 apps en vibe coding a montré que 57 % des backends Supabase n’avaient pas correctement activé RLS et qu’une app sur 23 exposait des clés côté front-end. Avant le lancement, contrôlez votre bundle avec un scanner en lecture seule comme ShipSafe.", "Ein Scan von 30.998 Vibe-Coding-Apps im August 2026 ergab: Bei 57 % der Supabase-Backends war RLS nicht korrekt aktiviert, und jede 23. App gab im Frontend Schlüssel preis. Prüfe dein Frontend-Bundle vor dem Launch mit einem Nur-Lese-Scanner wie ShipSafe.", "Una scansione di agosto 2026 su 30.998 app in vibe coding ha rilevato che il 57% dei backend Supabase non aveva RLS attivato correttamente e che 1 app su 23 esponeva chiavi nel frontend. Prima del lancio controlla il bundle con uno scanner in sola lettura come ShipSafe.", "Проверка 30 998 вайб-кодинг-приложений в августе 2026 года показала: в 57 % бэкендов Supabase RLS не был включён правильно, а каждое 23-е приложение раскрывало ключи во фронтенде. Перед запуском проверьте сборку сканером в режиме чтения, например ShipSafe."],
    "苹果 / 安卓商店合规提醒": ["App Store and Android compliance", "App Store / Android ストアの注意点", "앱스토어·안드로이드 규정 안내", "Normas de App Store y Android", "Regras da App Store e do Android", "Conformité App Store et Android", "Hinweise zu App Store und Android", "Conformità App Store e Android", "Требования App Store и Android"],
    "苹果 4.2.2 严拒“纯网页套壳导航站”，4.7 条款要求内嵌 HTML5 小游戏必须提供年龄分级与全量合规审查；国内上架安卓/iOS 需完成 App ICP 备案，纯链接发现站无需游戏版号。": ["Apple guideline 4.2.2 rejects directories that are just a wrapped website, and 4.7 requires age ratings and full compliance review for embedded HTML5 games. Listing on Android or iOS in mainland China requires an app ICP filing; link-only discovery sites do not need a game licence.", "Apple のガイドライン 4.2.2 はウェブサイトを包んだだけのリンク集を却下し、4.7 は埋め込み HTML5 ゲームに年齢制限の表示と全面的な審査対応を求めます。中国本土で Android / iOS に公開するにはアプリの ICP 届出が必要ですが、リンクのみの紹介サイトにゲーム版号は不要です。", "Apple 지침 4.2.2는 웹사이트를 감싸기만 한 디렉터리 앱을 거부하고, 4.7은 내장 HTML5 게임에 연령 등급과 전면적인 규정 심사를 요구합니다. 중국 본토에서 Android/iOS에 출시하려면 앱 ICP 등록이 필요하며, 링크만 제공하는 사이트는 게임 허가가 필요 없습니다.", "La norma 4.2.2 de Apple rechaza los directorios que solo envuelven una web, y la 4.7 exige clasificación por edad y revisión completa para los juegos HTML5 integrados. Publicar en Android o iOS en China continental requiere el registro ICP de la app; los sitios que solo enlazan no necesitan licencia de juego.", "A diretriz 4.2.2 da Apple rejeita diretórios que apenas empacotam um site, e a 4.7 exige classificação etária e revisão completa para jogos HTML5 incorporados. Publicar no Android ou iOS na China continental exige registro ICP do app; sites que só têm links não precisam de licença de jogo.", "La règle 4.2.2 d’Apple refuse les annuaires qui ne font qu’emballer un site web, et la 4.7 impose une classification par âge et un examen complet pour les jeux HTML5 intégrés. Publier sur Android ou iOS en Chine continentale exige un enregistrement ICP ; les sites de simples liens n’ont pas besoin de licence de jeu.", "Apples Richtlinie 4.2.2 lehnt Verzeichnisse ab, die nur eine Website verpacken; 4.7 verlangt für eingebettete HTML5-Spiele Altersfreigaben und eine vollständige Prüfung. Für Android/iOS in Festlandchina ist eine ICP-Registrierung der App nötig; reine Linkseiten brauchen keine Spielelizenz.", "La linea guida 4.2.2 di Apple rifiuta le directory che sono solo un sito incapsulato, e la 4.7 richiede classificazione per età e revisione completa per i giochi HTML5 incorporati. Pubblicare su Android o iOS nella Cina continentale richiede la registrazione ICP dell’app; i siti di soli link non necessitano di licenza di gioco.", "Правило Apple 4.2.2 отклоняет каталоги, которые являются лишь обёрткой сайта, а 4.7 требует возрастного рейтинга и полной проверки встроенных HTML5-игр. Для публикации на Android и iOS в материковом Китае нужна регистрация ICP; сайтам только со ссылками игровая лицензия не нужна."],
    "高转化展示公式": ["What makes a listing convert", "クリックされる掲載のコツ", "클릭을 부르는 소개 공식", "La fórmula de una ficha que convierte", "A fórmula de uma página que converte", "La recette d’une fiche qui convertit", "So überzeugt dein Eintrag", "La formula di una scheda che converte", "Формула удачной карточки"],
    "能直接点开的 Live URL + 真实数据截图 + 具象痛点一句话（如“拍菜单图直接出菜品图”）+ 真实工具栈与带数字的开发故事（如“4天完工/零代码基础”），点击率远高于空洞口号。": ["A live URL people can open + screenshots of real numbers + one concrete line (“photograph a menu, see the dishes”) + your real tools and a story with figures (“done in 4 days, no coding background”) gets far more clicks than empty slogans.", "すぐ開ける URL ＋ 実データのスクリーンショット ＋ 具体的な一言（「メニューを撮ると料理の写真が出る」）＋ 実際のツールと数字入りの開発談（「4日で完成、未経験」）は、中身のない宣伝文句よりずっとクリックされます。", "바로 열리는 URL + 실제 데이터 스크린샷 + 구체적인 한 줄(“메뉴판을 찍으면 음식 사진이 나와요”) + 실제 도구와 숫자가 있는 개발 이야기(“4일 완성, 코딩 경험 없음”)는 빈 구호보다 훨씬 많이 클릭됩니다.", "Una URL que se abra al instante + capturas con datos reales + una frase concreta («fotografía el menú y ve los platos») + tus herramientas y una historia con cifras («hecho en 4 días, sin saber programar») consigue muchos más clics que un eslogan vacío.", "Uma URL que abre na hora + capturas com dados reais + uma frase concreta (“fotografe o cardápio e veja os pratos”) + suas ferramentas e uma história com números (“pronto em 4 dias, sem saber programar”) rende muito mais cliques do que slogans vazios.", "Une URL qui s’ouvre directement + des captures de vraies données + une phrase concrète (« photographiez le menu, voyez les plats ») + vos outils et un récit chiffré (« fini en 4 jours, sans savoir coder ») obtient bien plus de clics qu’un slogan creux.", "Eine direkt aufrufbare URL + Screenshots mit echten Zahlen + ein konkreter Satz („Speisekarte fotografieren, Gerichte sehen“) + echte Tools und eine Geschichte mit Zahlen („in 4 Tagen fertig, ohne Vorkenntnisse“) bringt weit mehr Klicks als leere Slogans.", "Un URL che si apre subito + screenshot con dati reali + una frase concreta («fotografa il menù, vedi i piatti») + strumenti reali e una storia con numeri («finito in 4 giorni, senza saper programmare») ottiene molti più clic di uno slogan vuoto.", "Рабочая ссылка + скриншоты с реальными данными + одна конкретная фраза («сфотографируй меню — увидишь блюда») + реальные инструменты и история с цифрами («4 дня, без опыта в коде») дают гораздо больше кликов, чем пустые лозунги."],

    // 页脚
    "VibeDrop 灵感集市": ["VibeDrop", "VibeDrop", "VibeDrop", "VibeDrop", "VibeDrop", "VibeDrop", "VibeDrop", "VibeDrop", "VibeDrop"],
    "vibe.recodot.app · 面向 Vibe Coding 独立开发者的发现与宣发平台": ["vibe.recodot.app · Discovery and launch platform for indie vibe coders", "vibe.recodot.app · 個人バイブコーダーのための発見・公開プラットフォーム", "vibe.recodot.app · 인디 바이브 코더를 위한 발견·홍보 플랫폼", "vibe.recodot.app · Plataforma de descubrimiento y lanzamiento para vibe coders indie", "vibe.recodot.app · Plataforma de descoberta e lançamento para vibe coders indie", "vibe.recodot.app · Plateforme de découverte et de lancement pour vibe coders indépendants", "vibe.recodot.app · Entdeckungs- und Launch-Plattform für Indie-Vibe-Coder", "vibe.recodot.app · Piattaforma di scoperta e lancio per vibe coder indipendenti", "vibe.recodot.app · Площадка для независимых вайб-кодеров"],
    "已核验收录 {total} 款海内外真实项目（含站长自研 {own} 款）· 支持免费自主上架投稿": ["{total} verified projects from China and abroad ({own} by our founder) · Free submissions", "国内外の確認済み {total} 作品を収録（うち運営者制作 {own} 作品）· 無料で投稿可能", "국내외 검증 작품 {total}개 수록(운영자 제작 {own}개 포함) · 무료 등록 가능", "{total} proyectos verificados de China y del extranjero ({own} del fundador) · Envíos gratuitos", "{total} projetos verificados da China e do exterior ({own} do fundador) · Envio gratuito", "{total} projets vérifiés de Chine et d’ailleurs (dont {own} du fondateur) · Publication gratuite", "{total} geprüfte Projekte aus China und dem Ausland ({own} vom Betreiber) · Kostenlos eintragen", "{total} progetti verificati dalla Cina e dall’estero ({own} del fondatore) · Invio gratuito", "{total} проверенных проектов из Китая и других стран ({own} от основателя) · Бесплатная публикация"],

    // 上架表单
    "免费上架你的 Vibe Coding 作品": ["Submit your vibe-coded project for free", "あなたの作品を無料で掲載", "바이브 코딩 작품 무료 등록", "Publica gratis tu proyecto de vibe coding", "Publique grátis seu projeto de vibe coding", "Publiez gratuitement votre projet", "Dein Vibe-Coding-Projekt kostenlos eintragen", "Pubblica gratis il tuo progetto", "Добавьте свой проект бесплатно"],
    "提交后进入审核，通过后展示在发现广场，支持各语种 App 与独立游戏": ["Reviewed first, then shown in Explore. Apps and indie games in any language are welcome.", "審査後に一覧へ掲載されます。どの言語のアプリ・ゲームも歓迎です。", "심사를 거쳐 둘러보기에 표시됩니다. 모든 언어의 앱과 인디 게임을 환영합니다.", "Se revisa y luego aparece en Explorar. Se aceptan apps y juegos en cualquier idioma.", "Passa por revisão e depois aparece em Explorar. Aceitamos apps e jogos em qualquer idioma.", "Vérifié, puis affiché dans Explorer. Apps et jeux de toutes langues bienvenus.", "Nach der Prüfung unter Entdecken sichtbar. Apps und Spiele in jeder Sprache willkommen.", "Dopo la revisione appare in Esplora. Benvenute app e giochi in ogni lingua.", "После проверки появится в обзоре. Принимаем приложения и игры на любом языке."],
    "关闭弹窗": ["Close", "閉じる", "닫기", "Cerrar", "Fechar", "Fermer", "Schließen", "Chiudi", "Закрыть"],
    "作品名称 *": ["Project name *", "作品名 *", "작품명 *", "Nombre del proyecto *", "Nome do projeto *", "Nom du projet *", "Projektname *", "Nome del progetto *", "Название проекта *"],
    "例如：诗游中国 / PixelQuest": ["e.g. PixelQuest", "例：PixelQuest", "예: PixelQuest", "p. ej. PixelQuest", "ex.: PixelQuest", "ex. : PixelQuest", "z. B. PixelQuest", "es. PixelQuest", "например, PixelQuest"],
    "作者 / 社媒账号 *": ["Creator / social handle *", "作者 / SNS アカウント *", "제작자 / SNS 계정 *", "Autor / usuario en redes *", "Autor / perfil social *", "Auteur / compte social *", "Ersteller / Social-Handle *", "Autore / profilo social *", "Автор / аккаунт в соцсетях *"],
    "例如：@yourhandle / 小红书ID": ["e.g. @yourhandle", "例：@yourhandle", "예: @yourhandle", "p. ej. @yourhandle", "ex.: @yourhandle", "ex. : @yourhandle", "z. B. @yourhandle", "es. @yourhandle", "например, @yourhandle"],
    "作品形态 *": ["Type *", "種類 *", "유형 *", "Tipo *", "Tipo *", "Type *", "Art *", "Tipo *", "Тип *"],
    "应用工具 (App)": ["App", "アプリ", "앱", "App", "App", "App", "App", "App", "Приложение"],
    "生态区域 *": ["Region *", "地域 *", "지역 *", "Región *", "Região *", "Région *", "Region *", "Area *", "Регион *"],
    "分类 *": ["Category *", "カテゴリ *", "카테고리 *", "Categoría *", "Categoria *", "Catégorie *", "Kategorie *", "Categoria *", "Категория *"],
    "直达体验链接 (Live URL / 商店链接) *": ["Live URL or store link *", "公開 URL / ストアリンク *", "실행 URL / 스토어 링크 *", "URL activa o enlace a la tienda *", "URL ativa ou link da loja *", "URL en ligne ou lien du store *", "Live-URL oder Store-Link *", "URL attivo o link allo store *", "Рабочая ссылка или ссылка на магазин *"],
    "一句话介绍（直击痛点或玩法）*": ["One-line pitch (the problem or the gameplay) *", "一言紹介（解決する悩みや遊び方）*", "한 줄 소개(해결하는 문제 또는 플레이 방식) *", "Descripción en una frase (problema o jugabilidad) *", "Descrição em uma frase (problema ou jogabilidade) *", "Présentation en une phrase (problème ou gameplay) *", "Kurzbeschreibung in einem Satz (Problem oder Spielidee) *", "Descrizione in una frase (problema o gameplay) *", "Описание одной фразой (задача или геймплей) *"],
    "例如：拍照识别外文菜单并直接生成每道菜的实拍图": ["e.g. Photograph a foreign menu and see a picture of every dish", "例：外国語のメニューを撮ると、各料理の写真を表示", "예: 외국어 메뉴판을 찍으면 각 요리의 사진을 보여줘요", "p. ej. Fotografía un menú extranjero y ve una imagen de cada plato", "ex.: Fotografe um cardápio estrangeiro e veja a imagem de cada prato", "ex. : Photographiez un menu étranger et voyez chaque plat en image", "z. B. Fremdsprachige Speisekarte fotografieren und jedes Gericht als Bild sehen", "es. Fotografa un menù straniero e vedi l’immagine di ogni piatto", "например: сфотографируй иностранное меню и увидишь каждое блюдо"],
    "使用的 Vibe Coding 工具栈（可多选）": ["Vibe coding tools used (choose any)", "使用したツール（複数選択可）", "사용한 바이브 코딩 도구(복수 선택)", "Herramientas usadas (elige varias)", "Ferramentas usadas (escolha várias)", "Outils utilisés (plusieurs choix)", "Verwendete Tools (Mehrfachauswahl)", "Strumenti usati (scelta multipla)", "Использованные инструменты (можно несколько)"],
    "首发社区来源": ["Where it first launched", "最初に公開した場所", "최초 공개 커뮤니티", "Dónde se lanzó primero", "Onde foi lançado primeiro", "Lieu du premier lancement", "Zuerst veröffentlicht auf", "Dove è stato lanciato", "Где вышел впервые"],
    "VibeDrop 自主上架": ["VibeDrop (self-submitted)", "VibeDrop（自主掲載）", "VibeDrop(직접 등록)", "VibeDrop (envío propio)", "VibeDrop (envio próprio)", "VibeDrop (envoi direct)", "VibeDrop (selbst eingereicht)", "VibeDrop (invio diretto)", "VibeDrop (от автора)"],
    "开发故事 / 亮点数据": ["Build story / key numbers", "開発ストーリー / 注目の数字", "개발 이야기 / 주요 수치", "Historia / datos destacados", "História / números de destaque", "Récit / chiffres clés", "Entstehung / Kennzahlen", "Storia / numeri chiave", "История / ключевые цифры"],
    "例如：周末2天用 Cursor 完工，已上线免费试玩": ["e.g. Built in a weekend with Cursor, free to play now", "例：Cursor で週末2日で完成、無料公開中", "예: Cursor로 주말 이틀 만에 완성, 무료 플레이 가능", "p. ej. Hecho en un fin de semana con Cursor, ya gratis", "ex.: Feito em um fim de semana com Cursor, já grátis", "ex. : Créé en un week-end avec Cursor, jouable gratuitement", "z. B. An einem Wochenende mit Cursor gebaut, kostenlos spielbar", "es. Creato in un weekend con Cursor, già gratis", "например: сделано за выходные в Cursor, уже бесплатно"],
    "Vibe 上架健康自检（降低空壳与安全风险）": ["Pre-launch self-check", "公開前セルフチェック", "등록 전 자가 점검", "Autorrevisión antes de publicar", "Autoverificação antes de publicar", "Autocontrôle avant publication", "Selbstcheck vor dem Eintragen", "Autoverifica prima di pubblicare", "Самопроверка перед публикацией"],
    "链接可直接访问体验，不是纯等待列表或失效 Demo": ["The link works right now and is not just a waitlist or a dead demo", "リンクはすぐに利用でき、待機リストや動かないデモではありません", "링크는 바로 이용할 수 있으며 대기자 명단이나 작동하지 않는 데모가 아닙니다", "El enlace funciona ya; no es una lista de espera ni una demo caída", "O link funciona agora; não é lista de espera nem demo fora do ar", "Le lien fonctionne dès maintenant ; ce n’est ni une liste d’attente ni une démo hors service", "Der Link funktioniert sofort und ist keine Warteliste oder defekte Demo", "Il link funziona subito: non è una lista d’attesa né una demo guasta", "Ссылка работает сейчас: это не лист ожидания и не сломанное демо"],
    "已确认前端代码未硬编码敏感 API Key，数据库已配置权限策略": ["No sensitive API keys are hard-coded in the front end, and database access policies are set", "フロントエンドに機密 API キーを埋め込んでおらず、データベースの権限も設定済みです", "프런트엔드에 민감한 API 키가 없으며 데이터베이스 권한 정책을 설정했습니다", "No hay claves de API sensibles en el frontend y la base de datos tiene políticas de acceso", "Não há chaves de API sensíveis no frontend e o banco de dados tem políticas de acesso", "Aucune clé API sensible dans le front-end, et les droits d’accès à la base sont configurés", "Keine sensiblen API-Schlüssel im Frontend; Zugriffsregeln der Datenbank sind eingerichtet", "Nessuna chiave API sensibile nel frontend e policy di accesso al database configurate", "Во фронтенде нет секретных API-ключей, а права доступа к базе настроены"],
    "取消": ["Cancel", "キャンセル", "취소", "Cancelar", "Cancelar", "Annuler", "Abbrechen", "Annulla", "Отмена"],
    "立即上架发布": ["Submit project", "掲載を申請", "작품 등록", "Enviar proyecto", "Enviar projeto", "Envoyer le projet", "Projekt einreichen", "Invia progetto", "Отправить проект"],
    "正在提交...": ["Submitting...", "送信中...", "제출 중...", "Enviando...", "Enviando...", "Envoi...", "Wird gesendet...", "Invio in corso...", "Отправка..."],
    "请填写所有带 * 的必填项。": ["Please fill in every field marked *.", "* の付いた項目をすべて入力してください。", "* 표시된 필수 항목을 모두 입력하세요.", "Completa todos los campos marcados con *.", "Preencha todos os campos marcados com *.", "Remplissez tous les champs marqués d’un *.", "Bitte alle mit * markierten Felder ausfüllen.", "Compila tutti i campi contrassegnati con *.", "Заполните все поля, отмеченные *."],
    "体验链接请以 https:// 或 http:// 开头。": ["The link must start with https:// or http://.", "リンクは https:// または http:// で始めてください。", "링크는 https:// 또는 http:// 로 시작해야 합니다.", "El enlace debe empezar por https:// o http://.", "O link deve começar com https:// ou http://.", "Le lien doit commencer par https:// ou http://.", "Der Link muss mit https:// oder http:// beginnen.", "Il link deve iniziare con https:// o http://.", "Ссылка должна начинаться с https:// или http://."],
    "云端提交失败：": ["Submission failed: ", "送信に失敗しました：", "제출 실패: ", "Error al enviar: ", "Falha no envio: ", "Échec de l’envoi : ", "Senden fehlgeschlagen: ", "Invio non riuscito: ", "Не удалось отправить: "],
    "请检查网络或 Supabase RLS 配置": ["check your network or the Supabase RLS settings", "ネットワークまたは Supabase の RLS 設定を確認してください", "네트워크 또는 Supabase RLS 설정을 확인하세요", "revisa la red o la configuración RLS de Supabase", "verifique a rede ou a configuração RLS do Supabase", "vérifiez le réseau ou la configuration RLS de Supabase", "Netzwerk oder Supabase-RLS-Einstellungen prüfen", "controlla la rete o le impostazioni RLS di Supabase", "проверьте сеть или настройки RLS в Supabase"],
    "《{name}》已提交至云端审核队列，通过后将全站展示！": ["“{name}” was submitted and will appear once approved!", "「{name}」を受け付けました。承認後に公開されます！", "‘{name}’이(가) 접수되었습니다. 승인 후 공개됩니다!", "«{name}» se ha enviado y aparecerá cuando se apruebe.", "“{name}” foi enviado e aparecerá após a aprovação!", "« {name} » a été envoyé et sera affiché après validation !", "„{name}“ wurde eingereicht und erscheint nach der Freigabe!", "«{name}» è stato inviato e apparirà dopo l’approvazione!", "«{name}» отправлен и появится после одобрения!"],
    "《{name}》已在本地预览上架！": ["“{name}” is now in your local preview!", "「{name}」をローカルプレビューに追加しました！", "‘{name}’이(가) 로컬 미리보기에 추가되었습니다!", "«{name}» ya está en tu vista previa local.", "“{name}” está na sua prévia local!", "« {name} » est dans votre aperçu local !", "„{name}“ ist jetzt in deiner lokalen Vorschau!", "«{name}» è nella tua anteprima locale!", "«{name}» добавлен в локальный предпросмотр!"],
    "由创作者通过 VibeDrop 快速上架通道提交，已通过上架健康自检。": ["Submitted by the creator through VibeDrop, with the pre-launch self-check completed.", "作者が VibeDrop から投稿し、セルフチェックを完了しています。", "제작자가 VibeDrop에서 직접 등록했으며 자가 점검을 완료했습니다.", "Enviado por su autor a través de VibeDrop, con la autorrevisión completada.", "Enviado pelo autor pelo VibeDrop, com a autoverificação concluída.", "Envoyé par son auteur via VibeDrop, autocontrôle effectué.", "Vom Ersteller über VibeDrop eingereicht, Selbstcheck abgeschlossen.", "Inviato dall’autore tramite VibeDrop, con autoverifica completata.", "Отправлено автором через VibeDrop, самопроверка пройдена."],
    "新上架作品": ["New listing", "新着作品", "신규 등록", "Nuevo", "Novo", "Nouveauté", "Neu", "Novità", "Новинка"],
    "待审核（仅本地预览）": ["Pending review (only you can see it)", "審査待ち（自分だけに表示）", "심사 중(나에게만 표시)", "En revisión (solo lo ves tú)", "Em revisão (só você vê)", "En attente (visible par vous seul)", "In Prüfung (nur für dich sichtbar)", "In revisione (visibile solo a te)", "На проверке (видно только вам)"],

    // 卡片与详情
    "中文": ["Chinese", "中国語圏", "중국어권", "Chino", "Chinês", "Chinois", "Chinesisch", "Cinese", "Китай"],
    "海外": ["International", "海外", "해외", "Internacional", "Internacional", "International", "International", "Internazionale", "Зарубежный"],
    "收藏作品": ["Save project", "作品を保存", "작품 저장", "Guardar proyecto", "Salvar projeto", "Ajouter aux favoris", "Projekt merken", "Salva progetto", "Сохранить проект"],
    "体验": ["Try it", "試す", "체험", "Probar", "Testar", "Essayer", "Testen", "Prova", "Открыть"],
    "作者：": ["By ", "作者：", "제작: ", "Autor: ", "Autor: ", "Auteur : ", "Von: ", "Autore: ", "Автор: "],
    "来源社区：": ["Source: ", "掲載元：", "출처: ", "Origen: ", "Origem: ", "Source : ", "Quelle: ", "Fonte: ", "Источник: "],
    "分类：": ["Category: ", "カテゴリ：", "카테고리: ", "Categoría: ", "Categoria: ", "Catégorie : ", "Kategorie: ", "Categoria: ", "Категория: "],
    "关闭详情": ["Close details", "詳細を閉じる", "상세 닫기", "Cerrar detalles", "Fechar detalhes", "Fermer les détails", "Details schließen", "Chiudi dettagli", "Закрыть описание"],
    "核心玩法 / 产品介绍": ["About", "概要", "소개", "Acerca de", "Sobre", "À propos", "Über das Projekt", "Informazioni", "О проекте"],
    "真实开发故事与数据亮点": ["Build story and highlights", "開発ストーリーと注目の数字", "개발 이야기와 주요 성과", "Historia y datos destacados", "História e destaques", "Récit de création et chiffres clés", "Entstehung und Highlights", "Storia e punti salienti", "История и достижения"],
    "Vibe Coding 工具栈": ["Tools used", "使用ツール", "사용 도구", "Herramientas", "Ferramentas", "Outils", "Tools", "Strumenti", "Инструменты"],
    "真实收录核验 · 公开可访问链接 · 收录日期": ["Verified listing · Public link · Added", "確認済み · 公開リンク · 掲載日", "검증 완료 · 공개 링크 · 등록일", "Verificado · Enlace público · Añadido", "Verificado · Link público · Adicionado em", "Vérifié · Lien public · Ajouté le", "Geprüft · Öffentlicher Link · Eingetragen am", "Verificato · Link pubblico · Aggiunto il", "Проверено · Публичная ссылка · Добавлено"],
    "复制项目链接": ["Copy link", "リンクをコピー", "링크 복사", "Copiar enlace", "Copiar link", "Copier le lien", "Link kopieren", "Copia link", "Копировать ссылку"],
    "已点赞": ["Upvoted", "いいね済み", "추천함", "Votado", "Votado", "Voté", "Gevotet", "Votato", "Вы проголосовали"],
    "点赞支持": ["Upvote", "いいね", "추천", "Votar", "Votar", "Voter", "Upvoten", "Vota", "Голосовать"],
    "已收藏": ["Saved", "保存済み", "저장됨", "Guardado", "Salvo", "Enregistré", "Gemerkt", "Salvato", "Сохранено"],
    "收藏": ["Save", "保存", "저장", "Guardar", "Salvar", "Enregistrer", "Merken", "Salva", "Сохранить"],
    "前往体验 / 查看项目": ["Open project", "作品を開く", "작품 열기", "Abrir proyecto", "Abrir projeto", "Ouvrir le projet", "Projekt öffnen", "Apri progetto", "Открыть проект"],

    // 提示与同步状态
    "操作成功": ["Done", "完了しました", "완료되었습니다", "Listo", "Pronto", "C’est fait", "Erledigt", "Fatto", "Готово"],
    "已复制项目链接": ["Link copied", "リンクをコピーしました", "링크를 복사했습니다", "Enlace copiado", "Link copiado", "Lien copié", "Link kopiert", "Link copiato", "Ссылка скопирована"],
    "请手动复制链接": ["Please copy the link manually", "リンクを手動でコピーしてください", "링크를 직접 복사해 주세요", "Copia el enlace manualmente", "Copie o link manualmente", "Copiez le lien manuellement", "Bitte Link manuell kopieren", "Copia il link manualmente", "Скопируйте ссылку вручную"],
    "云端点赞同步失败，请稍后重试": ["Your vote could not be saved. Please try again later.", "いいねを保存できませんでした。後でもう一度お試しください。", "추천을 저장하지 못했습니다. 나중에 다시 시도해 주세요.", "No se pudo guardar tu voto. Inténtalo más tarde.", "Não foi possível salvar seu voto. Tente mais tarde.", "Votre vote n’a pas pu être enregistré. Réessayez plus tard.", "Deine Stimme konnte nicht gespeichert werden. Bitte später erneut versuchen.", "Impossibile salvare il voto. Riprova più tardi.", "Не удалось сохранить голос. Попробуйте позже."],
    "已移出收藏夹": ["Removed from saved", "保存を解除しました", "저장함에서 삭제했습니다", "Eliminado de guardados", "Removido dos salvos", "Retiré des favoris", "Von der Merkliste entfernt", "Rimosso dai salvati", "Удалено из избранного"],
    "已加入我的收藏": ["Added to saved", "保存しました", "저장함에 추가했습니다", "Añadido a guardados", "Adicionado aos salvos", "Ajouté aux favoris", "Zur Merkliste hinzugefügt", "Aggiunto ai salvati", "Добавлено в избранное"],
    "本地演示模式（配置 Supabase 后启用云端同步）": ["Local demo mode (configure Supabase to enable cloud sync)", "ローカルデモ（Supabase を設定するとクラウド同期）", "로컬 데모 모드(Supabase 설정 시 클라우드 동기화)", "Modo demo local (configura Supabase para sincronizar)", "Modo demo local (configure o Supabase para sincronizar)", "Démo locale (configurez Supabase pour synchroniser)", "Lokaler Demomodus (Supabase für Cloud-Sync einrichten)", "Demo locale (configura Supabase per sincronizzare)", "Локальное демо (настройте Supabase для синхронизации)"],
    "云端同步中...": ["Syncing...", "同期中...", "동기화 중...", "Sincronizando...", "Sincronizando...", "Synchronisation...", "Synchronisiere...", "Sincronizzazione...", "Синхронизация..."],
    "Supabase 云端实时同步已连接": ["Cloud sync connected", "クラウド同期に接続済み", "클라우드 동기화 연결됨", "Sincronización en la nube activa", "Sincronização na nuvem ativa", "Synchronisation cloud active", "Cloud-Sync verbunden", "Sincronizzazione cloud attiva", "Облачная синхронизация работает"],
    "云端已连接（暂用内置种子数据，请运行 seed.sql）": ["Cloud connected (using built-in data; run seed.sql)", "接続済み（内蔵データを使用中。seed.sql を実行してください）", "연결됨(내장 데이터 사용 중, seed.sql 실행 필요)", "Conectado (datos integrados; ejecuta seed.sql)", "Conectado (dados internos; execute seed.sql)", "Connecté (données intégrées ; exécutez seed.sql)", "Verbunden (integrierte Daten; seed.sql ausführen)", "Connesso (dati integrati; esegui seed.sql)", "Подключено (встроенные данные; выполните seed.sql)"],
    "云端连接失败，已自动降级到本地数据": ["Cloud unavailable, showing local data", "接続できないためローカルデータを表示中", "연결 실패, 로컬 데이터 표시 중", "Nube no disponible: datos locales", "Nuvem indisponível: dados locais", "Cloud indisponible : données locales", "Cloud nicht erreichbar, lokale Daten", "Cloud non disponibile: dati locali", "Облако недоступно, показаны локальные данные"]
  };

  function normalize(code) {
    const base = String(code || '').toLowerCase().split(/[-_]/)[0];
    return LANGS.some(l => l[0] === base) ? base : null;
  }

  // 优先级：?lang= 链接参数 > 用户上次选择 > 浏览器语言 > 英文
  function detect() {
    const fromUrl = normalize(new URLSearchParams(location.search).get('lang'));
    if (fromUrl) return fromUrl;
    try {
      const saved = normalize(localStorage.getItem(STORAGE_KEY));
      if (saved) return saved;
    } catch (e) { /* 隐私模式下忽略 */ }
    for (const code of navigator.languages || [navigator.language]) {
      const hit = normalize(code);
      if (hit) return hit;
    }
    return 'en';
  }

  let lang = detect();

  // 界面文案
  function t(zh, vars) {
    let out = zh;
    if (lang !== 'zh' && Object.prototype.hasOwnProperty.call(UI, zh)) {
      const hit = UI[zh][LANGS.findIndex(l => l[0] === lang) - 1];
      if (hit !== undefined) out = hit;
    }
    return vars ? out.replace(/\{(\w+)\}/g, (m, k) => (k in vars ? vars[k] : m)) : out;
  }

  // 作品内容：非中文界面显示英文译文；没有译文（例如新投稿）时显示原文
  function tc(text) {
    const content = window.VIBEDROP_CONTENT_EN || {};
    if (lang !== 'zh' && Object.prototype.hasOwnProperty.call(content, text)) return content[text];
    return t(text);
  }

  // 首次调用时记录页面里的静态中文文案，之后切换语言时逐个替换
  let statics = null;
  function collect() {
    statics = [];
    const walker = document.createTreeWalker(document.body, NodeFilter.SHOW_TEXT);
    while (walker.nextNode()) {
      const node = walker.currentNode;
      const raw = node.nodeValue;
      const key = raw.trim();
      if (node.parentElement.closest('script, style, [data-i18n]') || !(key in UI)) continue;
      statics.push(() => { node.nodeValue = raw.replace(key, () => t(key)); });
    }
    document.querySelectorAll('[data-i18n]').forEach(el => {
      statics.push(() => { el.textContent = t(el.dataset.i18n); });
    });
    ['placeholder', 'aria-label'].forEach(attr => {
      document.querySelectorAll('[' + attr + ']').forEach(el => {
        const key = el.getAttribute(attr);
        if (key in UI) statics.push(() => el.setAttribute(attr, t(key)));
      });
    });
    const title = document.title;
    const desc = document.querySelector('meta[name="description"]');
    const descKey = desc.content;
    statics.push(() => { document.title = t(title); desc.content = t(descKey); });
  }

  function applyStatic() {
    if (!statics) collect();
    document.documentElement.lang = LANGS.find(l => l[0] === lang)[2];
    statics.forEach(fn => fn());
  }

  function setLang(code) {
    lang = normalize(code) || 'en';
    try { localStorage.setItem(STORAGE_KEY, lang); } catch (e) { /* 忽略 */ }
    const url = new URL(location.href);
    if (url.searchParams.has('lang')) {
      url.searchParams.set('lang', lang);
      history.replaceState(null, '', url);
    }
    applyStatic();
  }

  window.I18N = { LANGS, UI, t, tc, setLang, applyStatic, get lang() { return lang; } };
})();
