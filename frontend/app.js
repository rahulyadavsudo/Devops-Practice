const itemForm = document.getElementById('item-form');
const itemNameInput = document.getElementById('item-name');
const itemList = document.getElementById('item-list');

async function loadItems() {
  const response = await fetch('/api/items');
  const items = await response.json();
  itemList.innerHTML = '';

  if (!Array.isArray(items) || items.length === 0) {
    itemList.innerHTML = '<li>No items yet.</li>';
    return;
  }

  items.forEach((item) => {
    const li = document.createElement('li');
    li.textContent = item.name;
    itemList.appendChild(li);
  });
}

itemForm.addEventListener('submit', async (event) => {
  event.preventDefault();
  const name = itemNameInput.value.trim();
  if (!name) return;

  await fetch('/api/items', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({ name })
  });

  itemNameInput.value = '';
  await loadItems();
});

loadItems();
