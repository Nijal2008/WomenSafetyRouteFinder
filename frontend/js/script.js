
// ======================================
// WOMEN SAFETY ROUTE FINDER
// Frontend JavaScript
// ======================================


// 1. INITIALIZE MAP

const map = L.map("map").setView([20.5937, 78.9629], 5);

// OpenStreetMap tiles
L.tileLayer("https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png", {
    maxZoom: 19,
    attribution: '&copy; OpenStreetMap contributors'
}).addTo(map);


// 2. MAP MARKERS

let currentLocationMarker = null;
let destinationMarker = null;

let currentPosition = null;


// 3. HTML ELEMENTS

const locationBtn = document.getElementById("locationBtn");

const startLocation = document.getElementById("startLocation");

const destination = document.getElementById("destination");

const findRouteBtn = document.getElementById("findRouteBtn");

const clearBtn = document.getElementById("clearBtn");

const statusMessage = document.getElementById("statusMessage");


// 4. UPDATE STATUS MESSAGE

function showMessage(message) {
    statusMessage.textContent = message;
}


// 5. GET CURRENT LOCATION

locationBtn.addEventListener("click", function () {

    if (!navigator.geolocation) {
        showMessage("Geolocation is not supported by your browser.");
        return;
    }

    showMessage("Detecting your current location...");

    navigator.geolocation.getCurrentPosition(

        function (position) {

            const latitude = position.coords.latitude;

            const longitude = position.coords.longitude;

            currentPosition = {
                latitude: latitude,
                longitude: longitude
            };

            // Move map to current location
            map.setView([latitude, longitude], 15);

            // Remove previous marker
            if (currentLocationMarker) {
                map.removeLayer(currentLocationMarker);
            }

            // Add current location marker
            currentLocationMarker = L.marker([
                latitude,
                longitude
            ]).addTo(map);

            currentLocationMarker.bindPopup(
                "<b>Your Current Location</b>"
            ).openPopup();

            // Fill starting location
            startLocation.value =
                latitude.toFixed(6) + ", " +
                longitude.toFixed(6);

            showMessage(
                "Current location detected successfully!"
            );

        },

        function (error) {

            let message = "Unable to detect your location.";

            if (error.code === 1) {
                message = "Location permission denied. Please allow location access.";
            } else if (error.code === 2) {
                message = "Your current location is unavailable.";
            } else if (error.code === 3) {
                message = "Location request timed out. Please try again.";
            }

            showMessage(message);

        },

        {
            enableHighAccuracy: true,
            timeout: 15000,
            maximumAge: 0
        }

    );

});


// 6. FIND SAFE ROUTE BUTTON

findRouteBtn.addEventListener("click", function () {

    const start = startLocation.value.trim();

    const end = destination.value.trim();

    if (start === "") {
        showMessage("Please enter your starting location.");
        startLocation.focus();
        return;
    }

    if (end === "") {
        showMessage("Please enter your destination.");
        destination.focus();
        return;
    }

    // Routing API will be connected in the next phase.
    showMessage(
        "Your locations are ready. Route calculation will be enabled after backend and routing API integration."
    );

});


// 7. CLEAR BUTTON

clearBtn.addEventListener("click", function () {

    startLocation.value = "";

    destination.value = "";

    currentPosition = null;

    if (currentLocationMarker) {
        map.removeLayer(currentLocationMarker);
        currentLocationMarker = null;
    }

    if (destinationMarker) {
        map.removeLayer(destinationMarker);
        destinationMarker = null;
    }

    document.getElementById("distance").textContent = "-- km";

    document.getElementById("travelTime").textContent = "-- min";

    document.getElementById("safetyStatus").textContent =
        "Not evaluated";

    map.setView([20.5937, 78.9629], 5);

    showMessage("All fields have been cleared.");

});


// 8. NEARBY FACILITY BUTTONS

const facilityButtons = document.querySelectorAll(".facility-btn");

facilityButtons.forEach(function (button) {

    button.addEventListener("click", function () {

        const facility = button.dataset.facility;

        if (facility === "police") {

            showMessage(
                "Nearby police station search will be enabled in the API integration phase."
            );

        } else if (facility === "hospital") {

            showMessage(
                "Nearby hospital search will be enabled in the API integration phase."
            );

        }

        document.getElementById("facilities").scrollIntoView({
            behavior: "smooth"
        });

    });

});


// 9. INITIALIZATION

window.addEventListener("load", function () {

    map.invalidateSize();

    console.log("Women Safety Route Finder frontend loaded.");

});
