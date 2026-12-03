function getSessions() {
    return JSON.parse(
        localStorage.getItem("sessions")
    ) || [];
}

function saveSessions(sessions) {
    localStorage.setItem(
        "sessions",
        JSON.stringify(sessions)
    );
}
