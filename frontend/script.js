
// AWS Cloud Resume Challenge

const API_URL =
    "https://eonka888x0.execute-api.us-east-1.amazonaws.com/visitor-count";

async function updateVisitorCount() {
    const counterElement =
        document.getElementById("visitor-count");

    if (!counterElement) {
        console.error("Visitor counter element not found.");
        return;
    }

    counterElement.textContent = "Loading...";

    try {
        const response = await fetch(API_URL, {
            method: "POST",
            headers: {
                "Content-Type": "application/json"
            }
        });

        if (!response.ok) {
            throw new Error(
                `HTTP error: ${response.status}`
            );
        }

        const data = await response.json();

        if (!Number.isInteger(data.visitor_count)) {
            throw new Error("Invalid visitor count received.");
        }

        counterElement.textContent = data.visitor_count;

    } catch (error) {
        console.error(
            "Failed to retrieve visitor count:",
            error
        );

        counterElement.textContent = "Unavailable";
    }
}

document.addEventListener(
    "DOMContentLoaded",
    updateVisitorCount
);
