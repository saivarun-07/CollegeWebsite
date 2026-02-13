// Utility to generate module page components with common patterns
import React, { useEffect, useState } from 'react';
import axios from 'axios';
import EditableTable from '../components/EditableTable.jsx';
import { useAuth } from '../state/AuthContext.jsx';

export const createModulePage = (moduleConfig) => {
  const {
    title,
    description,
    apiPath,
    columns,
    getDefaultRow
  } = moduleConfig;

  return () => {
    const { user } = useAuth();
    const [rows, setRows] = useState([]);
    const [loading, setLoading] = useState(false);
    const [error, setError] = useState('');

    const loadData = async () => {
      setLoading(true);
      setError('');
      try {
        const res = await axios.get(`/api/modules/${apiPath}`);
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
      setRows((prev) => [...prev, { ...getDefaultRow(), status: 'DRAFT' }]);
    };

    const handleChangeCell = (row, key, value) => {
      setRows((prev) =>
        prev.map((r) => (r === row ? { ...r, [key]: value } : r))
      );
    };

    const persistRow = async (row, finalize) => {
      setLoading(true);
      try {
        const payload = { ...row };
        delete payload.id;
        delete payload.status;
        delete payload.createdAt;
        delete payload.updatedAt;
        delete payload.lastEditedAt;
        delete payload.lastEditedBy;
        delete payload.createdBy;
        delete payload.updatedBy;

        if (!row.id) {
          const res = await axios.post(`/api/modules/${apiPath}`, {
            ...payload,
            status: finalize ? 'FINAL' : 'DRAFT'
          });
          setRows((prev) => prev.map((r) => (r === row ? res.data : r)));
        } else if (finalize) {
          const res = await axios.post(
            `/api/modules/${apiPath}/${row.id}/finalize`
          );
          setRows((prev) => prev.map((r) => (r.id === row.id ? res.data : r)));
        } else {
          const res = await axios.put(`/api/modules/${apiPath}/${row.id}`, payload);
          setRows((prev) => prev.map((r) => (r.id === row.id ? res.data : r)));
        }
        await loadData(); // Refresh data
      } catch (e) {
        console.error(e);
        setError('Failed to save data');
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
            <h2>{title}</h2>
            <p className="muted">{description}</p>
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
};