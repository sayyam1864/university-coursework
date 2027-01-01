document.addEventListener("DOMContentLoaded", () => {
    const emailInput = document.querySelector('input[type="email"]');
    const button = document.querySelector('button');

    // Animate header on scroll
    const header = document.querySelector('header');
    window.addEventListener('scroll', () => {
        if (window.scrollY > 50) {
            header.style.background = 'rgba(0, 0, 0, 0.9)';
        } else {
            header.style.background = 'rgba(0, 0, 0, 0.7)';
        }
    });

    // Button hover animation
    button.addEventListener('mouseover', () => {
        button.style.transform = 'scale(1.1)';
    });

    button.addEventListener('mouseout', () => {
        button.style.transform = 'scale(1)';
    });

    // Input focus animation
    emailInput.addEventListener('focus', () => {
        emailInput.style.border = '2px solid #e50914';
    });

    emailInput.addEventListener('blur', () => {
        emailInput.style.border = 'none';
    });

    // Email validation on button click
    button.addEventListener('click', () => {
        const emailValue = emailInput.value;
        if (validateEmail(emailValue)) {
            alert("Thank you! We'll get back to you soon.");
            emailInput.value = ""; // Clear input field
        } else {
            alert("Please enter a valid email address.");
        }
    });

    // Email validation function
    function validateEmail(email) {
        const regex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        return regex.test(email);
    }
});
