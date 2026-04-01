const members = [
    {
        id: 1,
        name: 'John',
        bio: 'John is the charismatic lead vocalist of the band. Known for his powerful voice and emotional delivery, he brings energy and passion to every performance. He began singing at a young age and developed his unique style through years of live shows and studio work. John also contributes to lyric writing and often crafts the emotional core of the band’s songs.',
        img: '../image/Kebi.webp'
    },
    {
        id: 2,
        name: 'Anna',
        bio: 'Anna is the band’s primary guitarist and main melody composer. Her playing style blends technical precision with expressive phrasing, creating memorable riffs and atmospheric progressions. She is deeply involved in songwriting and produces many of the band’s signature musical themes.',
        img: '../image/Yujie.webp'
    },
    {
        id: 3,
        name: 'Mike',
        bio: 'Mike is the rhythmic backbone of the band. With a strong sense of timing and dynamic control, he adds drive and intensity to each track. His background in jazz and rock drumming gives the band a versatile rhythmic foundation. Mike also arranges the drum patterns used in studio recordings.',
        img: '../image/blackhand.webp'
    },
    {
        id: 4,
        name: 'Lily',
        bio: 'Lily is the bassist and harmony specialist. Her smooth and consistent bass lines create depth and groove while supporting the song’s structure. She provides backup vocals and helps craft the band’s harmonic foundation. Lily’s musical intuition and calm presence greatly shape the band’s sound.',
        img: '../image/mayun.webp'
    }
];


const songs = [
    '../music/daoma.mp3', '../music/crq.mp3', '../music/gz.mp3', '../music/laoda.mp3', '../music/moom.mp3',
    '../music/o.mp3','../music/1.mp3','../music/2.mp3','../music/3.mp3','../music/lantingxu.mp3'
];


const slides = [];
for (let i = 1; i <= 20; i++) {

    slides.push(`https://picsum.photos/seed/band${i}/800/600`);
}


let slideTimer = null;
let slideOrder = [];
let slideIndex = 0;


const screens = {
    main: document.getElementById('screen-main'),
    bios: document.getElementById('screen-bios'),
    bio: document.getElementById('screen-bio'),
    music: document.getElementById('screen-music'),
    slideshow: document.getElementById('screen-slideshow')
};

function showScreen(id) {

    Object.values(screens).forEach(s => s.classList.add('hidden'));
    screens[id].classList.remove('hidden');
}


document.getElementById('btnBiography').addEventListener('click', () => showScreen('bios'));
document.getElementById('btnMusic').addEventListener('click', () => showScreen('music'));
document.getElementById('btnSlideshow').addEventListener('click', () => showScreen('slideshow'));


document.querySelectorAll('.back-btn').forEach(btn => {
    btn.addEventListener('click', (e) => {
        const target = btn.getAttribute('data-target') || 'screen-main';

        if (target === 'screen-main') showScreen('main');
        else if (target === 'screen-bios') showScreen('bios');
        else showScreen('main');
    });
});


function renderBioList() {
    const container = document.getElementById('bioList');
    container.innerHTML = '';
    members.forEach(m => {
        const el = document.createElement('div');
        el.className = 'bio-entry';
        el.innerHTML = `
      <img src="${m.img}" onerror="this.src='https://picsum.photos/seed/m${m.id}/200/200'"/>
      <div class="bio-info">
        <div style="font-weight:600">${m.name}</div>
        <div style="color:#666;font-size:13px">${m.bio.substring(0, 60)}...</div>
      </div>
      <div>
        <button class="open-bio" data-id="${m.id}">Open</button>
      </div>
    `;
        container.appendChild(el);
    });


    container.querySelectorAll('.open-bio').forEach(b => {
        b.addEventListener('click', (ev) => {
            const id = parseInt(b.getAttribute('data-id'));
            showMemberBio(id);
            showScreen('bio');
        });
    });
}


const bioSelect = document.getElementById('bioSelect');

function populateBioSelect() {
    bioSelect.innerHTML = '';
    members.forEach(m => {
        const opt = document.createElement('option');
        opt.value = m.id;
        opt.text = `${m.name}`;
        bioSelect.appendChild(opt);
    });
}

bioSelect.addEventListener('change', () => {
    const id = parseInt(bioSelect.value);
    showMemberBio(id);
});

function showMemberBio(id) {
    const member = members.find(m => m.id === id) || members[0];
    document.getElementById('bioImg').src = member.img;
    document.getElementById('bioText').textContent = generateLongBio(member);
    bioSelect.value = member.id;
}


function generateLongBio(member) {
    const base = `${member.name} 's Self-Introduction：${member.bio} `;
    let long = base;
    for (let i = 0; i < 10; i++) {
        long += ``;
    }
    return long;
}


const selector = document.getElementById('songSelector');
const player = document.getElementById('player');

function populateSongs() {
    selector.innerHTML = '';
    songs.forEach((s, idx) => {
        const opt = document.createElement('option');
        opt.value = s;
        opt.text = `Track ${idx + 1}`;
        selector.appendChild(opt);
    });
}

document.getElementById('playBtn').addEventListener('click', () => {
    player.src = selector.value;
    player.play();
});
document.getElementById('pauseBtn').addEventListener('click', () => player.pause());


const slideImg = document.getElementById('slideshowImg');

function shuffleSlides() {
    // Fisher-Yates shuffle，生成 slideOrder
    slideOrder = slides.map((s, i) => i);
    for (let i = slideOrder.length - 1; i > 0; i--) {
        const j = Math.floor(Math.random() * (i + 1));
        [slideOrder[i], slideOrder[j]] = [slideOrder[j], slideOrder[i]];
    }
    slideIndex = 0;
}

function startSlideshow() {
    if (slideTimer) return; // already running
    if (slideOrder.length === 0) shuffleSlides();
    // show first immediately
    slideImg.src = slides[slideOrder[slideIndex]];
    slideIndex++;
    slideTimer = setInterval(() => {
        if (slideIndex >= slideOrder.length) {
            // played all -> reshuffle to avoid duplicates next cycle
            shuffleSlides();
        }
        slideImg.src = slides[slideOrder[slideIndex]];
        slideIndex++;
    }, 2000);
}

function stopSlideshow() {
    if (slideTimer) {
        clearInterval(slideTimer);
        slideTimer = null;
    }
}


document.getElementById('startSlide').addEventListener('click', startSlideshow);
document.getElementById('stopSlide').addEventListener('click', stopSlideshow);
document.getElementById('shuffleSlide').addEventListener('click', () => {
    shuffleSlides();
    stopSlideshow();
    startSlideshow();
});


function init() {
    renderBioList();
    populateBioSelect();
    populateSongs();
    shuffleSlides();

    showScreen('main');
}


init();
