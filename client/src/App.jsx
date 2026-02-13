import React from 'react';
import { Navigate, Route, Routes } from 'react-router-dom';
import { useAuth } from './state/AuthContext.jsx';
import LoginPage from './pages/LoginPage.jsx';
import DashboardPage from './pages/DashboardPage.jsx';
import FacultyAvailablePage from './pages/FacultyAvailablePage.jsx';
import BosMeetingsPage from './pages/BosMeetingsPage.jsx';
import PacMeetingsPage from './pages/PacMeetingsPage.jsx';
import CourseCoordinatorMeetingsPage from './pages/CourseCoordinatorMeetingsPage.jsx';
import GroupHeadMeetingsPage from './pages/GroupHeadMeetingsPage.jsx';
import DepartmentDataUploadsPage from './pages/DepartmentDataUploadsPage.jsx';
import PhdRelatedDataPage from './pages/PhdRelatedDataPage.jsx';
import VisitingFacultyPage from './pages/VisitingFacultyPage.jsx';
import StudentSupportPage from './pages/StudentSupportPage.jsx';
import VocationalCoursesPage from './pages/VocationalCoursesPage.jsx';
import VacCoursesPage from './pages/VacCoursesPage.jsx';
import SkillDevelopmentGuestLecturesPage from './pages/SkillDevelopmentGuestLecturesPage.jsx';
import HackathonsOtherEventsPage from './pages/HackathonsOtherEventsPage.jsx';
import StudentParticipationHackathonsPage from './pages/StudentParticipationHackathonsPage.jsx';
import IndustrialVisitsPage from './pages/IndustrialVisitsPage.jsx';
import PartialDeliveryPage from './pages/PartialDeliveryPage.jsx';

const ProtectedRoute = ({ children }) => {
  const { user, loading } = useAuth();
  if (loading) return <div className="center">Loading...</div>;
  if (!user) return <Navigate to="/login" replace />;
  return children;
};

const App = () => {
  return (
    <Routes>
      <Route path="/login" element={<LoginPage />} />
      <Route
        path="/"
        element={
          <ProtectedRoute>
            <DashboardPage />
          </ProtectedRoute>
        }
      />
      <Route
        path="/modules/faculty-available"
        element={
          <ProtectedRoute>
            <FacultyAvailablePage />
          </ProtectedRoute>
        }
      />
      <Route
        path="/modules/bos-meetings"
        element={
          <ProtectedRoute>
            <BosMeetingsPage />
          </ProtectedRoute>
        }
      />
      <Route
        path="/modules/pac-meetings"
        element={
          <ProtectedRoute>
            <PacMeetingsPage />
          </ProtectedRoute>
        }
      />
      <Route
        path="/modules/course-coordinator-meetings"
        element={
          <ProtectedRoute>
            <CourseCoordinatorMeetingsPage />
          </ProtectedRoute>
        }
      />
      <Route
        path="/modules/group-head-meetings"
        element={
          <ProtectedRoute>
            <GroupHeadMeetingsPage />
          </ProtectedRoute>
        }
      />
      <Route
        path="/modules/department-data-uploads"
        element={
          <ProtectedRoute>
            <DepartmentDataUploadsPage />
          </ProtectedRoute>
        }
      />
      <Route
        path="/modules/phd-related-data"
        element={
          <ProtectedRoute>
            <PhdRelatedDataPage />
          </ProtectedRoute>
        }
      />
      <Route
        path="/modules/visiting-faculty"
        element={
          <ProtectedRoute>
            <VisitingFacultyPage />
          </ProtectedRoute>
        }
      />
      <Route
        path="/modules/student-support"
        element={
          <ProtectedRoute>
            <StudentSupportPage />
          </ProtectedRoute>
        }
      />
      <Route
        path="/modules/vocational-courses"
        element={
          <ProtectedRoute>
            <VocationalCoursesPage />
          </ProtectedRoute>
        }
      />
      <Route
        path="/modules/vac-courses"
        element={
          <ProtectedRoute>
            <VacCoursesPage />
          </ProtectedRoute>
        }
      />
      <Route
        path="/modules/skill-development-guest-lectures"
        element={
          <ProtectedRoute>
            <SkillDevelopmentGuestLecturesPage />
          </ProtectedRoute>
        }
      />
      <Route
        path="/modules/hackathons-other-events"
        element={
          <ProtectedRoute>
            <HackathonsOtherEventsPage />
          </ProtectedRoute>
        }
      />
      <Route
        path="/modules/student-participation-hackathons"
        element={
          <ProtectedRoute>
            <StudentParticipationHackathonsPage />
          </ProtectedRoute>
        }
      />
      <Route
        path="/modules/industrial-visits"
        element={
          <ProtectedRoute>
            <IndustrialVisitsPage />
          </ProtectedRoute>
        }
      />
      <Route
        path="/modules/partial-delivery"
        element={
          <ProtectedRoute>
            <PartialDeliveryPage />
          </ProtectedRoute>
        }
      />
    </Routes>
  );
};

export default App;

