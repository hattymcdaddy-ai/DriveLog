function addSession() {

  const driveDate =
  document.getElementById("driveDate").value;

  const hours = parseFloat(
    document.getElementById("hours").value
  );

  const nightDrive =
    document.getElementById("nightDrive").checked;

  if (!hours) return;

  const sessions = getSessions();

  sessions.push({
    date: driveDate,
    hours,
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

document.getElementById(
  "driveDate"
).value =
new Date().toISOString().split("T")[0];

updateDashboard();
