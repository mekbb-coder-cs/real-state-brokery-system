const I18N = {
  en: {
    title: 'Addis Market — Mobile Prototype',
    skipToMain: 'Skip to main content',
    brandName: 'Addis Market',
    browseHeading: 'Browse Listings',
    searchLabel: 'Search products or services',
    categoryLabel: 'Category',
    allCategories: 'All categories',
    catHomeGoods: 'Home Goods',
    catHomeServices: 'Home Services',
    catGroceries: 'Groceries',
    sortLabel: 'Sort by',
    sortName: 'Name (A–Z)',
    sortPriceAsc: 'Price: Low to High',
    sortPriceDesc: 'Price: High to Low',
    searchBtn: 'Search',
    orderBtn: 'Order',
    checkoutHeading: 'Checkout & Delivery Address',
    phoneLabel: 'Phone number',
    phoneHint: 'Format: +251 9XX XXX XXX',
    otpLabel: 'SMS verification code',
    otpHint: 'Enter 6-digit code (demo: 123456)',
    addressLegend: 'Delivery Address (Addis Ababa)',
    subCityLabel: 'Sub-city',
    selectSubCity: 'Choose sub-city…',
    woredaLabel: 'Woreda',
    landmarkLabel: 'Landmark & delivery note',
    landmarkHint: 'Example: Near Edna Mall, blue gate, 2nd floor',
    mapPinLabel: 'Drop delivery pin (optional)',
    mapPinHint: 'Tap or use arrow keys to adjust pin.',
    paymentLegend: 'Payment Method',
    payMobile: 'Mobile Money (Telebirr / CBE Birr)',
    payCod: 'Cash on Delivery (COD)',
    placeOrderBtn: 'Place Order',
    trackHeading: 'Delivery Status & Review',
    simulateStepBtn: 'Simulate Next Delivery Step',
    reviewHeading: 'Rate Your Delivery',
    ratingLabel: 'Rating (1 to 5)',
    reviewCommentLabel: 'Comment (optional)',
    submitReviewBtn: 'Submit Review',
    navBrowse: 'Browse',
    navCheckout: 'Checkout',
    navTrack: 'Track',
    resultsCount: (n) => `${n} listing(s) found`,
    errPhone: 'Enter a valid Ethiopian mobile number (+2519XXXXXXXX or 09XXXXXXXX).',
    errOtp: 'Enter the 6-digit verification code.',
    errSubCity: 'Please select a sub-city.',
    errWoreda: 'Please enter your woreda.',
    errLandmark: 'Please enter a nearby landmark for the delivery agent.',
    milestones: ['Pending', 'Confirmed', 'Picked Up', 'In Transit', 'Delivered'],
    reviewSaved: 'Thank you! Your review has been recorded.',
  },
  am: {
    title: 'አዲስ ገበያ — ሞባይል ፕሮቶታይፕ',
    skipToMain: 'ወደ ዋናው ይዘት ዝለል',
    brandName: 'አዲስ ገበያ',
    browseHeading: 'ዝርዝሮችን ይመልከቱ',
    searchLabel: 'ምርቶችን ወይም አገልግሎቶችን ይፈልጉ',
    categoryLabel: 'ምድብ',
    allCategories: 'ሁሉም ምድቦች',
    catHomeGoods: 'የቤት ዕቃዎች',
    catHomeServices: 'የቤት አገልግሎቶች',
    catGroceries: 'ግሮሰሪ',
    sortLabel: 'ቅደም ተከተል',
    sortName: 'በስም (ሀ–ፐ)',
    sortPriceAsc: 'ዋጋ፡ ከዝቅተኛ ወደ ከፍተኛ',
    sortPriceDesc: 'ዋጋ፡ ከከፍተኛ ወደ ዝቅተኛ',
    searchBtn: 'ፈልግ',
    orderBtn: 'እዘዝ',
    checkoutHeading: 'ክፍያ እና የመድረሻ አድራሻ',
    phoneLabel: 'ስልክ ቁጥር',
    phoneHint: 'ምሳሌ፡ +251 9XX XXX XXX',
    otpLabel: 'የኤስኤምኤስ ማረጋገጫ ኮድ',
    otpHint: '6 አሃዝ ኮድ ያስገቡ (ለሙከራ፡ 123456)',
    addressLegend: 'የመድረሻ አድራሻ (አዲስ አበባ)',
    subCityLabel: 'ክፍለ ከተማ',
    selectSubCity: 'ክፍለ ከተማ ይምረጡ…',
    woredaLabel: 'ወረዳ',
    landmarkLabel: 'ምልክት እና ተጨማሪ መረጃ',
    landmarkHint: 'ምሳሌ፡ ከኤድና ሞል አጠገብ፣ ሰማያዊ በር',
    mapPinLabel: 'የካርታ ምልክት (አማራጭ)',
    mapPinHint: 'ምልክቱን ለማስተካከል ይንኩ ወይም የቀስት ቁልፎችን ይጠቀሙ።',
    paymentLegend: 'የክፍያ ዘዴ',
    payMobile: 'ሞባይል ገንዘብ (ቴሌብር / ሲቢኢ ብር)',
    payCod: 'ሲደርስ በጥሬ ገንዘብ (COD)',
    placeOrderBtn: 'ትዕዛዝ አረጋግጥ',
    trackHeading: 'የመድረሻ ሁኔታ እና ግምገማ',
    simulateStepBtn: 'ቀጣይ ደረጃ አሳይ',
    reviewHeading: 'አገልግሎቱን ይገምግሙ',
    ratingLabel: 'ደረጃ (1 እስከ 5)',
    reviewCommentLabel: 'አስተያየት (አማራጭ)',
    submitReviewBtn: 'ግምገማ ላክ',
    navBrowse: 'ዝርዝር',
    navCheckout: 'ክፍያ',
    navTrack: 'ክትትል',
    resultsCount: (n) => `${n} ውጤቶች ተገኝተዋል`,
    errPhone: 'ትክክለኛ የኢትዮጵያ ስልክ ቁጥር ያስገቡ (+2519XXXXXXXX ወይም 09XXXXXXXX)።',
    errOtp: 'ባለ 6 አሃዝ ኮድ ያስገቡ።',
    errSubCity: 'እባክዎ ክፍለ ከተማ ይምረጡ።',
    errWoreda: 'እባክዎ ወረዳ ያስገቡ።',
    errLandmark: 'ለአድራሽ ሰራተኛው ምልክት ያስገቡ።',
    milestones: ['በመጠባበቅ ላይ', 'ተረጋግጧል', 'ተነስቷል', 'በመንገድ ላይ', 'ደርሷል'],
    reviewSaved: 'እናመሰግናለን! ግምገማዎ ተመዝግቧል።',
  },
  om: {
    title: 'Gabaa Addis — Pirootootaayippii Mobaayilaa',
    skipToMain: 'Gara qabiyyee ijoo darbi',
    brandName: 'Gabaa Addis',
    browseHeading: 'Tarreewwan Ilaali',
    searchLabel: 'Oomishaalee ykn tajaajila barbaadi',
    categoryLabel: 'Ramaddii',
    allCategories: 'Ramaddii hunda',
    catHomeGoods: 'Meeshaalee Manaa',
    catHomeServices: 'Tajaajila Manaa',
    catGroceries: 'Mi’a Nyaataa',
    sortLabel: 'Tartiiba',
    sortName: 'Maqaa (A–Z)',
    sortPriceAsc: 'Gatii: Xiqqaa gara Guddaa',
    sortPriceDesc: 'Gatii: Guddaa gara Xiqqaa',
    searchBtn: 'Barbaadi',
    orderBtn: 'Ajaji',
    checkoutHeading: 'Kaffaltii fi Teessoo Geejjibaa',
    phoneLabel: 'Lakkoofsa bilbilaa',
    phoneHint: 'Fakkeenya: +251 9XX XXX XXX',
    otpLabel: 'Koodii mirkaneessaa SMS',
    otpHint: 'Koodii dijiitii 6 galchi (yaaliif: 123456)',
    addressLegend: 'Teessoo Geejjibaa (Finfinnee)',
    subCityLabel: 'Kutaa Magaalaa',
    selectSubCity: 'Kutaa magaalaa filadhu…',
    woredaLabel: 'Aanaa',
    landmarkLabel: 'Mallattoo naannoo fi yaada',
    landmarkHint: 'Fakkeenya: Edna Mall bira, balbala cuquliisa',
    mapPinLabel: 'Mallattoo kaartaa (filannoo)',
    mapPinHint: 'Mallattoo sirreessuuf tuqi ykn furtuu xiyyaa fayyadami.',
    paymentLegend: 'Haala Kaffaltii',
    payMobile: 'Maallaqa Mobaayilaa (Telebirr / CBE Birr)',
    payCod: 'Yeroo gahu harkaatti kaffali (COD)',
    placeOrderBtn: 'Ajaja Mirkaneessi',
    trackHeading: 'Haala Geejjibaa fi Yaada',
    simulateStepBtn: 'Sadarkaa Itti Aanu Agarsiisi',
    reviewHeading: 'Tajaajila Madaali',
    ratingLabel: 'Sadarkaa (1 hanga 5)',
    reviewCommentLabel: 'Yaada (filannoo)',
    submitReviewBtn: 'Yaada Ergi',
    navBrowse: 'Ilaali',
    navCheckout: 'Kaffaltii',
    navTrack: 'Hordofi',
    resultsCount: (n) => `Bu’aan ${n} argameera`,
    errPhone: 'Lakkoofsa bilbilaa sirrii galchi (+2519XXXXXXXX ykn 09XXXXXXXX).',
    errOtp: 'Koodii dijiitii 6 galchi.',
    errSubCity: 'Maaloo kutaa magaalaa filadhu.',
    errWoreda: 'Maaloo aanaa galchi.',
    errLandmark: 'Maaloo mallattoo naannoo galchi.',
    milestones: ['Eegamaa jira', 'Mirkanaa’eera', 'Kaafameera', 'Karaa irra jira', 'Gaheera'],
    reviewSaved: 'Galatoomi! Yaadni kee galmaa’eera.',
  },
  ti: {
    title: 'ኣዲስ ዕዳጋ — ሞባይል ፕሮቶታይፕ',
    skipToMain: 'ናብ ዋና ትሕዝቶ ሕለፍ',
    brandName: 'ኣዲስ ዕዳጋ',
    browseHeading: 'ዝርዝራት ርኣይ',
    searchLabel: 'ፍርያት ወይ ኣገልግሎት ድለይ',
    categoryLabel: 'ምድብ',
    allCategories: 'ኩሎም ምድባት',
    catHomeGoods: 'ኣቑሑት ገዛ',
    catHomeServices: 'ኣገልግሎት ገዛ',
    catGroceries: 'ግሮሰሪ',
    sortLabel: 'መስርዕ',
    sortName: 'ብስም (ሀ–ፐ)',
    sortPriceAsc: 'ዋጋ፡ ካብ ዝተሓተ ናብ ዝለዓለ',
    sortPriceDesc: 'ዋጋ፡ ካብ ዝለዓለ ናብ ዝተሓተ',
    searchBtn: 'ድለይ',
    orderBtn: 'ኣዝዝ',
    checkoutHeading: 'ክፍሊትን ኣድራሻ መብጽሕን',
    phoneLabel: 'ቁጽሪ ስልኪ',
    phoneHint: 'ኣብነት፡ +251 9XX XXX XXX',
    otpLabel: 'ናይ ኤስኤምኤስ መረጋገጺ ኮድ',
    otpHint: '6 ኣሃዝ ኮድ ኣእቱ (ንፈተነ፡ 123456)',
    addressLegend: 'ኣድራሻ መብጽሒ (ኣዲስ ኣበባ)',
    subCityLabel: 'ክፍለ ከተማ',
    selectSubCity: 'ክፍለ ከተማ ምረጽ…',
    woredaLabel: 'ወረዳ',
    landmarkLabel: 'ምልክት ከባቢን መተሓሳሰብን',
    landmarkHint: 'ኣብነት፡ ጥቓ ኤድና ሞል፣ ሰማያዊ ማዕጾ',
    mapPinLabel: 'ናይ ካርታ ምልክት (ኣማራጺ)',
    mapPinHint: 'ምልክት ንምምዕርራይ ጠውቕ ወይ ናይ ቀስቲ ቁልፍታት ተጠቐም።',
    paymentLegend: 'ኣገባብ ክፍሊት',
    payMobile: 'ሞባይል ገንዘብ (ቴሌብር / ሲቢኢ ብር)',
    payCod: 'ምስ በጽሐ ብጥረ ገንዘብ (COD)',
    placeOrderBtn: 'ትእዛዝ ኣረጋግጽ',
    trackHeading: 'ኩነታት መብጽሕን ገምጋምን',
    simulateStepBtn: 'ቀጻሊ ደረጃ ኣርኢ',
    reviewHeading: 'ኣገልግሎት ገምግም',
    ratingLabel: 'ደረጃ (1 ክሳብ 5)',
    reviewCommentLabel: 'ርኢቶ (ኣማራጺ)',
    submitReviewBtn: 'ገምጋም ስደድ',
    navBrowse: 'ዝርዝር',
    navCheckout: 'ክፍሊት',
    navTrack: 'ክትትል',
    resultsCount: (n) => `${n} ውጽኢታት ተረኺቦም`,
    errPhone: 'ቅኑዕ ቁጽሪ ስልኪ ኢትዮጵያ ኣእቱ (+2519XXXXXXXX ወይ 09XXXXXXXX)።',
    errOtp: 'ባለ 6 ኣሃዝ ኮድ ኣእቱ።',
    errSubCity: 'በጃኻ ክፍለ ከተማ ምረጽ።',
    errWoreda: 'በጃኻ ወረዳ ኣእቱ።',
    errLandmark: 'በጃኻ ምልክት ከባቢ ኣእቱ።',
    milestones: ['ይጽበ ኣሎ', 'ተረጋጊጹ', 'ተላዒሉ', 'ኣብ መገዲ', 'በጺሑ'],
    reviewSaved: 'የቐንየልና! ገምጋምካ ተመዝጊቡ ኣሎ።',
  },
};

const LISTINGS = [
  {
    id: 'item-1',
    category: 'home-goods',
    priceEtb: 1500,
    area: 'Bole',
    names: {
      en: 'Electric Kettle 1.7L',
      am: 'የኤሌክትሪክ ማሞቂያ 1.7L',
      om: 'Bishaan Ho’isaa Elektirikii 1.7L',
      ti: 'ኤሌክትሪክ መሞቒ ማይ 1.7L',
    },
  },
  {
    id: 'item-2',
    category: 'groceries',
    priceEtb: 850,
    area: 'Yeka',
    names: {
      en: 'Roasted Yirgacheffe Coffee (1kg)',
      am: 'የተቆላ የይርጋጨፌ ቡና (1 ኪሎ)',
      om: 'Buna Yirgaacaffee Akaawame (1kg)',
      ti: 'ዝተቖለወ ቡን ይርጋጨፌ (1 ኪሎ)',
    },
  },
  {
    id: 'item-3',
    category: 'home-services',
    priceEtb: 600,
    area: 'Kirkos',
    names: {
      en: 'Plumbing & Tap Repair Visit',
      am: 'የቧንቧ ጥገና አገልግሎት',
      om: 'Tajaajila Suphaa Ujummoo Bishaanii',
      ti: 'ኣገልግሎት ጽገና ቧንቧ ማይ',
    },
  },
];

let currentLang = 'en';
let selectedItem = LISTINGS[0];
let milestoneIndex = 1;
let pinPos = { x: 50, y: 50 };

const announcer = document.getElementById('live-announcer');
const listingsGrid = document.getElementById('listings-grid');
const resultsCount = document.getElementById('results-count');

function announce(msg) {
  announcer.textContent = '';
  requestAnimationFrame(() => {
    announcer.textContent = msg;
  });
}

function setLanguage(lang) {
  currentLang = lang;
  const t = I18N[lang];
  document.documentElement.lang = lang;
  document.title = t.title;

  document.querySelectorAll('.lang-btn').forEach((btn) => {
    btn.setAttribute('aria-pressed', String(btn.dataset.lang === lang));
  });

  document.querySelectorAll('[data-i18n]').forEach((el) => {
    const key = el.dataset.i18n;
    if (typeof t[key] === 'string') {
      el.textContent = t[key];
    }
  });

  renderListings();
  renderSelectedBanner();
  renderMilestones();
  updatePinText();
  announce(`Language changed to ${lang}`);
}

function renderListings() {
  const t = I18N[currentLang];
  const query = document.getElementById('search-input').value.trim().toLowerCase();
  const category = document.getElementById('category-filter').value;
  const sort = document.getElementById('sort-select').value;
  const collator = new Intl.Collator(currentLang, { sensitivity: 'base' });

  let filtered = LISTINGS.filter((item) => {
    const matchesCat = category === 'all' || item.category === category;
    const title = item.names[currentLang].toLowerCase();
    const matchesQuery = !query || title.includes(query) || item.area.toLowerCase().includes(query);
    return matchesCat && matchesQuery;
  });

  filtered.sort((a, b) => {
    if (sort === 'price-asc') return a.priceEtb - b.priceEtb;
    if (sort === 'price-desc') return b.priceEtb - a.priceEtb;
    return collator.compare(a.names[currentLang], b.names[currentLang]);
  });

  resultsCount.textContent = t.resultsCount(filtered.length);
  listingsGrid.innerHTML = '';

  filtered.forEach((item) => {
    const li = document.createElement('li');
    li.className = 'listing-card';

    const title = document.createElement('h2');
    title.textContent = item.names[currentLang];

    const meta = document.createElement('p');
    meta.className = 'listing-meta';
    meta.textContent = `${item.area} • ${item.category}`;

    const price = document.createElement('p');
    price.className = 'listing-price';
    price.textContent = `${item.priceEtb} ETB`;

    const btn = document.createElement('button');
    btn.type = 'button';
    btn.className = 'btn-primary';
    btn.textContent = `${t.orderBtn} — ${item.names[currentLang]}`;
    btn.addEventListener('click', () => {
      selectedItem = item;
      renderSelectedBanner();
      switchView('checkout');
    });

    li.append(title, meta, price, btn);
    listingsGrid.appendChild(li);
  });
}

function renderSelectedBanner() {
  const t = I18N[currentLang];
  const banner = document.getElementById('selected-item-banner');
  const deliveryFee = 150;
  const total = selectedItem.priceEtb + deliveryFee;
  banner.textContent = `${selectedItem.names[currentLang]} (${selectedItem.priceEtb} ETB + ${deliveryFee} ETB delivery = ${total} ETB)`;
  document.getElementById('place-order-btn').textContent = `${t.placeOrderBtn} (${total} ETB)`;
}

function switchView(viewName) {
  document.querySelectorAll('.view').forEach((sec) => {
    const active = sec.id === `view-${viewName}`;
    sec.hidden = !active;
    if (active) {
      const h1 = sec.querySelector('h1');
      if (h1) h1.focus();
    }
  });
  document.querySelectorAll('.nav-tab').forEach((tab) => {
    if (tab.dataset.view === viewName) {
      tab.setAttribute('aria-current', 'page');
    } else {
      tab.removeAttribute('aria-current');
    }
  });
}

function setFieldError(input, errorEl, message) {
  if (message) {
    input.setAttribute('aria-invalid', 'true');
    errorEl.textContent = message;
    errorEl.hidden = false;
  } else {
    input.removeAttribute('aria-invalid');
    errorEl.textContent = '';
    errorEl.hidden = true;
  }
}

function validateField(input) {
  const t = I18N[currentLang];
  if (input.id === 'customer-phone') {
    const ok = /^(\+?2519\d{8}|09\d{8})$/.test(input.value.trim());
    setFieldError(input, document.getElementById('phone-error'), ok ? '' : t.errPhone);
    return ok;
  }
  if (input.id === 'otp-input') {
    const ok = /^\d{6}$/.test(input.value.trim());
    setFieldError(input, document.getElementById('otp-error'), ok ? '' : t.errOtp);
    return ok;
  }
  if (input.id === 'sub-city') {
    const ok = Boolean(input.value);
    setFieldError(input, document.getElementById('subcity-error'), ok ? '' : t.errSubCity);
    return ok;
  }
  if (input.id === 'woreda') {
    const ok = input.value.trim().length > 0;
    setFieldError(input, document.getElementById('woreda-error'), ok ? '' : t.errWoreda);
    return ok;
  }
  if (input.id === 'landmark') {
    const ok = input.value.trim().length >= 5;
    setFieldError(input, document.getElementById('landmark-error'), ok ? '' : t.errLandmark);
    return ok;
  }
  return true;
}

function updatePinText() {
  const marker = document.getElementById('map-pin-marker');
  marker.style.left = `${pinPos.x}%`;
  marker.style.top = `${pinPos.y}%`;
  document.getElementById('pin-coords').textContent = `Pin: X ${pinPos.x}%, Y ${pinPos.y}%`;
}

function renderMilestones() {
  const t = I18N[currentLang];
  const list = document.getElementById('milestone-list');
  list.innerHTML = '';
  t.milestones.forEach((label, idx) => {
    const li = document.createElement('li');
    const done = idx <= milestoneIndex;
    li.className = done ? 'milestone-done' : '';
    li.textContent = done ? `✓ ${label}` : label;
    list.appendChild(li);
  });
  const delivered = milestoneIndex >= t.milestones.length - 1;
  document.getElementById('review-form').hidden = !delivered;
}

// Event bindings
document.querySelectorAll('.lang-btn').forEach((btn) => {
  btn.addEventListener('click', () => setLanguage(btn.dataset.lang));
});

document.querySelectorAll('.nav-tab').forEach((tab) => {
  tab.addEventListener('click', () => switchView(tab.dataset.view));
});

document.getElementById('search-form').addEventListener('submit', (e) => {
  e.preventDefault();
  renderListings();
});

const checkoutForm = document.getElementById('checkout-form');
const validatedIds = ['customer-phone', 'otp-input', 'sub-city', 'woreda', 'landmark'];

validatedIds.forEach((id) => {
  const el = document.getElementById(id);
  let touched = false;
  el.addEventListener('input', () => {
    if (el.getAttribute('aria-invalid') === 'true') {
      validateField(el);
    }
  });
  el.addEventListener('blur', () => {
    if (el.value.trim() !== '' || touched) {
      touched = true;
      validateField(el);
    }
  });
});

checkoutForm.addEventListener('submit', (e) => {
  e.preventDefault();
  let firstInvalid = null;
  validatedIds.forEach((id) => {
    const el = document.getElementById(id);
    if (!validateField(el) && !firstInvalid) {
      firstInvalid = el;
    }
  });
  if (firstInvalid) {
    firstInvalid.focus();
    return;
  }
  milestoneIndex = 1;
  renderMilestones();
  switchView('track');
  announce('Order placed successfully');
});

const pinPad = document.getElementById('map-pin-pad');
pinPad.addEventListener('click', (e) => {
  const rect = pinPad.getBoundingClientRect();
  pinPos.x = Math.max(5, Math.min(95, Math.round(((e.clientX - rect.left) / rect.width) * 100)));
  pinPos.y = Math.max(15, Math.min(95, Math.round(((e.clientY - rect.top) / rect.height) * 100)));
  updatePinText();
});

pinPad.addEventListener('keydown', (e) => {
  const step = 5;
  if (e.key === 'ArrowLeft') {
    e.preventDefault();
    pinPos.x = Math.max(5, pinPos.x - step);
    updatePinText();
  }
  if (e.key === 'ArrowRight') {
    e.preventDefault();
    pinPos.x = Math.min(95, pinPos.x + step);
    updatePinText();
  }
  if (e.key === 'ArrowUp') {
    e.preventDefault();
    pinPos.y = Math.max(15, pinPos.y - step);
    updatePinText();
  }
  if (e.key === 'ArrowDown') {
    e.preventDefault();
    pinPos.y = Math.min(95, pinPos.y + step);
    updatePinText();
  }
});

document.getElementById('advance-status-btn').addEventListener('click', () => {
  const max = I18N[currentLang].milestones.length - 1;
  if (milestoneIndex < max) {
    milestoneIndex += 1;
    renderMilestones();
    announce(`Delivery status: ${I18N[currentLang].milestones[milestoneIndex]}`);
  }
});

document.getElementById('review-form').addEventListener('submit', (e) => {
  e.preventDefault();
  const conf = document.getElementById('review-confirmation');
  conf.textContent = I18N[currentLang].reviewSaved;
  conf.hidden = false;
  e.target.hidden = true;
});

setLanguage('en');
