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

  renderHistory();
}

function deleteSession(index) {

  const sessions = getSessions();

  sessions.splice(index, 1);

  saveSessions(sessions);

  updateDashboard();
}

function editSession(index) {

  const sessions = getSessions();

  const session = sessions[index];

  const newHours = prompt(
    "Edit hours:",
    session.hours
  );

  if (newHours === null) {
    return;
  }

  const newDate = prompt(
    "Edit date:",
    session.date
  );

  if (newDate === null) {
    return;
  }

  session.hours =
    parseFloat(newHours);

  session.date =
    newDate;

  saveSessions(sessions);

  updateDashboard();
}
