# Pronto Demo Codebase (Dreamforce Code Channels)

This repository contains intentional accessibility bugs designed to trigger realistic Salesforce Cases.

## Case to Bug Mapping Cheat Sheet

| Salesforce Case Title | Target File | Bug Description | Expected Fix |
|---|---|---|---|
| **Case #101:** Screen reader user cannot fill out payment form | `checkout.html` | Payment `<input>` tags lack associated `<label>` tags. | Add explicit `<label for="...">` elements for each input. |
| **Case #102:** Menu promo text fails accessibility contrast check | `css/styles.css` | `.badge-promo` uses low-contrast orange (`#FFA500`) on white (`#FFFBEB`). | Update color variable to high-contrast `#B45309` or `#9A3412`. |
| **Case #103:** Visually impaired user trapped in offer popup | `menu.html` | Modal close `<span>` lacks `aria-label`, `tabindex="0"`, and keyboard handlers. | Convert to `<button aria-label="Close modal">` & add ESC key listener. |
| **Case #104:** Screen reader doesn't announce driver status updates | `tracker.html` | Dynamic `#status-update` container lacks `aria-live` attribute. | Add `aria-live="polite"` to the status container `<p>`. |
| **Case #105:** Unlabeled navigation button in header | `index.html` | Cart `<button>` contains raw `<svg>` with no text or aria label. | Add `aria-label="Shopping Cart"` to the button. |
| **Case #106:** Restaurant owner unable to toggle store status via keyboard | `dashboard.html` | Store toggle switch built using non-semantic `<div>` with `onclick`. | Refactor to `<button role="switch" aria-checked="true">` with keyboard handler. |
| **Case #107:** Screen reader reads identical "View Details" links | `index.html` | Restaurant card links say generic "View Details". | Add unique `aria-label="View details for [Restaurant Name]"`. |
| **Case #108:** Missing alternative text on promotional images | `index.html` | Banner `<img>` missing `alt` attribute. | Add descriptive `alt="Assorted fresh pasta dishes and salad spread"`. |
