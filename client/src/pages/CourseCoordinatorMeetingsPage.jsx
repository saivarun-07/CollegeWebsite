import { createModulePage } from '../utils/modulePageGenerator.jsx';

export default createModulePage({
  title: 'Course Coordinator Meetings',
  description: 'Course coordinator meetings with course details and MOM links.',
  apiPath: 'course-coordinator-meetings',
  columns: [
    { key: 'academicYear', label: 'Academic Year' },
    { key: 'yearStandard', label: 'Year/Standard' },
    { key: 'semester', label: 'Semester' },
    { key: 'courseTitle', label: 'Course Title' },
    { key: 'courseCoordinator', label: 'Course Coordinator' },
    { key: 'dateOfMeeting', label: 'Date' },
    { key: 'momLink', label: 'MOM Link' }
  ],
  getDefaultRow: () => ({
    academicYear: '',
    yearStandard: '',
    semester: '',
    courseTitle: '',
    courseCoordinator: '',
    dateOfMeeting: new Date().toISOString().split('T')[0],
    momLink: ''
  })
});
