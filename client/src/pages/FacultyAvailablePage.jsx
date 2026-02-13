import React, { useEffect, useState } from 'react';
import axios from 'axios';
import EditableTable from '../components/EditableTable.jsx';
import { useAuth } from '../state/AuthContext.jsx';

const columns = [
  { key: 'facultyName', label: 'Faculty Name' }
];

const FacultyAvailablePage = () => {
  const { user } = useAuth();
  const [rows, setRows] = useState([]);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState('');

  const loadData = async () => {
    setLoading(true);
    setError('');
    try {
      const res = await axios.get('/api/modules/faculty-available');
      setRows(res.data);
    } catch (e) {
      setError('Failed to load data');
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    if (user) {
      loadData();
    }
  }, [user]);

  const handleAddRow = () => {
    setRows((prev) => [
      ...prev,
      {
        id: undefined,
        facultyName: '',
        status: 'DRAFT'
      }
    ]);
  };

  const handleChangeCell = (row, key, value) => {
    setRows((prev) =>
      prev.map((r) => (r === row ? { ...r, [key]: value } : r))
    );
  };

  const persistRow = async (row, finalize) => {
    setLoading(true);
    try {
      if (!row.id) {
        const res = await axios.post('/api/modules/faculty-available', {
          facultyName: row.facultyName,
          status: finalize ? 'FINAL' : 'DRAFT'
        });
        setRows((prev) =>
          prev.map((r) => (r === row ? res.data : r))
        );
      } else if (finalize) {
        const res = await axios.post(
          `/api/modules/faculty-available/${row.id}/finalize`
        );
        setRows((prev) => prev.map((r) => (r.id === row.id ? res.data : r)));
      } else {
        const res = await axios.put(
          `/api/modules/faculty-available/${row.id}`,
          {
            facultyName: row.facultyName
          }
        );
        setRows((prev) => prev.map((r) => (r.id === row.id ? res.data : r)));
      }
    } catch (e) {
      // eslint-disable-next-line no-console
      console.error(e);
    } finally {
      setLoading(false);
    }
  };

  const handleSaveDraft = (row) => persistRow(row, false);
  const handleFinalize = (row) => persistRow(row, true);

  return (
    <div className="app-shell">
      <header className="top-bar">
        <div>
          <h2>Faculty Available</h2>
          <p className="muted">
            Maintain faculty list with student–faculty and cadre ratios. Draft and final
            submissions are tracked.
          </p>
        </div>
      </header>
      <main className="page-main">
        {error && <div className="error">{error}</div>}
        <EditableTable
          columns={columns}
          rows={rows}
          onChangeCell={handleChangeCell}
          onAddRow={handleAddRow}
          onSaveDraft={handleSaveDraft}
          onFinalize={handleFinalize}
          loading={loading}
        />
      </main>
    </div>
  );
};

export default FacultyAvailablePage;

