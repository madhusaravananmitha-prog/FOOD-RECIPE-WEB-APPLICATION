// FlavorBase — main.js

// Auto-dismiss flash messages after 4 seconds
document.querySelectorAll('.flash').forEach(el => {
  setTimeout(() => {
    el.style.transition = 'opacity 0.5s';
    el.style.opacity = '0';
    setTimeout(() => el.remove(), 500);
  }, 4000);
});

// Live search (debounced) — submits the search form 600ms after user stops typing
const searchInput = document.querySelector('.search-bar input[name="q"]');
if (searchInput) {
  let timer;
  searchInput.addEventListener('input', () => {
    clearTimeout(timer);
    timer = setTimeout(() => {
      searchInput.closest('form').submit();
    }, 600);
  });
}

// Emoji picker helper — cycles through common food emojis on click
const emojiInput = document.getElementById('emoji');
const EMOJIS = ['🍛','🍝','🥗','🍜','🥙','🍱','🍰','🥑','🧆','🥬','🍔','🌮','🍕','🍣','🥘','🫕','🍲'];
if (emojiInput) {
  emojiInput.addEventListener('click', () => {
    const cur = EMOJIS.indexOf(emojiInput.value);
    emojiInput.value = EMOJIS[(cur + 1) % EMOJIS.length];
  });
  emojiInput.title = 'Click to cycle emojis';
  emojiInput.style.cursor = 'pointer';
}

// Highlight active nav link based on current URL
document.querySelectorAll('.nav-links a').forEach(link => {
  if (link.href === window.location.href) link.classList.add('active');
});

// Fetch live stats from /api/stats and update stat boxes
fetch('/api/stats')
  .then(r => r.json())
  .then(data => {
    const el = document.getElementById('js-total');
    if (el) el.textContent = data.total_recipes;
  })
  .catch(() => {});
