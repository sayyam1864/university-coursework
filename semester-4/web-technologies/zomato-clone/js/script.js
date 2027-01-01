// script.js

// Smooth scroll effect for navigation links (if added)
document.querySelectorAll('header ul li a').forEach(link => {
    link.addEventListener('click', (event) => {
        event.preventDefault();
        const target = document.querySelector(link.getAttribute('href'));
        if (target) {
            window.scrollTo({
                top: target.offsetTop,
                behavior: 'smooth'
            });
        }
    });
});

// Add animation to the input field
const searchInput = document.querySelector('main input');
searchInput.addEventListener('focus', () => {
    searchInput.style.transition = 'background-color 0.3s, transform 0.3s';
    searchInput.style.backgroundColor = '#ffe6e6'; // Light red background
});

searchInput.addEventListener('blur', () => {
    searchInput.style.backgroundColor = 'white';
});

// Add logo bounce animation on hover
const logo = document.querySelector('main img');
logo.addEventListener('mouseover', () => {
    logo.style.transition = 'transform 0.3s';
    logo.style.transform = 'scale(1.1)'; // Slightly enlarge the logo
});

logo.addEventListener('mouseout', () => {
    logo.style.transform = 'scale(1)';
});
