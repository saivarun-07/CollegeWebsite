import { createModulePage } from '../utils/modulePageGenerator.jsx';

export default createModulePage({
  title: 'Department Data Uploads',
  description: 'Department data uploads with content description and document links.',
  apiPath: 'department-data-uploads',
  columns: [
    { key: 'contentDescription', label: 'Content Description' },
    { key: 'dateUploaded', label: 'Date Uploaded' },
    { key: 'documentLink', label: 'Document Link' }
  ],
  getDefaultRow: () => ({
    contentDescription: '',
    dateUploaded: new Date().toISOString().split('T')[0],
    documentLink: ''
  })
});
