// ==========================================
// Local Community Event Portal - main.js
// ==========================================

// 1. JavaScript Basics & Setup

console.log("Welcome to the Community Portal");

window.onload = function () {

    console.log("Page Fully Loaded!");

    // Load saved event from localStorage
    let savedEvent = localStorage.getItem("preferredEvent");

    if (savedEvent) {

        document.getElementById("eventType").value = savedEvent;

        document.getElementById("feeDisplay").innerHTML =
            "Event Fee: $" + savedEvent;
    }
};

// ==========================================
// 2. Syntax, Data Types, Operators
// ==========================================

const portalName = "Local Community Event Portal";

const currentDate = "2026-05-28";

let availableSeats = 50;

// Decrease seat count
availableSeats--;

console.log(
    `Portal: ${portalName}, Date: ${currentDate}, Seats Left: ${availableSeats}`
);

// ==========================================
// 3. Conditionals, Loops, Error Handling
// ==========================================

const events = [
    {
        name: "Music Night",
        date: "2026-06-10",
        seats: 10,
        category: "Music"
    },
    {
        name: "Sports Day",
        date: "2025-01-01",
        seats: 0,
        category: "Sports"
    },
    {
        name: "Food Festival",
        date: "2026-07-15",
        seats: 15,
        category: "Food"
    }
];

// Show only valid events
events.forEach(event => {

    let today = new Date();

    if (new Date(event.date) > today && event.seats > 0) {

        console.log(
            `${event.name} is available with ${event.seats} seats`
        );
    }

    else {

        console.log(`${event.name} is unavailable`);
    }
});

// ==========================================
// 4. Functions, Scope, Closures
// ==========================================

// Add Event Function
function addEvent(name, date, seats, category) {

    events.push({
        name,
        date,
        seats,
        category
    });

    console.log(`${name} added successfully`);
}

// Register User Function
function registerUser(eventName) {

    try {

        let event = events.find(
            e => e.name === eventName
        );

        if (!event) {

            throw new Error("Event not found");
        }

        if (event.seats <= 0) {

            throw new Error("No seats available");
        }

        event.seats--;

        console.log(
            `Registered successfully for ${eventName}`
        );
    }

    catch (error) {

        console.error(error.message);
    }
}

// Filter Events by Category
function filterEventsByCategory(category, callback) {

    let filtered = events.filter(
        event => event.category === category
    );

    callback(filtered);
}

// Callback Function
function displayFilteredEvents(filteredEvents) {

    console.log("Filtered Events:");

    filteredEvents.forEach(event => {

        console.log(event.name);
    });
}

// Closure Example
function registrationCounter() {

    let count = 0;

    return function () {

        count++;

        console.log(`Total Registrations: ${count}`);
    };
}

const counter = registrationCounter();

// ==========================================
// 5. Objects and Prototypes
// ==========================================

class EventPortal {

    constructor(name, date, seats) {

        this.name = name;
        this.date = date;
        this.seats = seats;
    }
}

// Prototype Method
EventPortal.prototype.checkAvailability = function () {

    return this.seats > 0;
};

const sampleEvent = new EventPortal(
    "Baking Workshop",
    "2026-08-01",
    20
);

console.log(sampleEvent.checkAvailability());

// Object.entries()
console.log(Object.entries(sampleEvent));

// ==========================================
// 6. Arrays and Methods
// ==========================================

// Add event using push()
events.push({
    name: "Dance Show",
    date: "2026-09-10",
    seats: 30,
    category: "Dance"
});

// Filter music events
let musicEvents = events.filter(
    event => event.category === "Music"
);

console.log(musicEvents);

// Map events
let eventCards = events.map(
    event => `Workshop on ${event.name}`
);

console.log(eventCards);

// ==========================================
// 7. DOM Manipulation
// ==========================================

const welcomeBanner =
    document.querySelector("#welcomeBanner");

welcomeBanner.style.backgroundColor = "lightblue";

// Create event card dynamically
function updateUI() {

    const eventsSection =
        document.querySelector("#events");

    const card = document.createElement("div");

    card.innerHTML = `
        <h3>New Event Added</h3>
        <p>Community Meetup Event</p>
    `;

    eventsSection.appendChild(card);
}

updateUI();

// ==========================================
// 8. Event Handling
// ==========================================

// Character Counter
document
    .getElementById("feedback")
    .addEventListener("keyup", function () {

        let count = this.value.length;

        document.getElementById("charCount")
            .innerHTML = count;
    });

// Event Fee Display
function showFee() {

    let fee =
        document.getElementById("eventType").value;

    document.getElementById("feeDisplay")
        .innerHTML = "Event Fee: $" + fee;

    localStorage.setItem("preferredEvent", fee);
}

// Phone Validation
function validatePhone() {

    let phone =
        document.getElementById("phone").value;

    if (phone.length !== 10 || isNaN(phone)) {

        alert("Phone number must contain 10 digits");
    }
}

// ==========================================
// 9. Async JS, Promises, Async/Await
// ==========================================

// Fetch using then/catch
fetch("https://jsonplaceholder.typicode.com/posts")

    .then(response => response.json())

    .then(data => {

        console.log("Fetched Data:", data);
    })

    .catch(error => {

        console.error("Fetch Error:", error);
    });

// Async/Await Example
async function fetchData() {

    try {

        let response = await fetch(
            "https://jsonplaceholder.typicode.com/posts"
        );

        let data = await response.json();

        console.log("Async Data:", data);
    }

    catch (error) {

        console.error(error);
    }
}

fetchData();

// ==========================================
// 10. Modern JavaScript Features
// ==========================================

function displayEventDetails(
    { name, category, seats },
    extra = "No extra details"
) {

    console.log(name, category, seats, extra);
}

displayEventDetails(events[0]);

// Spread Operator
const clonedEvents = [...events];

console.log(clonedEvents);

// ==========================================
// 11. Working with Forms
// ==========================================

function submitForm() {

    let name =
        document.getElementById("name").value;

    let email =
        document.getElementById("email").value;

    if (name === "" || email === "") {

        alert("Please fill all required fields");

        return;
    }

    document.getElementById("outputMessage")
        .innerHTML =
        "Registration Successful!";

    sendRegistration();
}

// ==========================================
// 12. AJAX & Fetch API
// ==========================================

async function sendRegistration() {

    let userData = {

        name: document.getElementById("name").value,

        email: document.getElementById("email").value
    };

    setTimeout(async () => {

        try {

            let response = await fetch(
                "https://jsonplaceholder.typicode.com/posts",
                {
                    method: "POST",

                    headers: {
                        "Content-Type": "application/json"
                    },

                    body: JSON.stringify(userData)
                }
            );

            let result = await response.json();

            console.log("Server Response:", result);

            alert("Data submitted successfully");
        }

        catch (error) {

            console.error(error);

            alert("Submission failed");
        }

    }, 2000);
}

// ==========================================
// 13. Debugging and Testing
// ==========================================

function debugForm() {

    debugger;

    console.log("Debugging Form");

    let name =
        document.getElementById("name").value;

    console.log("User Name:", name);
}

// ==========================================
// 14. Additional Features
// ==========================================

// Enlarge Image
function enlargeImage(img) {

    img.style.width = "400px";
    img.style.height = "300px";
}

// Video Ready
function videoReady() {

    document.getElementById("videoMessage")
        .innerHTML = "Video ready to play";
}

// Warning Before Exit
window.onbeforeunload = function () {

    return "You have unsaved changes!";
};

// Clear Preferences
function clearPreferences() {

    localStorage.clear();

    sessionStorage.clear();

    alert("Preferences Cleared");
}

// Geolocation
function findLocation() {

    if (navigator.geolocation) {

        navigator.geolocation.getCurrentPosition(
            showPosition,
            showError,
            {
                enableHighAccuracy: true,
                timeout: 5000
            }
        );
    }

    else {

        alert("Geolocation not supported");
    }
}

// Show Location
function showPosition(position) {

    document.getElementById("location")
        .innerHTML =

        "Latitude: " +
        position.coords.latitude +

        "<br>Longitude: " +
        position.coords.longitude;
}

// Show Error
function showError(error) {

    if (error.code === 1) {

        alert("Permission Denied");
    }

    else if (error.code === 2) {

        alert("Position Unavailable");
    }

    else if (error.code === 3) {

        alert("Request Timeout");
    }
}

// ==========================================
// Final Console Message
// ==========================================

console.log("Portal Loaded Successfully");