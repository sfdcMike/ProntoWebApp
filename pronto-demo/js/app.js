function openModal() {
  document.getElementById('promoModal').style.display = 'flex';
}

function closeModal() {
  document.getElementById('promoModal').style.display = 'none';
}

function toggleStoreStatus() {
  const switchEl = document.getElementById('store-switch');
  const labelEl = document.getElementById('store-status-text');
  switchEl.classList.toggle('active');
  
  if (switchEl.classList.contains('active')) {
    labelEl.textContent = 'Accepting Orders';
  } else {
    labelEl.textContent = 'Store Paused';
  }
}

function updateTrackerStatus() {
  const statusBox = document.getElementById('status-update');
  const statuses = [
    "Order Received by Kitchen",
    "Chef is preparing your meal...",
    "Driver assigned: Alex (Toyota Prius)",
    "Driver is on the way!",
    "Order Delivered! Enjoy your meal."
  ];
  let step = 0;
  setInterval(() => {
    step = (step + 1) % statuses.length;
    if (statusBox) {
      statusBox.textContent = statuses[step];
    }
  }, 4000);
}

document.addEventListener('DOMContentLoaded', () => {
  if (document.getElementById('status-update')) {
    updateTrackerStatus();
  }
});
