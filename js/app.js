let editingIndex = null;

function addSession() {

  const driveDate =
    document.getElementById(
      "driveDate"
    ).value;

  const hours =
    parseFloat(
      document.getElementById(
        "hours"
      ).value
    );

  const roadType =
    document.getElementById(
      "roadType"
    ).value;

  const traffic =
    document.getElementById(
      "traffic"
    ).value;

  const nightDrive =
    document.getElementById(
      "nightDrive"
    ).checked;

  if (!hours) return;

  const sessions =
    getSessions();

  const sessionData = {
    date: driveDate,
    hours,
    roadType,
    traffic,
    nightDrive
  };

  if (editingIndex !== null) {

    sessions[editingIndex] =
      sessionData;

    editingIndex = null;

    document.getElementById(
      "saveButton"
    ).textContent =
      "Save Session";

  } else {

    sessions.push(
      sessionData
    );
  }

  saveSessions(
    sessions
  );

  document.getElementById(
    "hours"
  ).value = "";

  document.getElementById(
    "nightDrive"
  ).checked = false;

  updateDashboard();
}

function editSession(index) {

  const sessions = getSessions();

  const session = sessions[index];

  document.getElementById(
    "driveDate"
  ).value = session.date;

  document.getElementById(
    "hours"
  ).value = session.hours;

  document.getElementById(
    "roadType"
  ).value = session.roadType;

  document.getElementById(
    "traffic"
  ).value = session.traffic;

  document.getElementById(
    "nightDrive"
  ).checked = session.nightDrive;

  editingIndex = index;

  document.getElementById(
    "saveButton"
  ).textContent = "Update Session";
}

function updateDashboard() {

  const sessions = getSessions();

  let total = 0;
let night = 0;

let highway = 0;
let city = 0;

  sessions.forEach(session => {

    total += session.hours;

    if (session.nightDrive) {
      night += session.hours;
    }

    sessions.forEach(session => {

  total += session.hours;

  if (session.nightDrive) {
    night += session.hours;
  }

  if (session.roadType === "Highway") {
    highway += session.hours;
  }

  if (session.roadType === "City") {
    city += session.hours;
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

    document.getElementById(
  "highwayHours"
).textContent =
  `Highway Hours: ${highway.toFixed(1)}`;

document.getElementById(
  "cityHours"
).textContent =
  `City Hours: ${city.toFixed(1)}`;

  renderHistory();
}

function deleteSession(index) {

  const sessions = getSessions();

  sessions.splice(index, 1);

  alert("Session updated!");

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

if (newDate.trim() !== "") {
    session.date = newDate;
}

saveSessions(sessions);

updateDashboard();
}

  function formatDate(dateString) {

  const date =
    new Date(dateString);

  const month =
    String(
      date.getMonth() + 1
    ).padStart(2, "0");

  const day =
    String(
      date.getDate()
    ).padStart(2, "0");

  const year =
    String(
      date.getFullYear()
    ).slice(-2);

  return `${month}/${day}/${year}`;
}

  function renderHistory() {

  const sessions = getSessions();

  const history =
    document.getElementById("historyList");

  if (sessions.length === 0) {

    history.innerHTML =
      "No sessions recorded yet.";

    return;
  }

  history.innerHTML = "";

  sessions
    .slice()
    .reverse()
    .forEach((session, index) => {

      const actualIndex =
        sessions.length - 1 - index;

      const item =
        document.createElement("div");

      item.className =
        "history-item";

      item.innerHTML = `
        <strong>${formatDate(session.date)}</strong>
        ${session.hours} hrs |
        ${session.nightDrive ? "Night" : "Day"}
        <br><br>

        <button onclick="editSession(${actualIndex})">
          Edit
        </button>

        <button onclick="deleteSession(${actualIndex})">
          Delete
        </button>
      `;

      history.appendChild(item);
    });
}

  updateDashboard();
