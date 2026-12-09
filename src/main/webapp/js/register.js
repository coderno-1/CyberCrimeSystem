document.addEventListener("DOMContentLoaded", function () {

    const form = document.querySelector("#registerForm");

    form.addEventListener("submit", function (event) {

        const fullName = document.querySelector('[name="fullName"]').value.trim();

        const email = document.querySelector('[name="email"]').value.trim();

        const password = document.querySelector("#password").value;

        const confirmPassword = document.querySelector("#confirmPassword").value;

        // Full Name Validation
        if (fullName === "" || !/^[\p{L} .'-]+$/u.test(fullName)) {

            alert("Please enter a valid full name.");

            event.preventDefault();
            return;
        }

        // Email Validation
        if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) {

            alert("Please enter a valid email address.");

            event.preventDefault();
            return;
        }

        // Password Length Validation
        if (password.length < 8 || new TextEncoder().encode(password).length > 72) {

            alert("Password must contain 8-72 characters in UTF-8.");

            event.preventDefault();
            return;
        }

        // Confirm Password Validation
        if (password !== confirmPassword) {

            alert("Password and Confirm Password do not match.");

            event.preventDefault();
            return;
        }

    });

});