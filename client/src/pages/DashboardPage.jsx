import React from 'react';
import { Link } from 'react-router-dom';
import { useAuth } from '../state/AuthContext.jsx';

const DashboardPage = () => {
  const { user, logout } = useAuth();

  return (
    <div className="app-shell">
      <header className="top-bar">
        <div>
          <h2>Departmental Data Dashboard</h2>
          <p className="muted">
            Manage academic, faculty, student, and activity records (NAAC-ready).
          </p>
        </div>
        <div className="top-bar-user">
          <span>{user?.name}</span>
          <span className="role-badge">{user?.role}</span>
          <button type="button" onClick={logout}>
            Logout
          </button>
        </div>
      </header>
      <main className="dash-main">
        <section className="cards-grid">
          <Link to="/modules/faculty-available" className="card-link">
            <div className="card">
              <h3>Faculty Available</h3>
              <p className="muted">Faculty list with student–faculty and cadre ratios.</p>
            </div>
          </Link>
          <Link to="/modules/bos-meetings" className="card-link">
            <div className="card">
              <h3>BOS Meetings</h3>
              <p className="muted">Board of Studies meetings with MOM links.</p>
            </div>
          </Link>
          <Link to="/modules/pac-meetings" className="card-link">
            <div className="card">
              <h3>PAC Meetings</h3>
              <p className="muted">Program Advisory Committee meetings.</p>
            </div>
          </Link>
          <Link to="/modules/course-coordinator-meetings" className="card-link">
            <div className="card">
              <h3>Course Coordinator Meetings</h3>
              <p className="muted">Course coordinator meetings with course details.</p>
            </div>
          </Link>
          <Link to="/modules/group-head-meetings" className="card-link">
            <div className="card">
              <h3>Group Head Meetings</h3>
              <p className="muted">Group head meetings records.</p>
            </div>
          </Link>
          <Link to="/modules/department-data-uploads" className="card-link">
            <div className="card">
              <h3>Department Data Uploads</h3>
              <p className="muted">Department data uploads and documents.</p>
            </div>
          </Link>
          <Link to="/modules/phd-related-data" className="card-link">
            <div className="card">
              <h3>PhD Related Data</h3>
              <p className="muted">Monthly PhD registration and completion data.</p>
            </div>
          </Link>
          <Link to="/modules/visiting-faculty" className="card-link">
            <div className="card">
              <h3>Visiting Faculty</h3>
              <p className="muted">Visiting faculty records and hours spent.</p>
            </div>
          </Link>
          <Link to="/modules/student-support" className="card-link">
            <div className="card">
              <h3>Student Support</h3>
              <p className="muted">Weak students and advanced learners support.</p>
            </div>
          </Link>
          <Link to="/modules/vocational-courses" className="card-link">
            <div className="card">
              <h3>Vocational Courses</h3>
              <p className="muted">Vocational courses and training programs.</p>
            </div>
          </Link>
          <Link to="/modules/vac-courses" className="card-link">
            <div className="card">
              <h3>VAC Courses</h3>
              <p className="muted">Value Added Courses with certificates.</p>
            </div>
          </Link>
          <Link to="/modules/skill-development-guest-lectures" className="card-link">
            <div className="card">
              <h3>Skill Development / Guest Lectures</h3>
              <p className="muted">Skill development programs and guest lectures.</p>
            </div>
          </Link>
          <Link to="/modules/hackathons-other-events" className="card-link">
            <div className="card">
              <h3>Hackathons & Other Events</h3>
              <p className="muted">Hackathons, ideathons, and coding competitions.</p>
            </div>
          </Link>
          <Link to="/modules/student-participation-hackathons" className="card-link">
            <div className="card">
              <h3>Student Participation in Hackathons</h3>
              <p className="muted">Student participation in external hackathons.</p>
            </div>
          </Link>
          <Link to="/modules/industrial-visits" className="card-link">
            <div className="card">
              <h3>Industrial Visits</h3>
              <p className="muted">Industrial visits and field trips.</p>
            </div>
          </Link>
          <Link to="/modules/partial-delivery" className="card-link">
            <div className="card">
              <h3>Partial Delivery</h3>
              <p className="muted">Industry/external faculty partial course delivery.</p>
            </div>
          </Link>
        </section>
      </main>
    </div>
  );
};

export default DashboardPage;

