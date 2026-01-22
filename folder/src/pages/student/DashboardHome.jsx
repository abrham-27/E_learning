import React from "react";

export default function DashboardHome({ setActiveSection }) {
  return (
    <div>
      <h1>Welcome Student 👋</h1>
      <p>Access your lessons, videos, results, and manage your account.</p>

      <div className="stats-grid">
        <div
          className="stat-card"
          onClick={() => setActiveSection("materials")}
          style={{ cursor: "pointer" }}
        >
          📚 Materials
        </div>
        <div
          className="stat-card"
          onClick={() => setActiveSection("videos")}
          style={{ cursor: "pointer" }}
        >
          🎥 Videos
        </div>
        <div
          className="stat-card"
          onClick={() => setActiveSection("results")}
          style={{ cursor: "pointer" }}
        >
          📝 Results
        </div>
      </div>
    </div>
  );
}
