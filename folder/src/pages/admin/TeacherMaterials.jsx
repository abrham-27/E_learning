
import React, { useState, useEffect } from "react";
import { ToastContainer, toast } from "react-toastify";
import "react-toastify/dist/ReactToastify.css";
import API from "../../services/api";
import { useAuth } from "../../contexts/AuthContext";

export default function TeacherMaterials({ type = "materials" }) {
  const [courses, setCourses] = useState([]);
  const [loading, setLoading] = useState(false);
  const [selectedCourse, setSelectedCourse] = useState(null); // For detail view if needed
  const { user } = useAuth();
  const [view, setView] = useState("table"); // "table", "details"

  const isVideos = type === "videos";
  const title = isVideos ? "Teacher Videos" : "Teacher Materials";
  const icon = isVideos ? "🎥" : "📄";

  useEffect(() => {
    if (user && user.role === 'ADMIN') {
      fetchAllCourses();
    }
  }, [user]);

  const fetchAllCourses = async () => {
    setLoading(true);
    try {
      const response = await API.get("/admin/all-courses-with-teachers");
      // Filter if needed based on type? 
      // User asked for "uploaded materials by the teacher... links for each courses"
      // If type is videos, maybe only show courses with videos?
      // For now, showing ALL courses as requested ("all uploaded materials/courses")
      // We can sort/filter client side if needed.
      setCourses(response.data || []);
    } catch (error) {
      console.error("Error fetching admin courses:", error);
      toast.error("Failed to load courses table.");
    } finally {
      setLoading(false);
    }
  };

  const handleDelete = async (courseId, courseTitle) => {
    if (!window.confirm(`Are you sure you want to delete "${courseTitle}"?`)) {
      return;
    }
    try {
      await API.delete(`/admin/courses/${courseId}`);
      toast.success("Course deleted successfully");
      setCourses(courses.filter(c => c.courseId !== courseId));
    } catch (error) {
      console.error("Delete failed:", error);
      toast.error("Failed to delete course.");
    }
  };

  const handleView = async (courseId) => {
    setLoading(true);
    try {
      const response = await API.get(`/admin/courses/${courseId}`);
      setSelectedCourse(response.data);
      setView("details");
    } catch (error) {
      toast.error("Failed to fetch details");
    } finally {
      setLoading(false);
    }
  };

  const goBack = () => {
    setView("table");
    setSelectedCourse(null);
  };

  // Render Table
  const renderTable = () => (
    <div className="table-container" style={{ overflowX: "auto", background: "white", padding: "20px", borderRadius: "8px", boxShadow: "0 2px 8px rgba(0,0,0,0.1)" }}>
      <table style={{ width: "100%", borderCollapse: "collapse", minWidth: "800px" }}>
        <thead>
          <tr style={{ background: "#f8f9fa", borderBottom: "2px solid #dee2e6", textAlign: "left" }}>
            <th style={{ padding: "12px" }}>Teacher Name</th>
            <th style={{ padding: "12px" }}>Department</th>
            <th style={{ padding: "12px" }}>Email</th>
            <th style={{ padding: "12px" }}>Course Title</th>
            <th style={{ padding: "12px" }}>Counts</th>
            <th style={{ padding: "12px" }}>Actions</th>
          </tr>
        </thead>
        <tbody>
          {courses.length === 0 ? (
            <tr>
              <td colSpan="6" style={{ padding: "20px", textAlign: "center", color: "#666" }}>
                No courses found.
              </td>
            </tr>
          ) : (
            courses.map((course) => (
              <tr key={course.courseId} style={{ borderBottom: "1px solid #eee" }}>
                <td style={{ padding: "12px", fontWeight: "500" }}>{course.teacherName}</td>
                <td style={{ padding: "12px", color: "#555" }}>{course.teacherDepartment}</td>
                <td style={{ padding: "12px", color: "#555" }}>{course.teacherEmail}</td>
                <td style={{ padding: "12px", color: "#007bff", fontWeight: "500" }}>
                  {course.title} <span style={{ fontSize: '0.8em', color: '#999' }}>({course.code})</span>
                </td>
                <td style={{ padding: "12px" }}>
                  <span title="Materials">📄 {course.materialsCount}</span>
                  <span title="Videos" style={{ marginLeft: '10px' }}>🎥 {course.videosCount}</span>
                </td>
                <td style={{ padding: "12px" }}>
                  <button
                    onClick={() => handleView(course.courseId)}
                    style={{ marginRight: "10px", padding: "5px 10px", background: "#3498db", color: "white", border: "none", borderRadius: "4px", cursor: "pointer" }}
                  >
                    View
                  </button>
                  <button
                    onClick={() => handleDelete(course.courseId, course.title)}
                    style={{ padding: "5px 10px", background: "#e74c3c", color: "white", border: "none", borderRadius: "4px", cursor: "pointer" }}
                  >
                    Delete
                  </button>
                </td>
              </tr>
            ))
          )}
        </tbody>
      </table>
    </div>
  );

  // Re-using existing details view logic (simplified)
  const renderCourseDetails = () => (
    <div className="course-details-view">
      <div className="page-header" style={{ marginBottom: "20px" }}>
        <button onClick={goBack} style={{ padding: "8px 16px", cursor: "pointer", background: "#eee", border: "none", borderRadius: "4px" }}>
          ← Back
        </button>
        <h2 style={{ marginTop: "10px" }}>Details: {selectedCourse?.title}</h2>
      </div>

      {/* Materials List */}
      <div style={{ marginBottom: "30px" }}>
        <h3>📄 Materials</h3>
        {selectedCourse?.materials?.length > 0 ? (
          <ul style={{ listStyle: "none", padding: 0 }}>
            {selectedCourse.materials.map(m => (
              <li key={m.id} style={{ padding: "10px", borderBottom: "1px solid #eee", display: "flex", justifyContent: "space-between" }}>
                <span>{m.title} ({m.fileName})</span>
                <span style={{ fontSize: "0.8rem", color: "#888" }}>{new Date(m.createdAt).toLocaleDateString()}</span>
              </li>
            ))}
          </ul>
        ) : <p>No materials.</p>}
      </div>

      {/* Videos List */}
      <div>
        <h3>🎥 Videos</h3>
        {selectedCourse?.videos?.length > 0 ? (
          <ul style={{ listStyle: "none", padding: 0 }}>
            {selectedCourse.videos.map(v => (
              <li key={v.id} style={{ padding: "10px", borderBottom: "1px solid #eee", display: "flex", justifyContent: "space-between" }}>
                <span>{v.title}</span>
                <a href={`http://localhost:8080/api/videos/${v.id}`} target="_blank" rel="noreferrer" style={{ color: "#007bff" }}>Download/View</a>
              </li>
            ))}
          </ul>
        ) : <p>No videos.</p>}
      </div>
    </div>
  );

  return (
    <div className="teacher-materials-page" style={{ padding: "20px" }}>
      <ToastContainer position="top-right" autoClose={3000} />
      <h1 style={{ marginBottom: "20px" }}>{icon} {title} Management</h1>

      {loading && <p>Loading...</p>}

      {!loading && view === "table" && renderTable()}
      {!loading && view === "details" && selectedCourse && renderCourseDetails()}
    </div>
  );
}