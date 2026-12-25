import '../models/plant_model.dart';

const List<String> plantCategories = [
  'All',
  'Indoor',
  'Low Light',
  'Air Purifying',
  'Pet Friendly',
  'Succulents',
  'Trailing',
  'Tropical',
];

const List<String> roomOptions = [
  'Living Room',
  'Bedroom',
  'Balcony',
  'Kitchen',
  'Study / Office',
  'Window Sill',
];

const List<String> dailyCareTips = [
  'Always touch the top 2 inches of soil before watering — moist soil needs time to breathe.',
  'Wipe glossy leaves gently with a soft damp cloth every two weeks so they absorb more light.',
  'Rotate potted plants a quarter turn weekly so stems grow evenly toward the window.',
  'Morning watering gives roots time to drink before evening coolness slows evaporation.',
  'Always empty standing water from saucers 15 minutes after watering to prevent root rot.',
  'Group tropical plants together to naturally raise surrounding humidity without extra gadgets.',
  'Use room-temperature water instead of cold tap water to avoid shocking sensitive roots.',
  'Pause heavy fertilizing in winter when most houseplants enter a calm rest period.',
];

const List<CareGuideArticle> careGuideArticles = [
  CareGuideArticle(
    title: 'Mastering Watering',
    subtitle: 'Prevent overwatering & root rot',
    iconKey: 'water',
    points: [
      'Stick your finger 2 inches (5 cm) into the potting mix before reaching for the watering can.',
      'Water thoroughly until droplets flow from the drainage hole, then empty the saucer after 15 minutes.',
      'Use filtered or rested tap water (sit overnight) for sensitive plants like Calathea and Peace Lily.',
      'Reduce watering frequency during cooler winter months and rainy seasons when soil dries slowly.',
      'Signs of overwatering: yellowing lower leaves, soft mushy stems, and damp heavy soil.',
      'Signs of underwatering: dry curling edges, drooping leaves that bounce back after a soak, and pulling soil.',
    ],
  ),
  CareGuideArticle(
    title: 'Sunlight & Placement',
    subtitle: 'Match every leaf to the right spot',
    iconKey: 'light',
    points: [
      'Bright Indirect Light: Place 1–2 meters from a sunny window or behind a sheer curtain.',
      'Low Light: Tolerated by Snake Plant, ZZ Plant, and Golden Pothos — growth is slower but steady.',
      'Direct Sun: Best for Aloe Vera and Jade Plant; morning sun (7–10 AM) is gentlest for foliage.',
      'Rotate pots 90° every week so all sides receive balanced daylight and avoid leaning.',
      'Pale, scorched brown patches mean too much harsh afternoon sun; leggy pale stems mean too little.',
    ],
  ),
  CareGuideArticle(
    title: 'Ideal Soil Mixes',
    subtitle: 'Drainage & airflow for healthy roots',
    iconKey: 'soil',
    points: [
      'Tropical Aroid Mix: 2 parts coco peat or potting soil + 1 part perlite + 1 part orchid bark.',
      'Succulent & Cactus Mix: 2 parts sandy potting soil + 1 part coarse river sand + 1 part perlite.',
      'Herb & Foliage Mix: Rich well-draining loamy soil with 20% vermicompost for slow steady feeding.',
      'Always use pots with drainage holes — decorative outer pots should hold an inner nursery pot.',
      'Refresh the top 1 inch of soil with fresh compost once a year to replenish organic matter.',
    ],
  ),
  CareGuideArticle(
    title: 'Natural Pest Protection',
    subtitle: 'Gentle, plant-safe home remedies',
    iconKey: 'neem',
    points: [
      'Neem Oil Spray: Mix 5 ml cold-pressed neem oil + 2 drops mild liquid soap in 1 liter warm water.',
      'Spray undersides of leaves in the evening (out of direct sunlight) once every 7–10 days if pests appear.',
      'Inspect leaf joints weekly for spider mites (fine webbing), mealybugs (white cotton tufts), or scale.',
      'Isolate any newly spotted affected plant away from healthy ones until fully clear.',
      'Good airflow and clean dust-free leaves naturally discourage pests from settling.',
    ],
  ),
  CareGuideArticle(
    title: 'Fertilizing Calendar',
    subtitle: 'Feed roots without burning them',
    iconKey: 'fertilizer',
    points: [
      'Feed actively growing indoor plants every 4–6 weeks during spring and summer.',
      'Always dilute liquid fertilizer to half-strength and pour onto damp (never bone-dry) soil.',
      'Organic options: liquid seaweed extract, diluted compost tea, or gentle vermicompost top-dressing.',
      'Never fertilize freshly repotted or stressed/sick plants — wait 4 weeks until new growth starts.',
    ],
  ),
  CareGuideArticle(
    title: 'Repotting & Pruning',
    subtitle: 'When and how to give roots space',
    iconKey: 'pot',
    points: [
      'Repot only when roots circle the bottom drainage holes or soil dries out in under 2 days.',
      'Step up just 1–2 inches wider in pot diameter — oversized pots trap excess moisture.',
      'Best time to repot is early spring or mild weather; water lightly right after settling into new soil.',
      'Always wipe pruning shears with rubbing alcohol before snipping yellow leaves or dead stems.',
    ],
  ),
];

const List<Plant> allPlants = [
  Plant(
    id: 'monstera',
    name: 'Monstera Deliciosa',
    scientificName: 'Monstera deliciosa',
    commonAlias: 'Swiss Cheese Plant',
    imageAsset: 'assets/images/monstera.jpg',
    categories: ['Indoor', 'Tropical', 'Air Purifying'],
    difficulty: 'Easy',
    origin: 'Central America',
    maxHeight: '1.5–3 m indoors',
    growthRate: 'Moderate to Fast',
    waterIntervalDays: 6,
    waterAmountMl: 350,
    waterShort: 'Every 6 days',
    waterGuide:
        'Wait until the top 2–3 inches of soil feel dry before watering. Pour slowly around the base until water exits the drainage hole, then empty the saucer after 15 minutes.',
    lightShort: 'Bright Indirect',
    lightGuide:
        'Thrives beside an east or bright north-facing window filtered by a sheer curtain. Bright indirect light encourages dramatic leaf fenestrations (splits).',
    tempRangeC: '18–29°C',
    minTempC: 18,
    maxTempC: 29,
    humidityRange: '60–80%',
    humidityGuide:
        'Loves humid tropical air. Mist lightly on dry mornings, place on a pebble water tray, or keep near other houseplants to boost ambient humidity.',
    mistIntervalDays: 3,
    fertilizeIntervalDays: 30,
    soilRecipe: '2 parts coco peat, 1 part perlite, 1 part orchid bark',
    soilGuide:
        'A chunky, airy aroid mix keeps oxygen flowing around Monstera roots while draining excess water fast.',
    fertilizerSchedule: 'Once a month (Spring–Summer)',
    fertilizerGuide:
        'Use a balanced liquid fertilizer (10-10-10 or seaweed extract) diluted to half strength on damp soil. Skip feeding in deep winter.',
    pruningGuide:
        'Trim yellowing or damaged leaves at the base with clean shears. Aerial roots can be tucked gently into the soil or trained onto a moss pole.',
    repottingGuide:
        'Repot every 1.5–2 years in spring into a container just 2 inches wider with sturdy drainage holes.',
    propagationGuide:
        'Snip a stem cutting right below a node (with at least one aerial root nub) and place in clean water, refreshing weekly until roots reach 5 cm.',
    petFriendly: false,
    petNote: 'Keep out of reach of cats and dogs; sap causes mild mouth irritation if chewed.',
    airPurifying: true,
    description:
        'An iconic tropical statement plant prized for its sculptural glossy split leaves and forgiving indoor care.',
    careTips: [
      'Wipe broad leaves monthly with a damp microfiber cloth so dust never blocks sunlight.',
      'Add a coco-coir moss pole as it grows tall to encourage larger, more deeply split leaves.',
      'Avoid harsh afternoon direct sun which scorches leaf margins brown.',
      'New leaves unfurl brighter pale green and darken steadily over 2 weeks.',
    ],
    supplies: [
      CareSupply(name: 'Chunky Aroid Soil Mix', category: 'Soil', purpose: 'Coco peat, perlite & orchid bark for fast root airflow', iconKey: 'soil'),
      CareSupply(name: 'Long-Spout Watering Can', category: 'Tool', purpose: 'Delivers water directly to the soil without wetting stems', iconKey: 'water'),
      CareSupply(name: 'Drainage Ceramic Pot', category: 'Pot', purpose: 'Prevents water pooling at the root zone', iconKey: 'pot'),
      CareSupply(name: 'Coco Coir Moss Pole', category: 'Tool', purpose: 'Supports upright climbing and bigger split leaves', iconKey: 'moss'),
      CareSupply(name: 'Fine-Mist Spray Bottle', category: 'Tool', purpose: 'Gently boosts humidity on dry mornings', iconKey: 'mist'),
      CareSupply(name: 'Soft Microfiber Cloth', category: 'Tool', purpose: 'Removes dust from broad glossy leaves', iconKey: 'cloth'),
      CareSupply(name: 'Balanced Liquid Fertilizer', category: 'Nutrient', purpose: 'Monthly nutrition during active growth', iconKey: 'fertilizer'),
      CareSupply(name: 'Cold-Pressed Neem Oil', category: 'Protection', purpose: 'Natural shield against mites and mealybugs', iconKey: 'neem'),
    ],
    problems: [
      PlantIssue(symptom: 'Yellow lower leaves', cause: 'Overwatering or poor pot drainage', fix: 'Check root soil moisture, empty saucer water, and let top 3 inches dry completely before the next soak.'),
      PlantIssue(symptom: 'No splits on new leaves', cause: 'Insufficient daylight or very young plant', fix: 'Move closer to a bright indirect window with 4–6 hours of gentle morning glow.'),
      PlantIssue(symptom: 'Brown crispy leaf edges', cause: 'Low humidity or underwatering', fix: 'Add a pebble humidity tray, mist twice weekly, and keep watering consistent.'),
      PlantIssue(symptom: 'Fine webbing under leaves', cause: 'Spider mites thriving in dry air', fix: 'Rinse leaves gently with water and spray diluted neem oil solution every 5 days until clear.'),
    ],
    seasonalCare: {
      'Summer': 'Water every 5–6 days, boost humidity, and shield from harsh midday rays.',
      'Monsoon': 'Stretch watering to every 9–10 days and ensure strong indoor airflow around leaves.',
      'Winter': 'Water every 10–14 days, pause fertilizing, and place in the brightest warm corner.',
    },
  ),
  Plant(
    id: 'snake',
    name: 'Snake Plant',
    scientificName: 'Dracaena trifasciata',
    commonAlias: 'Mother-in-Law’s Tongue',
    imageAsset: 'assets/images/snake.jpg',
    categories: ['Indoor', 'Low Light', 'Air Purifying', 'Succulents'],
    difficulty: 'Easy',
    origin: 'West Africa',
    maxHeight: '60–120 cm',
    growthRate: 'Slow',
    waterIntervalDays: 14,
    waterAmountMl: 180,
    waterShort: 'Every 2 weeks',
    waterGuide:
        'Let the entire pot dry out thoroughly between waterings. Water gently at the soil edge — never pour directly into the center leaf rosette.',
    lightShort: 'Low to Bright',
    lightGuide:
        'Adapts wonderfully to dim corners, offices, or bright sunny rooms. Brighter indirect light brings sharper golden leaf borders.',
    tempRangeC: '15–32°C',
    minTempC: 15,
    maxTempC: 32,
    humidityRange: '30–50%',
    humidityGuide:
        'Prefers dry everyday household air. No misting is needed — extra leaf moisture can trigger rot.',
    mistIntervalDays: 0,
    fertilizeIntervalDays: 45,
    soilRecipe: '2 parts cactus potting mix, 1 part perlite or coarse sand',
    soilGuide:
        'Fast-draining sandy succulent mix prevents dampness from lingering around its fleshy rhizomes.',
    fertilizerSchedule: 'Every 6–8 weeks (Warm season)',
    fertilizerGuide:
        'Feed lightly with diluted succulent fertilizer once or twice per season. Avoid overfeeding.',
    pruningGuide:
        'Cut any mushy or broken leaf cleanly at soil level with disinfected scissors. Avoid trimming healthy tips.',
    repottingGuide:
        'Enjoys being slightly snug; repot only every 2–3 years when roots press tightly against the pot walls.',
    propagationGuide:
        'Divide healthy pups with roots when repotting, or place a 10 cm leaf section (cut side down) in water or dry sandy soil.',
    petFriendly: false,
    petNote: 'Mildly toxic if ingested by pets; place on elevated stands around curious animals.',
    airPurifying: true,
    description:
        'One of the hardiest indoor plants on earth — sleek upright striped foliage that purifies air effortlessly.',
    careTips: [
      'When in doubt, wait another 4–5 days before watering.',
      'Terracotta pots are ideal because porous clay wicks away excess moisture quickly.',
      'Dust vertical blades gently with a dry soft cloth to keep stripes vibrant.',
      'Rotate quarterly so sword-shaped leaves stay tall and straight.',
    ],
    supplies: [
      CareSupply(name: 'Cactus & Succulent Soil Mix', category: 'Soil', purpose: 'Ultra-fast drainage to protect fleshy roots', iconKey: 'soil'),
      CareSupply(name: 'Terracotta Clay Pot', category: 'Pot', purpose: 'Breathable walls prevent soggy soil', iconKey: 'pot'),
      CareSupply(name: 'Soil Moisture Meter', category: 'Tool', purpose: 'Confirms deep soil is bone dry before watering', iconKey: 'meter'),
      CareSupply(name: 'Small Watering Can', category: 'Tool', purpose: 'Waters soil edge without wetting center crown', iconKey: 'water'),
      CareSupply(name: 'Soft Dusting Cloth', category: 'Tool', purpose: 'Keeps upright striped blades clean and glossy', iconKey: 'cloth'),
      CareSupply(name: 'Pruning Shears', category: 'Tool', purpose: 'Cleanly removes aged or damaged outer leaves', iconKey: 'shears'),
    ],
    problems: [
      PlantIssue(symptom: 'Soft mushy drooping leaves', cause: 'Overwatering and root rot', fix: 'Stop watering immediately, unpot to inspect roots, trim black roots, and repot in fresh dry sandy mix.'),
      PlantIssue(symptom: 'Wrinkled curled blades', cause: 'Severe dehydration after months dry', fix: 'Give one deep thorough soak and drain completely — leaves plump back up over a few days.'),
      PlantIssue(symptom: 'Leaning or flopping outward', cause: 'Low light plus soggy loose soil', fix: 'Firm soil around base, switch to a slightly heavier pot, and offer gentler daylight.'),
    ],
    seasonalCare: {
      'Summer': 'Water every 10–14 days once soil feels totally dry from top to bottom.',
      'Monsoon': 'Reduce to once every 3 weeks; damp air keeps soil wet much longer.',
      'Winter': 'Water sparingly every 3–4 weeks and keep away from icy window drafts.',
    },
  ),
  Plant(
    id: 'peace_lily',
    name: 'Peace Lily',
    scientificName: 'Spathiphyllum wallisii',
    commonAlias: 'White Sail Plant',
    imageAsset: 'assets/images/peace_lily.jpg',
    categories: ['Indoor', 'Low Light', 'Air Purifying', 'Tropical'],
    difficulty: 'Easy',
    origin: 'Tropical Americas',
    maxHeight: '45–90 cm',
    growthRate: 'Moderate',
    waterIntervalDays: 4,
    waterAmountMl: 280,
    waterShort: 'Every 4–5 days',
    waterGuide:
        'Keep soil lightly moist like a wrung-out sponge, never soggy. Peace Lily gracefully droops its leaves slightly when thirsty — a natural built-in reminder.',
    lightShort: 'Shade to Indirect',
    lightGuide:
        'Grows well in soft indoor shade, though bright indirect light produces abundant crisp white flowers.',
    tempRangeC: '18–28°C',
    minTempC: 18,
    maxTempC: 28,
    humidityRange: '50–70%',
    humidityGuide:
        'Appreciates gentle morning misting and a damp pebble tray beneath the pot in warm dry rooms.',
    mistIntervalDays: 2,
    fertilizeIntervalDays: 30,
    soilRecipe: '2 parts rich potting soil, 1 part coco peat, 1 part perlite',
    soilGuide:
        'Moisture-retentive yet airy potting mix stops roots from suffocating while staying evenly hydrated.',
    fertilizerSchedule: 'Monthly (Spring–Summer)',
    fertilizerGuide:
        'Apply diluted organic bloom or balanced liquid fertilizer monthly to encourage steady white spathes.',
    pruningGuide:
        'Snip fading green-turning flower stems down near the soil base so energy goes into fresh leaves and new buds.',
    repottingGuide:
        'Repot every 1–2 years in spring when roots fill the pot or divide dense clumps into two healthy pots.',
    propagationGuide:
        'Gently separate root crown clusters during repotting, ensuring every division has 3+ leaves and healthy white roots.',
    petFriendly: false,
    petNote: 'Keep away from pets and small children due to calcium oxalate crystals in leaves.',
    airPurifying: true,
    description:
        'Graceful dark foliage crowned with serene white blooms that visibly tell you when it is ready for a drink.',
    careTips: [
      'Use filtered or overnight-rested tap water to avoid brown leaf tips from chlorine.',
      'Wipe leaves weekly with a damp cloth to preserve deep emerald shine.',
      'Green-tinted blooms mean it is aging naturally or wants slightly brighter indirect light.',
      'Keep away from direct AC blasts or room heaters.',
    ],
    supplies: [
      CareSupply(name: 'Peat & Perlite Potting Mix', category: 'Soil', purpose: 'Holds light moisture while staying airy', iconKey: 'soil'),
      CareSupply(name: 'Filtered Water Pitcher', category: 'Tool', purpose: 'Prevents crispy brown mineral tips', iconKey: 'water'),
      CareSupply(name: 'Fine-Mist Spray Bottle', category: 'Tool', purpose: 'Refreshes humidity around blooms and tips', iconKey: 'mist'),
      CareSupply(name: 'Pebble Humidity Tray', category: 'Tool', purpose: 'Naturally lifts moisture around foliage', iconKey: 'tray'),
      CareSupply(name: 'Sharp Pruning Scissors', category: 'Tool', purpose: 'Deadheads spent flower stalks cleanly', iconKey: 'shears'),
      CareSupply(name: 'Organic Liquid Bloom Feed', category: 'Nutrient', purpose: 'Supports recurring white blooms', iconKey: 'fertilizer'),
    ],
    problems: [
      PlantIssue(symptom: 'Sudden dramatic droop', cause: 'Thirsty dry potting soil', fix: 'Water deeply right away; foliage normally perks back upright within 3–5 hours.'),
      PlantIssue(symptom: 'Crispy brown leaf tips', cause: 'Tap water fluoride/chlorine or dry air', fix: 'Switch to rested or filtered water and mist foliage twice weekly.'),
      PlantIssue(symptom: 'Lots of leaves, no white blooms', cause: 'Spot is too dark', fix: 'Shift closer to a bright east window with filtered indirect morning light.'),
    ],
    seasonalCare: {
      'Summer': 'Check soil every 3–4 days, mist regularly, and keep away from harsh heat.',
      'Monsoon': 'Ease watering to every 6–7 days and ensure saucer never holds excess rain moisture.',
      'Winter': 'Water once top 1.5 inches dry and protect from cold drafts below 15°C.',
    },
  ),
  Plant(
    id: 'fiddle_fig',
    name: 'Fiddle Leaf Fig',
    scientificName: 'Ficus lyrata',
    commonAlias: 'Banjo Fig',
    imageAsset: 'assets/images/fiddle_fig.jpg',
    categories: ['Indoor', 'Tropical'],
    difficulty: 'Attentive',
    origin: 'West Africa',
    maxHeight: '1.8–3 m indoors',
    growthRate: 'Moderate',
    waterIntervalDays: 7,
    waterAmountMl: 450,
    waterShort: 'Every 7 days',
    waterGuide:
        'Water consistently once the top 2 inches of soil feel dry. Avoid moving the pot around frequently — Ficus loves steady routines.',
    lightShort: 'Bright Filtered',
    lightGuide:
        'Requires plenty of bright indirect sunlight daily. East or bright south windows shielded by sheer curtains work wonderfully.',
    tempRangeC: '18–27°C',
    minTempC: 18,
    maxTempC: 27,
    humidityRange: '45–65%',
    humidityGuide:
        'Enjoys moderate humidity and clean dust-free foliage. Keep far from cold AC vents and heat blowers.',
    mistIntervalDays: 4,
    fertilizeIntervalDays: 30,
    soilRecipe: '2 parts quality potting mix, 1 part bark, 1 part perlite',
    soilGuide:
        'Well-draining indoor tree mix prevents root stagnation while anchoring its tall trunk firmly.',
    fertilizerSchedule: 'Monthly (Growing season)',
    fertilizerGuide:
        'Use a gentle nitrogen-rich foliage liquid feed at half strength every 4 weeks in spring and summer.',
    pruningGuide:
        'Trim crossed or bottom yellowing leaves with sanitized shears; wear gloves since white milky sap can irritate skin.',
    repottingGuide:
        'Repot every 1.5–2 years in mild spring weather when roots circle densely at the bottom.',
    propagationGuide:
        'Propagate a leafy stem cutting with 2 nodes in warm water under bright indirect light; roots appear in 4–6 weeks.',
    petFriendly: false,
    petNote: 'Sap can irritate skin and pets if chewed; clean hands after pruning.',
    airPurifying: true,
    description:
        'An architectural indoor favorite with dramatic violin-shaped leaves that turns any bright room into a serene sanctuary.',
    careTips: [
      'Gently wipe every large leaf every two weeks so pores breathe and photosynthesize easily.',
      'Rotate 90° every watering day for a straight, balanced tree trunk.',
      'Pick one bright spot and leave it there — moving causes temporary leaf drop.',
      'Lightly shake the trunk once a week to mimic outdoor wind and strengthen stems.',
    ],
    supplies: [
      CareSupply(name: 'Fast-Draining Tree Soil Mix', category: 'Soil', purpose: 'Supports strong deep root aeration', iconKey: 'soil'),
      CareSupply(name: 'Heavy Weighted Pot', category: 'Pot', purpose: 'Keeps tall stems stable with drainage holes', iconKey: 'pot'),
      CareSupply(name: 'Soil Moisture Meter', category: 'Tool', purpose: 'Tracks deep moisture accurately between waterings', iconKey: 'meter'),
      CareSupply(name: 'Gardening Gloves', category: 'Protection', purpose: 'Shields skin from sticky white fig sap while pruning', iconKey: 'gloves'),
      CareSupply(name: 'Soft Leaf-Cleaning Cloth', category: 'Tool', purpose: 'Polishes big violin-shaped leaves cleanly', iconKey: 'cloth'),
      CareSupply(name: 'Liquid Foliage Fertilizer', category: 'Nutrient', purpose: 'Encourages lush new glossy growth', iconKey: 'fertilizer'),
    ],
    problems: [
      PlantIssue(symptom: 'Sudden dropping of healthy leaves', cause: 'Drafts, relocating pot, or temperature swing', fix: 'Keep in one steady bright draft-free spot and stay calm with watering until it adjusts.'),
      PlantIssue(symptom: 'Dark brown spots near edges', cause: 'Overwatering or root rot', fix: 'Allow deeper soil to dry out, inspect drainage hole, and remove soggy bottom saucer water.'),
      PlantIssue(symptom: 'Reddish speckles on new baby leaves', cause: 'Edema from irregular watering', fix: 'Keep a steady gentle watering rhythm — spots fade naturally as the leaf matures.'),
    ],
    seasonalCare: {
      'Summer': 'Check soil weekly, wipe leaves from dust, and avoid harsh glass window heat.',
      'Monsoon': 'Stretch watering intervals to 9–10 days and ensure open cross-ventilation.',
      'Winter': 'Water every 10–14 days, pause fertilizing, and maximize soft winter sunlight.',
    },
  ),
  Plant(
    id: 'pothos',
    name: 'Golden Pothos',
    scientificName: 'Epipremnum aureum',
    commonAlias: 'Money Plant',
    imageAsset: 'assets/images/pothos.jpg',
    categories: ['Indoor', 'Low Light', 'Air Purifying', 'Trailing'],
    difficulty: 'Easy',
    origin: 'Moorea, French Polynesia',
    maxHeight: 'Trails up to 3 m',
    growthRate: 'Fast',
    waterIntervalDays: 6,
    waterAmountMl: 220,
    waterShort: 'Every 5–7 days',
    waterGuide:
        'Water when the top 1–2 inches of soil feel dry or leaves slightly curl downward. Resilient and forgiving even if you miss a day.',
    lightShort: 'Low to Bright',
    lightGuide:
        'Thrives almost anywhere from dim hallways to sunny shelves. Brighter indirect light gives richer golden leaf marbling.',
    tempRangeC: '17–30°C',
    minTempC: 17,
    maxTempC: 30,
    humidityRange: '40–65%',
    humidityGuide:
        'Comfortable in standard indoor humidity. Occasional misting keeps trailing tips plump and radiant.',
    mistIntervalDays: 4,
    fertilizeIntervalDays: 30,
    soilRecipe: '2 parts potting mix, 1 part coco peat, 1 part perlite',
    soilGuide:
        'Light breathable indoor potting mix keeps fast-growing trailing roots healthy.',
    fertilizerSchedule: 'Monthly (Spring–Summer)',
    fertilizerGuide:
        'Half-strength balanced liquid feed once a month fuels lush trailing vines.',
    pruningGuide:
        'Pinch or trim trailing vines just past a leaf node anytime to encourage fuller, bushier growth from the top.',
    repottingGuide:
        'Repot every 1.5–2 years when roots peek out of the drainage holes or vines slow down.',
    propagationGuide:
        'Cut a vine section containing 2–3 brown nodes, pop it into a glass of clean water, and watch white roots emerge in 7–14 days.',
    petFriendly: false,
    petNote: 'Keep hanging vines elevated away from curious cats and dogs.',
    airPurifying: true,
    description:
        'Beloved cascading Money Plant with luminous heart-shaped golden-green leaves that flourishes effortlessly in homes and offices.',
    careTips: [
      'Trim bare long stems to trigger fuller branching from the base pot.',
      'Easily grows in soil pots or decorative glass water jars (change water weekly).',
      'Direct harsh sun bleaches golden variegation — stick to soft filtered light.',
      'Propagated cuttings can be planted right back into the same pot for extra volume.',
    ],
    supplies: [
      CareSupply(name: 'All-Purpose Indoor Soil Mix', category: 'Soil', purpose: 'Balanced moisture and quick airflow', iconKey: 'soil'),
      CareSupply(name: 'Narrow-Spout Watering Can', category: 'Tool', purpose: 'Reaches soil cleanly beneath trailing vines', iconKey: 'water'),
      CareSupply(name: 'Clean Pruning Shears', category: 'Tool', purpose: 'Trims vines for fuller branching & cuttings', iconKey: 'shears'),
      CareSupply(name: 'Coco Pole or Wall Clips', category: 'Tool', purpose: 'Guides climbing vines cleanly', iconKey: 'moss'),
      CareSupply(name: 'Liquid Foliage Feed', category: 'Nutrient', purpose: 'Maintains bright golden leaf marbling', iconKey: 'fertilizer'),
      CareSupply(name: 'Neem Oil Spray', category: 'Protection', purpose: 'Keeps undersides safe from mealybugs', iconKey: 'neem'),
    ],
    problems: [
      PlantIssue(symptom: 'Yellowing leaves near soil', cause: 'Overwatering or dark damp corner', fix: 'Wait until soil dries halfway down before watering again and empty saucers.'),
      PlantIssue(symptom: 'Variegated leaves turning plain green', cause: 'Not enough light', fix: 'Move near a brighter window for gentle filtered daylight.'),
      PlantIssue(symptom: 'Long bare stems with few leaves', cause: 'Natural aging or dim placement', fix: 'Prune back leggy ends and root the cuttings in water to replant into the top.'),
    ],
    seasonalCare: {
      'Summer': 'Water every 5–6 days; mist leaves gently during dry heatwaves.',
      'Monsoon': 'Water every 8–10 days and keep hanging vines out of torrential rain.',
      'Winter': 'Water every 10–12 days and pause monthly fertilizer until spring warmth returns.',
    },
  ),
  Plant(
    id: 'zz',
    name: 'ZZ Plant',
    scientificName: 'Zamioculcas zamiifolia',
    commonAlias: 'Eternity Plant',
    imageAsset: 'assets/images/zz.jpg',
    categories: ['Indoor', 'Low Light', 'Air Purifying', 'Succulents'],
    difficulty: 'Easy',
    origin: 'Eastern Africa',
    maxHeight: '60–90 cm',
    growthRate: 'Slow',
    waterIntervalDays: 16,
    waterAmountMl: 180,
    waterShort: 'Every 2–3 weeks',
    waterGuide:
        'Thick underground rhizomes store water like potatoes. Let soil dry out almost completely between deep waterings.',
    lightShort: 'Low to Bright',
    lightGuide:
        'Tolerates low office lighting effortlessly and grows steadily under bright indirect light.',
    tempRangeC: '16–30°C',
    minTempC: 16,
    maxTempC: 30,
    humidityRange: '30–50%',
    humidityGuide:
        'Adapts easily to dry air-conditioned spaces with zero extra humidity care.',
    mistIntervalDays: 0,
    fertilizeIntervalDays: 60,
    soilRecipe: '2 parts potting soil, 1 part perlite, 1 part coarse sand',
    soilGuide:
        'Light gritty draining mix keeps water from pooling around its moisture-storing rhizomes.',
    fertilizerSchedule: 'Every 2 months (Spring–Summer)',
    fertilizerGuide:
        'Feed sparingly at half strength — ZZ naturally thrives on minimal nutrients.',
    pruningGuide:
        'Snip yellowed stems flush with the soil surface using clean shears.',
    repottingGuide:
        'Only repot every 2–3 years when underground bulbs bulge firmly against the pot sides.',
    propagationGuide:
        'Propagate single leaflets or stem cuttings in moist sandy mix — be patient as tubers form over 2–4 months.',
    petFriendly: false,
    petNote: 'Keep away from pets and children; toxic if chewed or swallowed.',
    airPurifying: true,
    description:
        'Ultra-polished symmetrical emerald stems built to look thriving even on busy schedules and low-light corners.',
    careTips: [
      'Overwatering is the #1 mistake — err on the dry side every time.',
      'Wipe waxy oval leaflets gently with a soft damp cloth for mirror-like shine.',
      'New bright lime shoots darken into deep glossy emerald over several weeks.',
      'Avoid direct harsh midday window sun which scorches waxy leaflets.',
    ],
    supplies: [
      CareSupply(name: 'Gritty Well-Draining Mix', category: 'Soil', purpose: 'Protects underground rhizomes from rot', iconKey: 'soil'),
      CareSupply(name: 'Drainage Pot', category: 'Pot', purpose: 'Ensures zero trapped moisture below bulbs', iconKey: 'pot'),
      CareSupply(name: 'Soil Moisture Meter', category: 'Tool', purpose: 'Confirms deep pot dryness before watering', iconKey: 'meter'),
      CareSupply(name: 'Soft Microfiber Cloth', category: 'Tool', purpose: 'Brings out natural mirror-like leaf gloss', iconKey: 'cloth'),
      CareSupply(name: 'Clean Shears', category: 'Tool', purpose: 'Removes aging outer stalks cleanly', iconKey: 'shears'),
    ],
    problems: [
      PlantIssue(symptom: 'Yellowing stalks & wrinkled base', cause: 'Too much water', fix: 'Unpot immediately, trim soft rotting rhizomes, air-dry briefly, and pot into fresh dry mix.'),
      PlantIssue(symptom: 'Slow or zero new shoots', cause: 'Very dim light or winter dormancy', fix: 'Totally normal in winter — brighter indirect light sparks fresh spring stalks.'),
    ],
    seasonalCare: {
      'Summer': 'Water every 14–16 days after confirming soil is completely dry.',
      'Monsoon': 'Stretch watering to once every 3–4 weeks.',
      'Winter': 'Water once a month and leave in a warm calm spot.',
    },
  ),
  Plant(
    id: 'aloe',
    name: 'Aloe Vera',
    scientificName: 'Aloe barbadensis miller',
    commonAlias: 'Medicinal Aloe',
    imageAsset: 'assets/images/aloe.jpg',
    categories: ['Indoor', 'Succulents', 'Air Purifying'],
    difficulty: 'Easy',
    origin: 'Arabian Peninsula',
    maxHeight: '30–60 cm',
    growthRate: 'Slow to Moderate',
    waterIntervalDays: 14,
    waterAmountMl: 140,
    waterShort: 'Every 2 weeks',
    waterGuide:
        'Follow the “soak and dry” rule: drench the pot deeply, let all excess drain away, then wait until soil is completely bone-dry before the next drink.',
    lightShort: 'Bright Sunny',
    lightGuide:
        'Loves sunny window sills or bright balconies with gentle morning sun (4–6 hours). Gradually introduce stronger afternoon sun.',
    tempRangeC: '13–32°C',
    minTempC: 13,
    maxTempC: 32,
    humidityRange: '25–45%',
    humidityGuide:
        'Thrives in warm dry air. Never mist Aloe Vera foliage.',
    mistIntervalDays: 0,
    fertilizeIntervalDays: 60,
    soilRecipe: '2 parts cactus mix, 1 part coarse river sand, 1 part perlite',
    soilGuide:
        'Sandy, gravelly, rapid-draining soil mirrors arid native hillsides.',
    fertilizerSchedule: 'Once every 2 months (Warm season)',
    fertilizerGuide:
        'Apply very diluted succulent fertilizer sparingly in spring and summer only.',
    pruningGuide:
        'Harvest mature lower outer leaves cleanly near the base whenever needed for soothing gel.',
    repottingGuide:
        'Repot every 2 years into a wider terracotta pot when side offsets (“pups”) crowd the rim.',
    propagationGuide:
        'Gently separate rooted baby pups from the base, let cut ends callus for 24 hours, and plant in dry sandy soil.',
    petFriendly: false,
    petNote: 'Outer green latex sap can upset pets’ stomachs if chewed.',
    airPurifying: true,
    description:
        'A timeless sun-loving succulent packed with thick soothing gel leaves and super simple low-water care.',
    careTips: [
      'Firm plump leaves mean healthy hydration; thin curled leaves mean it is thirsty.',
      'Terracotta pots prevent root rot by pulling dampness naturally out of soil.',
      'Avoid pouring water into the leaf rosette crevices where moisture sits.',
      'Reddish-brown leaf tips mean intense midday sun — shift slightly back from harsh glass.',
    ],
    supplies: [
      CareSupply(name: 'Sandy Cactus Soil Mix', category: 'Soil', purpose: 'Mimics natural arid fast-draining earth', iconKey: 'soil'),
      CareSupply(name: 'Unglazed Terracotta Pot', category: 'Pot', purpose: 'Lets excess moisture evaporate rapidly', iconKey: 'pot'),
      CareSupply(name: 'Precision Watering Bottle', category: 'Tool', purpose: 'Keeps rosette center completely dry', iconKey: 'water'),
      CareSupply(name: 'Soil Moisture Meter', category: 'Tool', purpose: 'Eliminates guesswork on deep dryness', iconKey: 'meter'),
      CareSupply(name: 'Diluted Succulent Feed', category: 'Nutrient', purpose: 'Light seasonal boost without burning', iconKey: 'fertilizer'),
    ],
    problems: [
      PlantIssue(symptom: 'Soft translucent drooping leaves', cause: 'Overwatering', fix: 'Stop watering, remove from wet soil, let roots dry 2 days, and repot in dry terracotta.'),
      PlantIssue(symptom: 'Brownish-red stress tint', cause: 'Sudden harsh afternoon sunlight', fix: 'Give softer morning sun or dappled shade during peak heat.'),
      PlantIssue(symptom: 'Stretching pale flat leaves', cause: 'Insufficient sunlight', fix: 'Move steadily toward a brighter window or sunny balcony edge.'),
    ],
    seasonalCare: {
      'Summer': 'Water every 10–14 days and shield from scorching 40°C+ afternoon glare.',
      'Monsoon': 'Move undercover out of heavy rains; water once every 3–4 weeks.',
      'Winter': 'Water once every 3–4 weeks and protect from cold night frost.',
    },
  ),
  Plant(
    id: 'areca_palm',
    name: 'Areca Palm',
    scientificName: 'Dypsis lutescens',
    commonAlias: 'Butterfly Palm',
    imageAsset: 'assets/images/areca_palm.jpg',
    categories: ['Indoor', 'Tropical', 'Air Purifying', 'Pet Friendly'],
    difficulty: 'Moderate',
    origin: 'Madagascar',
    maxHeight: '1.5–2.5 m indoors',
    growthRate: 'Moderate',
    waterIntervalDays: 5,
    waterAmountMl: 380,
    waterShort: 'Every 4–6 days',
    waterGuide:
        'Keep soil evenly slightly moist in warm months, allowing the top inch to dry before watering. Prefers filtered or rested water.',
    lightShort: 'Bright Indirect',
    lightGuide:
        'Loves airy bright rooms beside filtered windows. Avoid harsh scorching direct sun which yellows feathery fronds.',
    tempRangeC: '18–28°C',
    minTempC: 18,
    maxTempC: 28,
    humidityRange: '55–75%',
    humidityGuide:
        'Acts as a natural indoor humidifier — mist feathery fronds lightly every few days in dry heat.',
    mistIntervalDays: 2,
    fertilizeIntervalDays: 30,
    soilRecipe: '2 parts potting mix, 1 part coco peat, 1 part coarse perlite',
    soilGuide:
        'Light breathable tropical mix stops waterlogging around fibrous palm roots.',
    fertilizerSchedule: 'Monthly (Spring–Summer)',
    fertilizerGuide:
        'Apply a gentle balanced liquid palm fertilizer diluted to half strength once a month.',
    pruningGuide:
        'Only trim completely dried brown fronds near the base. Snip tiny brown tips neatly at an angle without cutting green tissue.',
    repottingGuide:
        'Repot every 2 years in spring; avoid overly deep oversized pots.',
    propagationGuide:
        'Divide natural clustered stems with attached roots during spring repotting.',
    petFriendly: true,
    petNote: '100% safe and non-toxic for cats, dogs, and family homes.',
    airPurifying: true,
    description:
        'Graceful arching tropical fronds that bring resort-like freshness, clean air, and complete pet safety indoors.',
    careTips: [
      'Use rested tap water or rainwater to prevent crispy salt-burn tips.',
      'Gentle shower rinses every month wash away dust and prevent spider mites.',
      'Allow healthy green-yellow new spears to unfurl naturally without pulling.',
      'Keep away from cold air conditioner vents.',
    ],
    supplies: [
      CareSupply(name: 'Tropical Palm Soil Mix', category: 'Soil', purpose: 'Even moisture paired with steady aeration', iconKey: 'soil'),
      CareSupply(name: 'Fine-Mist Spray Bottle', category: 'Tool', purpose: 'Keeps feathery fronds fresh and mite-free', iconKey: 'mist'),
      CareSupply(name: 'Rested Water Can', category: 'Tool', purpose: 'Reduces mineral salt buildup and tip burn', iconKey: 'water'),
      CareSupply(name: 'Pebble Humidity Tray', category: 'Tool', purpose: 'Lifts indoor air moisture around base', iconKey: 'tray'),
      CareSupply(name: 'Neem Oil Protection Spray', category: 'Protection', purpose: 'Stops dry-air spider mites naturally', iconKey: 'neem'),
      CareSupply(name: 'Balanced Liquid Palm Feed', category: 'Nutrient', purpose: 'Keeps fronds lush deep emerald', iconKey: 'fertilizer'),
    ],
    problems: [
      PlantIssue(symptom: 'Crispy brown frond tips', cause: 'Dry air or mineral-rich tap water', fix: 'Switch to filtered/rested water, increase misting, and use a pebble tray.'),
      PlantIssue(symptom: 'Pale yellowing fronds', cause: 'Too much direct sun or overwatering', fix: 'Move to softer filtered light and let top inch of soil dry before next drink.'),
    ],
    seasonalCare: {
      'Summer': 'Water every 4–5 days and mist fronds gently on dry mornings.',
      'Monsoon': 'Water every 7–8 days and let natural humidity pamper fronds.',
      'Winter': 'Water once top 2 inches dry; hold off on fertilizing.',
    },
  ),
  Plant(
    id: 'rubber',
    name: 'Rubber Plant',
    scientificName: 'Ficus elastica',
    commonAlias: 'Burgundy Rubber Tree',
    imageAsset: 'assets/images/rubber.jpg',
    categories: ['Indoor', 'Air Purifying', 'Tropical'],
    difficulty: 'Easy',
    origin: 'Southeast Asia',
    maxHeight: '1.8–3 m indoors',
    growthRate: 'Moderate',
    waterIntervalDays: 7,
    waterAmountMl: 340,
    waterShort: 'Every 7 days',
    waterGuide:
        'Water thoroughly when the top 1–2 inches of soil feel dry. Avoid soggy standing saucers.',
    lightShort: 'Bright Indirect',
    lightGuide:
        'Bright indirect daylight keeps deep burgundy-emerald color rich. Too little light causes slower growth and paler tones.',
    tempRangeC: '16–29°C',
    minTempC: 16,
    maxTempC: 29,
    humidityRange: '45–60%',
    humidityGuide:
        'Comfortable in typical homes; misting occasionally helps keep broad leaves supple.',
    mistIntervalDays: 5,
    fertilizeIntervalDays: 30,
    soilRecipe: '2 parts potting mix, 1 part perlite, 1 part bark or coco chips',
    soilGuide:
        'Chunky indoor mix prevents compaction and keeps deep woody roots oxygenated.',
    fertilizerSchedule: 'Monthly (Spring–Summer)',
    fertilizerGuide:
        'Feed monthly with half-strength balanced foliage liquid fertilizer on damp soil.',
    pruningGuide:
        'Pinch top growth bud to encourage side branching. Dab freshly cut sap lightly with a damp paper towel.',
    repottingGuide:
        'Repot every 1.5–2 years once roots tightly fill the pot.',
    propagationGuide:
        'Take a stem cutting with 2 leaves and 1 node; dip cut briefly in water to seal sap, then root in damp perlite or water.',
    petFriendly: false,
    petNote: 'Milky white sap irritates skin and pets if swallowed.',
    airPurifying: true,
    description:
        'Dramatic thick leathery leaves tinted deep green and burgundy with effortless structure and resilience.',
    careTips: [
      'Clean thick leaves regularly with a damp soft cloth — skip commercial leaf shine sprays.',
      'Rotate monthly for straight balanced vertical growth.',
      'Wear gloves when pruning so sticky white latex stays off hands.',
      'Gentle morning rays are great; avoid harsh midday glass heat.',
    ],
    supplies: [
      CareSupply(name: 'Chunky Indoor Tree Soil', category: 'Soil', purpose: 'Balanced moisture and airflow for roots', iconKey: 'soil'),
      CareSupply(name: 'Soft Microfiber Cloth', category: 'Tool', purpose: 'Keeps thick glossy burgundy leaves spotless', iconKey: 'cloth'),
      CareSupply(name: 'Gardening Gloves', category: 'Protection', purpose: 'Protects skin from milky latex during pruning', iconKey: 'gloves'),
      CareSupply(name: 'Pruning Shears', category: 'Tool', purpose: 'Shapes upright branching cleanly', iconKey: 'shears'),
      CareSupply(name: 'Drainage Ceramic Pot', category: 'Pot', purpose: 'Prevents soggy roots at base', iconKey: 'pot'),
      CareSupply(name: 'Liquid Foliage Fertilizer', category: 'Nutrient', purpose: 'Powers glossy new red-sheathed leaves', iconKey: 'fertilizer'),
    ],
    problems: [
      PlantIssue(symptom: 'Drooping lower leaves', cause: 'Thirsty soil or cold sudden draft', fix: 'Check deep moisture and water thoroughly if dry; avoid AC vents.'),
      PlantIssue(symptom: 'Yellowing falling leaves', cause: 'Overwatering', fix: 'Pause watering until top 2–3 inches feel dry and check drainage holes.'),
      PlantIssue(symptom: 'Tiny white sticky dots', cause: 'Scale or mealybugs', fix: 'Wipe affected spots gently with a neem oil soaked cotton swab.'),
    ],
    seasonalCare: {
      'Summer': 'Water every 6–7 days and keep leaves clean of dust.',
      'Monsoon': 'Water every 10 days; reduce indoor dampness around base.',
      'Winter': 'Water every 12–14 days and skip fertilizer until spring.',
    },
  ),
  Plant(
    id: 'spider',
    name: 'Spider Plant',
    scientificName: 'Chlorophytum comosum',
    commonAlias: 'Ribbon Plant',
    imageAsset: 'assets/images/spider.jpg',
    categories: ['Indoor', 'Air Purifying', 'Pet Friendly', 'Trailing'],
    difficulty: 'Easy',
    origin: 'South Africa',
    maxHeight: '30–45 cm (plus trailers)',
    growthRate: 'Fast',
    waterIntervalDays: 5,
    waterAmountMl: 200,
    waterShort: 'Every 5 days',
    waterGuide:
        'Water when top inch of soil dries slightly. Avoid letting soil stay swampy or bone-dry for too long.',
    lightShort: 'Bright Indirect',
    lightGuide:
        'Loves cheerful filtered light, which triggers cascading runners full of cute baby plantlets (“spiderettes”).',
    tempRangeC: '15–28°C',
    minTempC: 15,
    maxTempC: 28,
    humidityRange: '40–65%',
    humidityGuide:
        'Comfortable indoors; light misting prevents brown crispy leaf tips.',
    mistIntervalDays: 3,
    fertilizeIntervalDays: 30,
    soilRecipe: '2 parts potting mix, 1 part coco peat, 1 part perlite',
    soilGuide:
        'Airy general-purpose indoor mix keeps fleshy tuberous white roots happy.',
    fertilizerSchedule: 'Monthly (Spring–Summer)',
    fertilizerGuide:
        'Dilute balanced liquid fertilizer to half strength once monthly — overfeeding browns tips.',
    pruningGuide:
        'Trim brown tips along the leaf shape with clean scissors; leave healthy green baby plantlets dangling or pot them up.',
    repottingGuide:
        'Repot every 1–2 years once thick white roots begin pushing upward near the soil rim.',
    propagationGuide:
        'Snip a baby plantlet with root nubs and set its base in water for 7 days — or plant straight into damp potting soil.',
    petFriendly: true,
    petNote: 'Completely non-toxic and friendly for pets and kids.',
    airPurifying: true,
    description:
        'Cheerful striped arching foliage that naturally purifies air and multiplies happily with hanging baby spiderettes.',
    careTips: [
      'Use rested or filtered water to keep striped leaf tips clean and green.',
      'Slightly snug pots encourage faster blooming and more baby runners.',
      'Looks stunning in bright hanging planters or high open bookshelves.',
    ],
    supplies: [
      CareSupply(name: 'Airy Indoor Potting Mix', category: 'Soil', purpose: 'Supports fleshy white tuberous roots', iconKey: 'soil'),
      CareSupply(name: 'Filtered Watering Can', category: 'Tool', purpose: 'Prevents fluoride brown leaf tips', iconKey: 'water'),
      CareSupply(name: 'Fine-Mist Bottle', category: 'Tool', purpose: 'Keeps ribbon foliage crisp and bright', iconKey: 'mist'),
      CareSupply(name: 'Trimming Scissors', category: 'Tool', purpose: 'Snips baby plantlets cleanly for propagation', iconKey: 'shears'),
      CareSupply(name: 'Gentle Liquid Plant Food', category: 'Nutrient', purpose: 'Light monthly nourishment without burn', iconKey: 'fertilizer'),
    ],
    problems: [
      PlantIssue(symptom: 'Brown dry leaf tips', cause: 'Hard tap water fluoride or fertilizer salts', fix: 'Switch to filtered/rain water and flush soil cleanly once a month.'),
      PlantIssue(symptom: 'Pale washed-out leaves', cause: 'Too much harsh direct sun', fix: 'Move back into softer indirect window light.'),
    ],
    seasonalCare: {
      'Summer': 'Water every 4–5 days and mist gently during dry spells.',
      'Monsoon': 'Water every 7–8 days; shield hanging pots from heavy driving rain.',
      'Winter': 'Water once top 2 inches dry and pause fertilizing.',
    },
  ),
  Plant(
    id: 'jade',
    name: 'Jade Plant',
    scientificName: 'Crassula ovata',
    commonAlias: 'Lucky Money Tree',
    imageAsset: 'assets/images/jade.jpg',
    categories: ['Indoor', 'Succulents'],
    difficulty: 'Easy',
    origin: 'South Africa',
    maxHeight: '60–100 cm indoors',
    growthRate: 'Slow',
    waterIntervalDays: 12,
    waterAmountMl: 150,
    waterShort: 'Every 10–14 days',
    waterGuide:
        'Check leaf plumpness: only water when soil is thoroughly dry and leaves feel slightly softer instead of firm and glossy.',
    lightShort: 'Bright Sunny',
    lightGuide:
        'Needs at least 4 hours of bright indirect or gentle direct morning sun to stay compact and woody.',
    tempRangeC: '15–30°C',
    minTempC: 15,
    maxTempC: 30,
    humidityRange: '25–45%',
    humidityGuide:
        'Thrives in dry indoor air. Never mist leaves to keep stems rot-free.',
    mistIntervalDays: 0,
    fertilizeIntervalDays: 60,
    soilRecipe: '2 parts succulent mix, 1 part perlite, 1 part coarse sand',
    soilGuide:
        'Gritty breathable soil lets excess water rush straight out the bottom hole.',
    fertilizerSchedule: 'Every 2 months (Spring–Summer)',
    fertilizerGuide:
        'Lightly feed with half-strength succulent fertilizer during active warm months only.',
    pruningGuide:
        'Pinch soft outer tips cleanly above a leaf pair to build a charming bonsai-like woody canopy.',
    repottingGuide:
        'Repot every 2–3 years into a sturdy shallow terracotta pot slightly wider than the previous one.',
    propagationGuide:
        'Let a snapped leaf or stem cutting dry/callus for 2–3 days, then rest on dry sandy soil until tiny pink roots sprout.',
    petFriendly: false,
    petNote: 'Mildly toxic if ingested by pets; keep high on sunny shelves.',
    airPurifying: false,
    description:
        'A sculptural miniature succulent tree symbolizing calm and steady growth, with shiny rounded leaves and woody trunks.',
    careTips: [
      'A subtle crimson-red rim around leaf edges shows happy sunlight.',
      'Gentle morning sun prevents stretched weak stems.',
      'Rotate weekly so the mini tree canopy stays symmetrical.',
    ],
    supplies: [
      CareSupply(name: 'Cactus & Perlite Mix', category: 'Soil', purpose: 'Prevents root rot around woody stem base', iconKey: 'soil'),
      CareSupply(name: 'Breathable Terracotta Pot', category: 'Pot', purpose: 'Weighted base stabilizes top-heavy canopy', iconKey: 'pot'),
      CareSupply(name: 'Soil Moisture Meter', category: 'Tool', purpose: 'Stops accidental overwatering', iconKey: 'meter'),
      CareSupply(name: 'Precision Shears', category: 'Tool', purpose: 'Shapes neat bonsai-style branches', iconKey: 'shears'),
      CareSupply(name: 'Diluted Succulent Feed', category: 'Nutrient', purpose: 'Gentle seasonal trace mineral support', iconKey: 'fertilizer'),
    ],
    problems: [
      PlantIssue(symptom: 'Soft dropping plump leaves', cause: 'Overwatering', fix: 'Hold water until soil is bone dry and ensure open drainage holes.'),
      PlantIssue(symptom: 'Shriveled thin puckered leaves', cause: 'Underwatering', fix: 'Give a deep thorough soak and let fully drain; leaves firm up within 48 hours.'),
      PlantIssue(symptom: 'White cottony dots on joints', cause: 'Mealybugs', fix: 'Dab spots directly with a rubbing-alcohol cotton swab and isolate briefly.'),
    ],
    seasonalCare: {
      'Summer': 'Water every 10–12 days and protect from harsh afternoon heatwaves.',
      'Monsoon': 'Reduce watering to every 3 weeks and keep under dry roof shelter.',
      'Winter': 'Water once a month in bright cool sun to encourage rest.',
    },
  ),
  Plant(
    id: 'fern',
    name: 'Boston Fern',
    scientificName: 'Nephrolepis exaltata',
    commonAlias: 'Sword Fern',
    imageAsset: 'assets/images/fern.jpg',
    categories: ['Indoor', 'Tropical', 'Air Purifying', 'Pet Friendly'],
    difficulty: 'Moderate',
    origin: 'Tropical Regions Worldwide',
    maxHeight: '45–90 cm wide',
    growthRate: 'Moderate to Fast',
    waterIntervalDays: 3,
    waterAmountMl: 280,
    waterShort: 'Every 3–4 days',
    waterGuide:
        'Keep soil consistently evenly damp (never bone-dry, never muddy waterlogged). Check with your fingertip every 2–3 days.',
    lightShort: 'Bright Filtered',
    lightGuide:
        'Loves gentle soft indirect light near shaded east or north windows. Direct hot sun crisps delicate fronds fast.',
    tempRangeC: '16–26°C',
    minTempC: 16,
    maxTempC: 26,
    humidityRange: '60–85%',
    humidityGuide:
        'A true humidity lover — mist generously every 1–2 days or keep on a wide damp pebble tray or bright bathroom shelf.',
    mistIntervalDays: 1,
    fertilizeIntervalDays: 30,
    soilRecipe: '2 parts coco peat, 1 part compost-rich potting mix, 1 part perlite',
    soilGuide:
        'Fluffy moisture-holding organic soil mimics lush forest floors.',
    fertilizerSchedule: 'Monthly (Spring–Summer)',
    fertilizerGuide:
        'Apply very gentle diluted organic foliage fertilizer once a month so roots never burn.',
    pruningGuide:
        'Snip fully brown dried fronds cleanly at the base to make room for fresh coiled fiddleheads.',
    repottingGuide:
        'Repot every spring when fronds overcrowd the rim, lifting gently without breaking delicate center curls.',
    propagationGuide:
        'Split the root ball gently with hands during spring repotting into two damp pots.',
    petFriendly: true,
    petNote: 'Completely safe and non-toxic for cats, dogs, and kids.',
    airPurifying: true,
    description:
        'Soft cascading emerald plumes that feel like bringing a quiet lush forest corner straight indoors.',
    careTips: [
      'A bright humid bathroom or shaded balcony makes Boston Fern explode with fresh fronds.',
      'Gentle daily misting prevents indoor shedding and crispy edges.',
      'Never let the pot sit fully dry — roots stress rapidly.',
    ],
    supplies: [
      CareSupply(name: 'Moisture-Retaining Coco Mix', category: 'Soil', purpose: 'Holds steady gentle dampness for fine roots', iconKey: 'soil'),
      CareSupply(name: 'Fine-Mist Spray Bottle', category: 'Tool', purpose: 'Daily humidity boost keeps fronds soft', iconKey: 'mist'),
      CareSupply(name: 'Wide Pebble Humidity Tray', category: 'Tool', purpose: 'Creates constant gentle damp microclimate', iconKey: 'tray'),
      CareSupply(name: 'Rested Water Can', category: 'Tool', purpose: 'Water evenly around full root circle', iconKey: 'water'),
      CareSupply(name: 'Fine Trimming Scissors', category: 'Tool', purpose: 'Removes dry brittle fronds cleanly', iconKey: 'shears'),
    ],
    problems: [
      PlantIssue(symptom: 'Dropping dry brown fronds', cause: 'Low humidity or dry soil', fix: 'Soak pot thoroughly in room-temp water for 10 min, drain well, and mist daily.'),
      PlantIssue(symptom: 'Pale bleached spots', cause: 'Too much direct sun', fix: 'Move back into dappled bright shade behind a sheer curtain.'),
    ],
    seasonalCare: {
      'Summer': 'Check soil every 2–3 days and mist daily during warm dry afternoons.',
      'Monsoon': 'Natural humidity is paradise — water only when top layer feels slightly light.',
      'Winter': 'Keep away from heaters and mist every other day to combat dry indoor heat.',
    },
  ),
  Plant(
    id: 'calathea',
    name: 'Calathea Orbifolia',
    scientificName: 'Goeppertia orbifolia',
    commonAlias: 'Prayer Plant',
    imageAsset: 'assets/images/calathea.jpg',
    categories: ['Indoor', 'Tropical', 'Pet Friendly'],
    difficulty: 'Attentive',
    origin: 'Bolivia',
    maxHeight: '60–90 cm',
    growthRate: 'Moderate',
    waterIntervalDays: 4,
    waterAmountMl: 260,
    waterShort: 'Every 4–5 days',
    waterGuide:
        'Use filtered, rainwater, or overnight-rested water only. Keep soil softly damp — never soggy and never completely dry.',
    lightShort: 'Gentle Indirect',
    lightGuide:
        'Soft dappled indirect light keeps silvery green stripes crisp and vivid. Harsh direct rays fade and curl margins.',
    tempRangeC: '18–26°C',
    minTempC: 18,
    maxTempC: 26,
    humidityRange: '60–80%',
    humidityGuide:
        'Thrives on gentle moisture. Group beside other tropical plants or rest on a wide pebble humidity tray.',
    mistIntervalDays: 2,
    fertilizeIntervalDays: 35,
    soilRecipe: '2 parts coco peat, 1 part perlite, 1 part worm castings or bark',
    soilGuide:
        'Fluffy lightly acidic mix keeps sensitive roots comfortable and breathing.',
    fertilizerSchedule: 'Every 5 weeks (Warm season)',
    fertilizerGuide:
        'Use gentle organic seaweed or half-strength foliage feed sparingly to avoid salt buildup.',
    pruningGuide:
        'Clip yellowed or damaged older outer stems right near the soil base with disinfected shears.',
    repottingGuide:
        'Repot gently every 1.5–2 years in mild spring weather when roots fill the pot.',
    propagationGuide:
        'Carefully divide root rhizome clumps during repotting while keeping 2–3 stems per division.',
    petFriendly: true,
    petNote: '100% pet safe and gentle for households with cats and dogs.',
    airPurifying: true,
    description:
        'Wide hand-painted silver-and-emerald leaves that gently fold upward at night in a soothing botanical rhythm.',
    careTips: [
      'Notice how leaves softly lift at dusk and open back out each morning.',
      'Filtered or rainwater is the secret to zero crispy brown margins.',
      'Keep away from sudden temperature drops, vents, and busy drafty doors.',
    ],
    supplies: [
      CareSupply(name: 'Fluffy Tropical Peat Mix', category: 'Soil', purpose: 'Soft airy moisture balance for delicate roots', iconKey: 'soil'),
      CareSupply(name: 'Filtered Water Pitcher', category: 'Tool', purpose: 'Eliminates harsh minerals that burn edges', iconKey: 'water'),
      CareSupply(name: 'Fine-Mist Bottle', category: 'Tool', purpose: 'Maintains gentle tropical air moisture', iconKey: 'mist'),
      CareSupply(name: 'Pebble Humidity Tray', category: 'Tool', purpose: 'Steady passive humidity without soaking soil', iconKey: 'tray'),
      CareSupply(name: 'Soft Microfiber Cloth', category: 'Tool', purpose: 'Keeps silver-striped foliage clean and radiant', iconKey: 'cloth'),
      CareSupply(name: 'Neem Oil Spray', category: 'Protection', purpose: 'Protects undersides from spider mites', iconKey: 'neem'),
    ],
    problems: [
      PlantIssue(symptom: 'Curling inward leaves', cause: 'Dry soil, dry air, or too much light', fix: 'Water with room-temp filtered water, mist surrounding air, and step back from bright sun.'),
      PlantIssue(symptom: 'Crispy brown edges', cause: 'Chlorine/minerals in tap water or low humidity', fix: 'Switch to filtered/rainwater and boost humidity with a pebble tray.'),
      PlantIssue(symptom: 'Fading silvery stripes', cause: 'Direct harsh window sunlight', fix: 'Move to softer bright shade behind a sheer curtain.'),
    ],
    seasonalCare: {
      'Summer': 'Water every 3–4 days with filtered water and raise ambient humidity.',
      'Monsoon': 'Ease watering slightly to every 6 days; natural moisture keeps stripes glowing.',
      'Winter': 'Keep warm above 18°C, water gently when top inch dries, and avoid drafts.',
    },
  ),
];

Plant findPlantById(String id) {
  return allPlants.firstWhere(
    (p) => p.id == id,
    orElse: () => allPlants.first,
  );
}
