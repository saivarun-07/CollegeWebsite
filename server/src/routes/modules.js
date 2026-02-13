import express from 'express';
import { authRequired, requireRole, ROLES } from '../middleware/auth.js';

const router = express.Router();

const commonListHandler = (modelName) => async (req, res) => {
  const prisma = req.prisma;
  const { academicYear, semester, status } = req.query;
  const where = {};
  if (academicYear) where.academicYear = academicYear;
  if (semester) where.semester = semester;
  if (status) where.status = status;

  const records = await prisma[modelName].findMany({
    where,
    orderBy: { createdAt: 'desc' },
    include: {
      lastEditedBy: { select: { id: true, name: true, email: true } }
    }
  });
  res.json(records);
};

const commonCreateHandler = (modelName) => async (req, res) => {
  const prisma = req.prisma;
  const data = req.body;
  const now = new Date();
  const userId = req.user.id;
  const record = await prisma[modelName].create({
    data: {
      ...data,
      status: data.status || 'DRAFT',
      createdById: userId,
      updatedById: userId,
      lastEditedAt: now
    }
  });
  res.status(201).json(record);
};

const commonUpdateHandler = (modelName) => async (req, res) => {
  const prisma = req.prisma;
  const id = Number(req.params.id);
  const existing = await prisma[modelName].findUnique({ where: { id } });
  if (!existing) return res.status(404).json({ error: 'Not found' });
  if (existing.status === 'FINAL' && req.user.role !== ROLES.ADMIN) {
    return res.status(403).json({ error: 'Only admin can edit FINAL records' });
  }
  const data = req.body;
  const now = new Date();
  const updated = await prisma[modelName].update({
    where: { id },
    data: {
      ...data,
      updatedById: req.user.id,
      lastEditedAt: now
    }
  });
  res.json(updated);
};

const commonFinalizeHandler = (modelName) => async (req, res) => {
  const prisma = req.prisma;
  const id = Number(req.params.id);
  const existing = await prisma[modelName].findUnique({ where: { id } });
  if (!existing) return res.status(404).json({ error: 'Not found' });
  if (existing.status === 'FINAL') {
    return res.status(400).json({ error: 'Already FINAL' });
  }
  const now = new Date();
  const updated = await prisma[modelName].update({
    where: { id },
    data: {
      status: 'FINAL',
      updatedById: req.user.id,
      lastEditedAt: now
    }
  });
  res.json(updated);
};

// Protect all module routes
router.use(authRequired);

// Faculty Available example
router.get(
  '/faculty-available',
  requireRole(ROLES.VIEWER, ROLES.EDITOR, ROLES.ADMIN),
  commonListHandler('facultyAvailable')
);

router.post(
  '/faculty-available',
  requireRole(ROLES.EDITOR, ROLES.ADMIN),
  commonCreateHandler('facultyAvailable')
);

router.put(
  '/faculty-available/:id',
  requireRole(ROLES.EDITOR, ROLES.ADMIN),
  commonUpdateHandler('facultyAvailable')
);

router.post(
  '/faculty-available/:id/finalize',
  requireRole(ROLES.EDITOR, ROLES.ADMIN),
  commonFinalizeHandler('facultyAvailable')
);

// Helper to create routes for a module
const createModuleRoutes = (path, modelName) => {
  router.get(`/${path}`, requireRole(ROLES.VIEWER, ROLES.EDITOR, ROLES.ADMIN), commonListHandler(modelName));
  router.post(`/${path}`, requireRole(ROLES.EDITOR, ROLES.ADMIN), commonCreateHandler(modelName));
  router.put(`/${path}/:id`, requireRole(ROLES.EDITOR, ROLES.ADMIN), commonUpdateHandler(modelName));
  router.post(`/${path}/:id/finalize`, requireRole(ROLES.EDITOR, ROLES.ADMIN), commonFinalizeHandler(modelName));
};

// Create routes for all modules
createModuleRoutes('bos-meetings', 'bosMeeting');
createModuleRoutes('pac-meetings', 'pacMeeting');
createModuleRoutes('course-coordinator-meetings', 'courseCoordinatorMeeting');
createModuleRoutes('group-head-meetings', 'groupHeadMeeting');
createModuleRoutes('department-data-uploads', 'departmentDataUpload');
createModuleRoutes('phd-related-data', 'phdRelatedData');
createModuleRoutes('visiting-faculty', 'visitingFaculty');
createModuleRoutes('student-support', 'studentSupport');
createModuleRoutes('vocational-courses', 'vocationalCourse');
createModuleRoutes('vac-courses', 'vacCourse');
createModuleRoutes('skill-development-guest-lectures', 'skillDevelopmentGuestLecture');
createModuleRoutes('hackathons-other-events', 'hackathonOtherEvent');
createModuleRoutes('student-participation-hackathons', 'studentParticipationHackathon');
createModuleRoutes('industrial-visits', 'industrialVisit');
createModuleRoutes('partial-delivery', 'partialDelivery');

export default router;

