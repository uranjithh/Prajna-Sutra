import '../models/models.dart';

final List<Newsletter> newsletters = [
  Newsletter(
    id: 1,
    name: 'Bloomberg Morning',
    source: 'Bloomberg',
    color: '#1A7FE0',
    autoAudio: true,
    categories: ['markets'],
    difficulty: 'easy',
    time: '3:00 AM',
    readTime: 4,
    headline: 'Calmer Waters — Stocks Rise as Iran Ceasefire Hopes Grow',
    content: '''Stocks soared and oil plunged as Washington and Tehran were said to be seeking a second round of peace talks before a ceasefire expires next week.

The S&P 500 climbed to a record at +0.8%, while Brent Futures fell to \$94.89 (-4.1%). The Islamic Republic is mulling a pause in shipments through the Strait of Hormuz.

Bank earnings were a mixed bag. JPMorgan Chase traders posted their biggest-ever quarterly haul and Citigroup reported its highest quarterly revenue in a decade. Wall Street lenders reported at least \$100 billion of exposure to private-credit firms.

CATL is setting up a new 30 billion yuan (\$4.4 billion) unit to expand critical minerals and strengthen supply-chain security.''',
    summary: 'S&P 500 hit record +0.8%. Oil fell 4.1% to \$94.89. JPMorgan record trading quarter. CATL investing \$4.4Bn in critical minerals.',
    tags: ['Markets', 'Geopolitics', 'Banking'],
    quiz: [
      QuizQuestion(question: 'By how much did the S&P 500 rise?', options: ['+0.4%', '+0.8%', '+1.2%', '+2.0%'], correctIndex: 1),
      QuizQuestion(question: 'What was Brent Futures price?', options: ['\$88.50', '\$91.20', '\$94.89', '\$98.10'], correctIndex: 2),
      QuizQuestion(question: 'How much exposure did Wall Street report to private credit?', options: ['\$50Bn', '\$75Bn', '\$100Bn', '\$150Bn'], correctIndex: 2),
      QuizQuestion(question: 'How much is CATL investing in critical minerals?', options: ['\$2.2Bn', '\$3.3Bn', '\$4.4Bn', '\$5.5Bn'], correctIndex: 2),
      QuizQuestion(question: 'Which bank reported highest quarterly revenue in a decade?', options: ['JPMorgan', 'Goldman Sachs', 'Citigroup', 'Wells Fargo'], correctIndex: 2),
    ],
  ),
  Newsletter(
    id: 2,
    name: 'Bloomberg Evening',
    source: 'Bloomberg',
    color: '#0A3D7A',
    autoAudio: true,
    categories: ['markets', 'geopolitics'],
    difficulty: 'easy',
    time: '2:44 PM',
    readTime: 4,
    headline: 'Dream of War\'s End — Markets Poised as Peace Talks Loom',
    content: '''Financial markets are unusually poised as investors wait to see what happens with a possible second round of talks between the US and Iran.

Stock benchmarks in the US and China are recouping all their losses since the conflict began at end of February. Investors are betting that Donald Trump is keener to seek an end to the war than renew it.

Chinese President Xi Jinping pledged deeper coordination with Russia when he met with Foreign Minister Sergei Lavrov. Saudi Arabia crude sales to China are set to halve next month.

Anthropic has received several offers from investors for a new round of funding that could value the AI startup at about \$800 billion or higher.''',
    summary: 'Markets calm as US-Iran peace talks possible. Stocks recovering losses. Anthropic valued at \$800Bn. Xi-Lavrov signals China-Russia coordination.',
    tags: ['Markets', 'Geopolitics', 'AI'],
    quiz: [
      QuizQuestion(question: 'What potential valuation did Anthropic receive?', options: ['\$400Bn', '\$600Bn', '\$800Bn', '\$1 trillion'], correctIndex: 2),
      QuizQuestion(question: 'Saudi crude sales to China are set to?', options: ['Double', 'Stay same', 'Fall 20%', 'Halve'], correctIndex: 3),
      QuizQuestion(question: 'Who did Xi Jinping meet?', options: ['US Secretary of State', 'Sergei Lavrov', 'Iran FM', 'EU President'], correctIndex: 1),
      QuizQuestion(question: 'Since when did the conflict causing losses begin?', options: ['January', 'End of February', 'March', 'April'], correctIndex: 1),
      QuizQuestion(question: 'What happened to markets during peace talk discussions?', options: ['Surged sharply', 'Crashed', 'Little changed', 'Volatile'], correctIndex: 2),
    ],
  ),
  Newsletter(
    id: 3,
    name: 'Finshots',
    source: 'Finshots',
    color: '#00B86A',
    autoAudio: false,
    categories: ['money', 'markets'],
    difficulty: 'medium',
    time: '9:54 AM',
    readTime: 7,
    headline: 'Why the World Can\'t Agree on Taxing the Internet',
    content: '''Back in 1998, the WTO agreed not to impose customs duties on electronic transmissions. This was meant to be temporary. It became the foundation of a multi-trillion dollar global trade system.

A movie on a DVD gets duties charged at the border. The same movie streamed online does not. This asymmetry is what developing countries like Brazil are now challenging.

At the WTO\'s 14th Ministerial Conference in Cameroon on March 30, 2026, the moratorium expired for the first time in its 28-year history. Brazil and Turkey blocked the extension.

If India pushes for digital tariffs, other countries can respond by doing the same to India\'s IT services and software exports — a massive risk.''',
    summary: 'WTO 1998 internet tax moratorium expired in 2026. Brazil blocked extension. India risks counter-tariffs on IT exports if it imposes digital tariffs.',
    tags: ['Policy', 'Finance', 'Trade'],
    quiz: [
      QuizQuestion(question: 'In which year did WTO agree to e-commerce moratorium?', options: ['1995', '1998', '2000', '2003'], correctIndex: 1),
      QuizQuestion(question: 'For how many years did the moratorium last?', options: ['20', '24', '28', '30'], correctIndex: 2),
      QuizQuestion(question: 'Which countries blocked the extension?', options: ['India & China', 'US & EU', 'Brazil & Turkey', 'UK & Australia'], correctIndex: 2),
      QuizQuestion(question: 'What is India\'s main risk from digital tariffs?', options: ['Lose FDI', 'Counter-tariffs on IT exports', 'WTO suspension', 'Currency devaluation'], correctIndex: 1),
      QuizQuestion(question: 'Where was the 14th WTO Ministerial Conference?', options: ['Geneva', 'Paris', 'Cameroon', 'Dubai'], correctIndex: 2),
    ],
  ),
  Newsletter(
    id: 4,
    name: 'Inc42 Daily Brief',
    source: 'Inc42',
    color: '#E8001C',
    autoAudio: false,
    categories: ['startup'],
    difficulty: 'medium',
    time: '8:00 AM',
    readTime: 6,
    headline: 'Fintech\'s IPL Playbook | TraqCheck Bags \$8 Mn | Listed Startup Tracker',
    content: '''Fintech giants are reclaiming IPL ad space in 2026. Unlike the growth-at-all-costs frenzy of 2021-22, they are swapping cashbacks for a disciplined ROI-centric playbook.

With UPI penetration already deep, the challenge has shifted from acquiring users to activating and monetising through high-value products like credit and insurance.

TraqCheck, an AI-driven background verification platform, raised nearly ₹75 Cr (\$8 Mn) in its Series A round led by IvyCap Ventures.

Bengaluru and Delhi NCR lead India startup funding with \$823 Mn and \$538 Mn respectively in Q1 2026.''',
    summary: 'Fintech shifts IPL ads from cashbacks to ROI. TraqCheck raises ₹75Cr. Bengaluru tops startup funding at \$823Mn Q1 2026.',
    tags: ['Startup', 'Fintech', 'Markets'],
    quiz: [
      QuizQuestion(question: 'How much did TraqCheck raise in Series A?', options: ['\$5Mn', '\$8Mn', '\$12Mn', '\$15Mn'], correctIndex: 1),
      QuizQuestion(question: 'Which city led India startup funding Q1 2026?', options: ['Delhi NCR', 'Mumbai', 'Bengaluru', 'Hyderabad'], correctIndex: 2),
      QuizQuestion(question: 'Fintech IPL strategy shifted from cashbacks to?', options: ['Brand awareness', 'ROI-centric model', 'User acquisition', 'App installs'], correctIndex: 1),
      QuizQuestion(question: 'Who led TraqCheck Series A?', options: ['Sequoia', 'Tiger Global', 'IvyCap Ventures', 'Accel'], correctIndex: 2),
      QuizQuestion(question: 'What is India sneaker market opportunity by 2034?', options: ['\$3.5Bn', '\$5.2Bn', '\$6.53Bn', '\$8.1Bn'], correctIndex: 2),
    ],
  ),
  Newsletter(
    id: 5,
    name: 'ORF Weekly',
    source: 'ORF',
    color: '#00897B',
    autoAudio: false,
    categories: ['geopolitics'],
    difficulty: 'deep',
    time: 'Wed 1PM',
    readTime: 8,
    headline: 'Hormuz Crisis, Semiconductors & India\'s Strategic Challenges',
    content: '''The Strait of Hormuz crisis has triggered a cascade of strategic challenges for India. Nearly 90% of India\'s LPG comes through this critical waterway, making energy security a top priority.

China\'s control over semiconductor and battery technology continues to threaten India\'s manufacturing ambitions. India\'s biggest companies are struggling to break Beijing\'s grip on EVs and critical minerals.

The semiconductor fault line through Taiwan remains critical. The widening gap between chip design and fabrication costs has positioned Taiwan as the dominant hub of advanced semiconductor manufacturing.

India and Thailand share deep complementarities in five key sectors: semiconductors, AI, automotives, MSMEs, and tourism.''',
    summary: '90% of India\'s LPG transits Hormuz. China controls EV/battery supply chains. Taiwan holds semiconductor dominance.',
    tags: ['Geopolitics', 'Policy', 'Energy'],
    quiz: [
      QuizQuestion(question: 'What % of India\'s LPG comes through Hormuz?', options: ['60%', '75%', '90%', '95%'], correctIndex: 2),
      QuizQuestion(question: 'Sectors in India-Thailand compact?', options: ['IT, pharma, textiles', 'Semiconductors, AI, automotives, MSMEs, tourism', 'Defense, space, energy', 'Finance, banking, insurance'], correctIndex: 1),
      QuizQuestion(question: 'What positioned Taiwan as semiconductor hub?', options: ['Low labor costs', 'Government subsidies', 'Widening gap between chip design and fabrication', 'US technology transfer'], correctIndex: 2),
      QuizQuestion(question: 'China\'s grip on India manufacturing is mainly?', options: ['Software', 'Textiles', 'Batteries, EVs, critical minerals', 'Pharmaceuticals'], correctIndex: 2),
      QuizQuestion(question: 'India\'s biggest energy vulnerability exposed?', options: ['Coal imports', 'LPG import dependence', 'Solar panel imports', 'Natural gas'], correctIndex: 1),
    ],
  ),
  Newsletter(
    id: 6,
    name: 'The Diplomat',
    source: 'The Diplomat',
    color: '#8B0000',
    autoAudio: false,
    categories: ['geopolitics'],
    difficulty: 'deep',
    time: 'Wed 10PM',
    readTime: 7,
    headline: 'Let\'s Talk About Unmanned Nukes — US-China AI & Nuclear Risk',
    content: '''In November 2024, US President Biden and Chinese President Xi Jinping agreed that humans must always be in the loop when AI is involved in nuclear weapon decisions.

China and the US have experienced incidents tied to unmanned systems, especially in the South China Sea. As AI-driven autonomous systems proliferate, bilateral crisis management tools remain absent.

Wang Yi\'s surprise visit to North Korea on April 9-10 signals China\'s intent to maintain influence there amid Russia\'s growing presence.

The US and Indonesia established the Major Defense Cooperation Partnership — a milestone in bilateral security.''',
    summary: 'US-China agreed humans control nuclear AI decisions but no binding deal. Wang Yi visited North Korea. US-Indonesia Major Defense Cooperation Partnership established.',
    tags: ['Geopolitics', 'Defense', 'Asia'],
    quiz: [
      QuizQuestion(question: 'When did Biden-Xi agree on human control of nuclear AI?', options: ['January 2024', 'November 2024', 'March 2025', 'January 2026'], correctIndex: 1),
      QuizQuestion(question: 'Where did Wang Yi make a surprise visit?', options: ['Beijing', 'Moscow', 'North Korea', 'Seoul'], correctIndex: 2),
      QuizQuestion(question: 'What partnership did US and Indonesia establish?', options: ['Strategic Defense Alliance', 'Major Defense Cooperation Partnership', 'Indo-Pacific Security Pact', 'Military Exchange Program'], correctIndex: 1),
      QuizQuestion(question: 'Where have US-China unmanned system incidents occurred?', options: ['East China Sea', 'Taiwan Strait', 'South China Sea', 'Indian Ocean'], correctIndex: 2),
      QuizQuestion(question: 'Why is China maintaining North Korea influence?', options: ['Economic investment', 'Military presence', 'Counter Russia\'s growing influence', 'Nuclear deterrence'], correctIndex: 2),
    ],
  ),
  Newsletter(
    id: 7,
    name: 'Bloomberg Businessweek',
    source: 'Bloomberg',
    color: '#334155',
    autoAudio: false,
    categories: ['markets', 'weekly'],
    difficulty: 'deep',
    time: 'Mon',
    readTime: 10,
    headline: 'Wall Street Says Don\'t Worry — Private Credit & Record Trading',
    content: '''Big Wall Street banks released results this week. JPMorgan CEO Jamie Dimon said the \$1.8 trillion private credit market won\'t pose significant systemic risk.

Bank of America, Citi, Goldman, JPMorgan and Morgan Stanley all notched their best equity-trading quarter ever, pulling in almost \$20 billion combined.

Anthropic could be valued at \$800 billion and has discussed a public listing as soon as October.

Graduate unemployment (age 22-27) rose to 5.6%, up from 4.1% in 2022, as AI reduces entry-level consulting and analysis jobs.''',
    summary: 'Wall Street record trading \$20Bn combined. Private credit \$1.8T not systemic risk. Anthropic \$800Bn. Graduate unemployment 5.6%.',
    tags: ['Markets', 'Finance', 'AI'],
    quiz: [
      QuizQuestion(question: 'Size of private credit market per Dimon?', options: ['\$800Bn', '\$1.2T', '\$1.8T', '\$2.5T'], correctIndex: 2),
      QuizQuestion(question: 'How much did top banks earn in equity trading?', options: ['\$10Bn', '\$15Bn', '\$20Bn', '\$25Bn'], correctIndex: 2),
      QuizQuestion(question: 'Anthropic\'s potential valuation?', options: ['\$350Bn', '\$500Bn', '\$650Bn', '\$800Bn'], correctIndex: 3),
      QuizQuestion(question: 'Unemployment rate for college grads aged 22-27?', options: ['3.8%', '4.5%', '5.6%', '6.2%'], correctIndex: 2),
      QuizQuestion(question: 'When might Anthropic go public?', options: ['March', 'June', 'October', 'December'], correctIndex: 2),
    ],
  ),
  Newsletter(
    id: 8,
    name: 'Inc42 Weekly Brief',
    source: 'Inc42',
    color: '#A50014',
    autoAudio: false,
    categories: ['startup', 'weekly'],
    difficulty: 'medium',
    time: 'Sat',
    readTime: 8,
    headline: 'India\'s Pet Food Market Breakout | D2C Brands | Quick Commerce Battle',
    content: '''India\'s pet food market reached \$2.5 Bn in 2025 and is expected to become a \$4.6 Bn+ opportunity by 2034. More than 30 Mn urban households have pets.

The new generation of Indian pet parents read labels, Google ingredients, and demand breed-appropriate nutrition. Godrej, Reliance and Mars have all entered the space.

Snitch recorded an 80% jump in operating revenue to ₹900 Cr in FY26, targeting ₹1,400 Cr in FY27.

Rebel Foods discontinued QuickiES due to high cash burn — a sign that 10-minute food delivery economics remain difficult.''',
    summary: 'India pet food \$2.5Bn now, \$4.6Bn by 2034. Snitch revenue +80% to ₹900Cr. Rebel Foods shut QuickiES on cash burn.',
    tags: ['Startup', 'D2C', 'Consumer'],
    quiz: [
      QuizQuestion(question: 'India pet food market size in 2025?', options: ['\$1.5Bn', '\$2.5Bn', '\$3.5Bn', '\$4.6Bn'], correctIndex: 1),
      QuizQuestion(question: 'Snitch revenue in FY26?', options: ['₹500Cr', '₹700Cr', '₹900Cr', '₹1,100Cr'], correctIndex: 2),
      QuizQuestion(question: '% of pet care market still offline?', options: ['40%', '50%', '60%', '70%'], correctIndex: 2),
      QuizQuestion(question: 'Why did Rebel Foods shut QuickiES?', options: ['Low demand', 'Regulatory issues', 'High cash burn', 'Competition'], correctIndex: 2),
      QuizQuestion(question: 'India pet food projected by 2034?', options: ['\$3.2Bn', '\$4.6Bn', '\$5.8Bn', '\$7.0Bn'], correctIndex: 1),
    ],
  ),
  Newsletter(
    id: 9,
    name: 'The Checkout by Inc42',
    source: 'Inc42',
    color: '#7B1FA2',
    autoAudio: false,
    categories: ['startup', 'weekly'],
    difficulty: 'medium',
    time: 'Tue',
    readTime: 7,
    headline: 'Gourmet On The Pet Plate — India\'s Premium Pet Food Revolution',
    content: '''India\'s pet food market is in its breakout phase. With 30 Mn+ urban households having pets, the sector reached \$2.5 Bn in 2025.

The new breed of Indian pet parents treat pets as family. They read labels, Google ingredients, and demand breed-appropriate, organic nutrition.

Drools raised ₹180 Cr for fresh pet food infrastructure. D2C brands win on product innovation speed — launching in weeks vs months for multinationals.

Godrej, Reliance and Mars all entered the Indian pet food space in the last two years.''',
    summary: '30Mn urban pet households. Godrej, Reliance, Mars all entered. D2C brands win on speed. Drools raised ₹180Cr.',
    tags: ['Startup', 'Consumer', 'D2C'],
    quiz: [
      QuizQuestion(question: 'How many urban households have pets in India?', options: ['15Mn', '20Mn', '30Mn', '40Mn'], correctIndex: 2),
      QuizQuestion(question: 'How much did Drools raise for fresh pet food?', options: ['₹80Cr', '₹120Cr', '₹150Cr', '₹180Cr'], correctIndex: 3),
      QuizQuestion(question: 'When did Godrej enter pet care?', options: ['2022', '2023', '2024', '2025'], correctIndex: 2),
      QuizQuestion(question: 'D2C pet brands competitive advantage?', options: ['Lower prices', 'Better distribution', 'Faster product innovation', 'Celebrity endorsements'], correctIndex: 2),
      QuizQuestion(question: 'India pet food market by 2034?', options: ['\$3.2Bn', '\$4.6Bn', '\$5.8Bn', '\$7.0Bn'], correctIndex: 1),
    ],
  ),
  Newsletter(
    id: 10,
    name: 'Inc42 Markets',
    source: 'Inc42',
    color: '#FF6B00',
    autoAudio: false,
    categories: ['markets', 'startup', 'weekly'],
    difficulty: 'easy',
    time: 'Sun',
    readTime: 4,
    headline: 'India\'s Sneaker Revolution — \$6.53 Bn Market Opportunity by 2034',
    content: '''India\'s sneaker market is a \$6.53 Bn opportunity between 2026-2034, growing at 5.65% CAGR. Gen Z and millennials are the primary force.

Average order values: ₹1,500-₹3,000 entry level, ₹3,000-₹8,000 mid-tier, ₹8,000-₹25,000+ premium.

Repeat purchase cycles are 12-24 months for everyday and 6-12 months for performance sneakers.

Indian D2C brands Neeman\'s, Bacca Bucci, Yoho and galiLABS are carving niches against Nike, Adidas and Puma.''',
    summary: 'India sneaker market \$6.53Bn by 2034 at 5.65% CAGR. Premium sneakers ₹8K-₹25K+. Indian D2C brands emerging.',
    tags: ['Markets', 'Consumer', 'D2C'],
    quiz: [
      QuizQuestion(question: 'India sneaker market opportunity by 2034?', options: ['\$4.5Bn', '\$5.8Bn', '\$6.53Bn', '\$8.0Bn'], correctIndex: 2),
      QuizQuestion(question: 'CAGR for India sneaker market?', options: ['3.2%', '4.5%', '5.65%', '7.1%'], correctIndex: 2),
      QuizQuestion(question: 'Premium sneaker price range?', options: ['₹3K-₹5K', '₹5K-₹8K', '₹8K-₹25K+', '₹25K+'], correctIndex: 2),
      QuizQuestion(question: 'Repeat purchase cycle for everyday sneakers?', options: ['3-6 months', '6-12 months', '12-24 months', '2-3 years'], correctIndex: 2),
      QuizQuestion(question: 'Primary group driving India sneaker demand?', options: ['Millennials only', 'Gen Z and Millennials', 'Corporate professionals', 'Sports athletes'], correctIndex: 1),
    ],
  ),
  Newsletter(
    id: 11,
    name: 'The Outline by Inc42',
    source: 'Inc42',
    color: '#E91E8C',
    autoAudio: false,
    categories: ['startup', 'weekly'],
    difficulty: 'medium',
    time: 'Sun',
    readTime: 6,
    headline: 'BharatPe Rebounds | Ola Electric Dips | ShareChat\'s Micro-Drama Bet',
    content: '''BharatPe cofounder Shashvat Nakrani has stepped down from executive role. FY25 losses narrowed by 82% YoY to ₹88.2 Cr, while operating revenue climbed nearly 17% YoY to ₹1,667 Cr.

Ola Electric shares ended nearly 7% lower at ₹38.22 after Bombay HC quashed a bailable arrest warrant against founder Bhavish Aggarwal.

ShareChat, with ₹1,000 Cr+ revenues, is betting on microdramas through QuickTV in the AI-driven content era.

DPIIT notified Fund of Funds 2.0 with ₹10,000 Cr corpus to back deeptech AIFs and micro VCs.''',
    summary: 'BharatPe losses down 82% to ₹88Cr. Ola Electric fell 7% to ₹38. ShareChat bets on microdramas. FoF 2.0 = ₹10,000Cr for deeptech.',
    tags: ['Startup', 'Fintech', 'EV'],
    quiz: [
      QuizQuestion(question: 'BharatPe losses narrowed by how much in FY25?', options: ['50% YoY', '65% YoY', '82% YoY', '90% YoY'], correctIndex: 2),
      QuizQuestion(question: 'Ola Electric share price?', options: ['₹32.10', '₹35.45', '₹38.22', '₹41.50'], correctIndex: 2),
      QuizQuestion(question: 'ShareChat\'s new content bet?', options: ['Long-form docs', 'Microdramas via QuickTV', 'Live sports', 'Podcasts'], correctIndex: 1),
      QuizQuestion(question: 'Fund of Funds 2.0 corpus?', options: ['₹5,000Cr', '₹7,500Cr', '₹10,000Cr', '₹15,000Cr'], correctIndex: 2),
      QuizQuestion(question: 'BharatPe operating revenue FY25?', options: ['₹1,200Cr', '₹1,450Cr', '₹1,667Cr', '₹1,900Cr'], correctIndex: 2),
    ],
  ),
];

final List<Map<String, dynamic>> flashcards = [
  {'term': 'Petroyuan', 'def': 'Pricing oil in Chinese yuan to reduce US dollar dominance in global energy trade.', 'color': '#F59E0B'},
  {'term': 'Strait of Hormuz', 'def': 'Critical waterway between Persian Gulf and Arabian Sea. 90% of India LPG passes through it.', 'color': '#EF4444'},
  {'term': 'E-commerce Moratorium', 'def': '1998 WTO agreement to not impose customs on electronic transmissions. Expired in 2026.', 'color': '#8B5CF6'},
  {'term': 'Private Credit', 'def': 'Loans provided by non-bank investment funds. Currently a \$1.8 trillion global market.', 'color': '#10B981'},
  {'term': 'CGD', 'def': 'City Gas Distribution — framework for piped cooking gas supply to homes across India.', 'color': '#3B82F6'},
  {'term': 'D2C Brand', 'def': 'Direct-to-Consumer — sells directly to customers, bypassing traditional retail entirely.', 'color': '#EC4899'},
  {'term': 'UPI', 'def': 'Unified Payments Interface — India real-time digital payment system with nationwide reach.', 'color': '#06B6D4'},
  {'term': 'CAGR', 'def': 'Compound Annual Growth Rate — yearly growth rate of an investment over a specified period.', 'color': '#84CC16'},
  {'term': 'AIF', 'def': 'Alternative Investment Fund — privately pooled investment vehicle regulated by SEBI in India.', 'color': '#F97316'},
  {'term': 'Spaced Repetition', 'def': 'Learning method where content is reviewed at increasing intervals for maximum retention.', 'color': '#A855F7'},
];
