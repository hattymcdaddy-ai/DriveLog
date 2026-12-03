function addSession() {

    const hours =
        parseFloat(
            document.getElementById("hours").value
        );

    const roadType =
        document.getElementById("roadType").value;

    const traffic =
        document.getElementById("traffic").value;

    const nightDrive =
        document.getElementById("nightDrive").checked;

    if (!hours) {
        return;
    }

    const sessions = getSessions();

    sessions.push({
        date: new Date(),
        hours,
        roadType,
        traffic,
        nightDrive
    });

    saveSessions(sessions);

    updateDashboard();
}

function updateDashboard() {

    const sessions = getSessions();

    let total = 0;
    let night = 0;

    sessions.forEach(session => {

        total += session.hours;

        if (session.nightDrive) {
            night += session.hours;
        }
    });

    const day = total - night;

    document.getElementById(
        "totalHours"
    ).textContent =
        `Total Hours: ${total.toFixed(1)}`;

    document.getElementById(
        "dayHours"
    ).textContent =
        `Day Hours: ${day.toFixed(1)}`;

    document.getElementById(
        "nightHours"
    ).textContent =
        `Night Hours: ${night.toFixed(1)}`;
}

updateDashboard();
