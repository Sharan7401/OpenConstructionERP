// DDC-CWICR-OE: DataDrivenConstruction · OpenConstructionERP
// Copyright (c) 2026 Artem Boiko / DataDrivenConstruction
//
// RDash-aligned 15-group navigation catalogue (Phase 4).
// Every retained route is organized into one of the 15 primary SaaS groups.

import type { LucideIcon } from 'lucide-react';

import {
  Activity,
  AlertOctagon,
  BarChart3,
  BookOpen,
  Bot,
  Box,
  Boxes,
  Briefcase,
  CalendarDays,
  Camera,
  ClipboardCheck,
  ClipboardList,
  Database,
  FileBarChart,
  FileCheck,
  FileEdit,
  FileText,
  FolderOpen,
  GitBranch,
  GitCompare,
  Globe,
  HardDrive,
  HardHat,
  HelpCircle,
  Inbox,
  Landmark,
  Layers,
  LayoutDashboard,
  Link2,
  ListChecks,
  MessageSquare,
  Package,
  PackageCheck,
  PencilRuler,
  Scale,
  Send,
  ShieldCheck,
  SlidersHorizontal,
  Table2,
  Timer,
  TrendingUp,
  Users,
  Wallet,
  Warehouse,
  Building2,
  Bell,
} from 'lucide-react';

export interface NavItem {
  labelKey: string;
  defaultLabel?: string;
  to: string;
  icon: LucideIcon;
  badge?: string;
  highlight?: boolean;
  moduleKey?: string;
  advancedOnly?: boolean;
  tourId?: string;
  helpKey?: string;
  defaultHelp?: string;
  roleGate?: ('admin' | 'manager' | 'editor' | 'viewer')[];
  adminOnly?: boolean;
}

export interface NavGroup {
  id: string;
  labelKey: string;
  defaultLabel?: string;
  descriptionKey?: string;
  defaultDescription?: string;
  items: NavItem[];
  defaultOpen: boolean;
  hideInSimple?: boolean;
  brand?: 'design';
  keepInView?: boolean;
  separator?: boolean;
  dynamicGroupKey?: string;
  emptyItem?: NavItem;
}

export const LEARN_GROUP_ID = 'grp_learn';

export const navGroups: NavGroup[] = [
  // 1. Dashboard
  {
    id: 'grp_dashboard',
    labelKey: 'sidebar.group.dashboard',
    defaultLabel: 'Dashboard',
    defaultOpen: true,
    items: [
      { labelKey: 'nav.dashboard', defaultLabel: 'Dashboard', to: '/', icon: LayoutDashboard },
    ],
  },

  // 2. Projects
  {
    id: 'grp_projects',
    labelKey: 'sidebar.group.projects',
    defaultLabel: 'Projects',
    defaultOpen: true,
    items: [
      { labelKey: 'projects.title', defaultLabel: 'Projects', to: '/projects', icon: FolderOpen, tourId: 'projects' },
      { labelKey: 'nav.timeline', defaultLabel: 'Activity History', to: '/timeline', icon: Activity },
    ],
  },

  // 3. CRM
  {
    id: 'grp_crm',
    labelKey: 'sidebar.group.crm',
    defaultLabel: 'CRM',
    defaultOpen: false,
    items: [
      { labelKey: 'nav.crm', defaultLabel: 'Leads & Pipeline', to: '/crm', icon: Briefcase, moduleKey: 'crm' },
      { labelKey: 'contacts.title', defaultLabel: 'Clients & Contacts', to: '/contacts', icon: Users },
      { labelKey: 'nav.quote_capture', defaultLabel: 'Quotations', to: '/quotes', icon: FileText, moduleKey: 'quote_capture' },
    ],
  },

  // 4. Planning & Schedule
  {
    id: 'grp_planning',
    labelKey: 'sidebar.group.planning',
    defaultLabel: 'Planning & Schedule',
    defaultOpen: false,
    items: [
      { labelKey: 'schedule.title', defaultLabel: 'Gantt & WBS', to: '/schedule', icon: CalendarDays, moduleKey: 'schedule' },
      { labelKey: 'nav.deadlines', defaultLabel: 'Milestones & Deadlines', to: '/deadlines', icon: Timer, moduleKey: 'deadlines' },
    ],
  },

  // 5. Site Management
  {
    id: 'grp_site',
    labelKey: 'sidebar.group.site',
    defaultLabel: 'Site Management',
    defaultOpen: false,
    items: [
      { labelKey: 'nav.daily_diary', defaultLabel: 'Daily Progress (DPR)', to: '/daily-diary', icon: BookOpen, moduleKey: 'daily_diary' },
      { labelKey: 'nav.field_reports', defaultLabel: 'Site Surveys & Reports', to: '/field-reports', icon: ClipboardList, moduleKey: 'fieldreports' },
      { labelKey: 'nav.photos', defaultLabel: 'Site Photos', to: '/photos', icon: Camera, moduleKey: 'photos' },
      { labelKey: 'nav.measurement_book', defaultLabel: 'Installed Measurements', to: '/measurement-book', icon: PencilRuler, moduleKey: 'measurement_book' },
      { labelKey: 'inspections.title', defaultLabel: 'Quality Inspections', to: '/inspections', icon: ClipboardCheck, moduleKey: 'inspections' },
      { labelKey: 'nav.punchlist', defaultLabel: 'Snag Management', to: '/punchlist', icon: ListChecks, moduleKey: 'punchlist' },
      { labelKey: 'safety.title', defaultLabel: 'Safety Checklists', to: '/safety', icon: HardHat, moduleKey: 'safety' },
      { labelKey: 'ncr.title', defaultLabel: 'Non-Conformance (NCR)', to: '/ncr', icon: AlertOctagon, moduleKey: 'ncr' },
      { labelKey: 'closeout.title', defaultLabel: 'Project Handover', to: '/closeout', icon: PackageCheck, moduleKey: 'closeout' },
    ],
  },

  // 6. Designs & Documents
  {
    id: 'grp_designs',
    labelKey: 'sidebar.group.designs',
    defaultLabel: 'Designs & Documents',
    defaultOpen: false,
    items: [
      { labelKey: 'nav.documents', defaultLabel: 'Project Documents', to: '/files', icon: HardDrive },
      { labelKey: 'nav.plan_room', defaultLabel: 'Drawing Register', to: '/plan-room', icon: Layers, moduleKey: 'plan_room' },
      { labelKey: 'nav.drawing_compare', defaultLabel: 'Revision Compare', to: '/drawing-compare', icon: GitCompare, moduleKey: 'drawing_compare' },
      { labelKey: 'rfi.title', defaultLabel: 'RFIs', to: '/rfi', icon: HelpCircle, moduleKey: 'rfi' },
      { labelKey: 'submittals.title', defaultLabel: 'Submittals', to: '/submittals', icon: FileCheck, moduleKey: 'submittals' },
      { labelKey: 'transmittals.title', defaultLabel: 'Transmittals', to: '/transmittals', icon: Send, moduleKey: 'transmittals' },
      { labelKey: 'nav.bim_viewer', defaultLabel: 'BIM Viewer', to: '/bim', icon: Box, moduleKey: 'bim_hub' },
      { labelKey: 'nav.dwg_takeoff', defaultLabel: 'DWG Viewer', to: '/dwg-takeoff', icon: PencilRuler, moduleKey: 'dwg_takeoff' },
    ],
  },

  // 7. BOQ & Estimation
  {
    id: 'grp_boq',
    labelKey: 'sidebar.group.boq',
    defaultLabel: 'BOQ & Estimation',
    defaultOpen: false,
    items: [
      { labelKey: 'boq.title', defaultLabel: 'Bill of Quantities', to: '/boq', icon: Table2 },
      { labelKey: 'nav.boq_templates', defaultLabel: 'BOQ Templates', to: '/templates', icon: FileText },
      { labelKey: 'catalog.title', defaultLabel: 'Element & BOM Library', to: '/catalog', icon: Boxes },
      { labelKey: 'nav.assemblies', defaultLabel: 'Material Assemblies', to: '/assemblies', icon: Layers },
      { labelKey: 'costs.title', defaultLabel: 'Cost & Rate Master', to: '/costs', icon: Database },
      { labelKey: 'nav.change_orders', defaultLabel: 'Change Orders', to: '/changeorders', icon: FileEdit, moduleKey: 'changeorders' },
      { labelKey: 'nav.variations', defaultLabel: 'Variations', to: '/variations', icon: GitBranch, moduleKey: 'variations' },
    ],
  },

  // 8. Procurement
  {
    id: 'grp_procurement',
    labelKey: 'sidebar.group.procurement',
    defaultLabel: 'Procurement',
    defaultOpen: false,
    items: [
      { labelKey: 'procurement.title', defaultLabel: 'PRs, POs & Rate Contracts', to: '/procurement', icon: Package, moduleKey: 'procurement' },
      { labelKey: 'tenders.title', defaultLabel: 'RFQs & Tendering', to: '/tenders', icon: Scale, moduleKey: 'tenders' },
    ],
  },

  // 9. Materials
  {
    id: 'grp_materials',
    labelKey: 'sidebar.group.materials',
    defaultLabel: 'Materials',
    defaultOpen: false,
    items: [
      { labelKey: 'site_inventory.title', defaultLabel: 'Site Stores, GRN & Issue', to: '/site-inventory', icon: Warehouse, moduleKey: 'site_inventory' },
      { labelKey: 'nav.reconciliation', defaultLabel: 'BOQ vs Consumption', to: '/reconciliation', icon: Link2, moduleKey: 'reconciliation' },
    ],
  },

  // 10. Vendors
  {
    id: 'grp_vendors',
    labelKey: 'sidebar.group.vendors',
    defaultLabel: 'Vendors',
    defaultOpen: false,
    items: [
      { labelKey: 'nav.subcontractors', defaultLabel: 'Vendors & Subcontractors', to: '/subcontractors', icon: HardHat, moduleKey: 'subcontractors' },
      { labelKey: 'nav.portal', defaultLabel: 'Client & Vendor Portal', to: '/portal', icon: Globe, moduleKey: 'portal' },
    ],
  },

  // 11. Finance
  {
    id: 'grp_finance',
    labelKey: 'sidebar.group.finance',
    defaultLabel: 'Finance',
    defaultOpen: false,
    items: [
      { labelKey: 'finance.title', defaultLabel: 'Project Finance & Bills', to: '/finance', icon: Wallet, moduleKey: 'finance' },
      { labelKey: 'nav.cost_control', defaultLabel: 'Budget vs Actual', to: '/cost-control', icon: Scale, moduleKey: 'cost_control' },
      { labelKey: 'nav.cvr', defaultLabel: 'Cost Value Reconciliation', to: '/cvr', icon: Scale, moduleKey: 'cvr' },
      { labelKey: 'wip_report.title', defaultLabel: 'WIP & Installed Value', to: '/portfolio/wip', icon: FileBarChart, moduleKey: 'wip_report' },
      { labelKey: 'nav.payment_clock', defaultLabel: 'Payment Tracking', to: '/payment-clock', icon: Scale, moduleKey: 'payment_clock' },
      { labelKey: 'nav.tax_rates', defaultLabel: 'GST & Tax Config', to: '/tax-rates', icon: Landmark },
    ],
  },

  // 12. Tasks & Approvals
  {
    id: 'grp_tasks_approvals',
    labelKey: 'sidebar.group.tasks_approvals',
    defaultLabel: 'Tasks & Approvals',
    defaultOpen: false,
    items: [
      { labelKey: 'tasks.title', defaultLabel: 'Tasks', to: '/tasks', icon: ClipboardList, moduleKey: 'tasks' },
      { labelKey: 'nav.approval_routes', defaultLabel: 'Approval Rules & Queue', to: '/approval-routes', icon: ShieldCheck },
      { labelKey: 'nav.inbox', defaultLabel: 'Inbox & Escalations', to: '/inbox', icon: Inbox },
    ],
  },

  // 13. Reports & Analytics
  {
    id: 'grp_reports',
    labelKey: 'sidebar.group.reports',
    defaultLabel: 'Reports & Analytics',
    defaultOpen: false,
    items: [
      { labelKey: 'nav.reports', defaultLabel: 'MIS & Financial Reports', to: '/reports', icon: FileBarChart },
      { labelKey: 'nav.bi_dashboards', defaultLabel: 'Analytics Dashboards', to: '/bi-dashboards', icon: BarChart3, moduleKey: 'bi_dashboards' },
      { labelKey: 'nav.snapshots', defaultLabel: 'Executive Snapshots', to: '/dashboards', icon: TrendingUp, moduleKey: 'dashboards' },
    ],
  },

  // 14. AI Copilot
  {
    id: 'grp_automation_ai',
    labelKey: 'sidebar.group.ai_copilot',
    defaultLabel: 'AI Copilot',
    defaultOpen: false,
    items: [
      { labelKey: 'nav.erp_chat', defaultLabel: 'Project AI Copilot', to: '/chat', icon: MessageSquare },
      { labelKey: 'nav.ai_advisor', defaultLabel: 'Variance & Risk Insights', to: '/advisor', icon: Bot },
      { labelKey: 'nav.doc_assistant', defaultLabel: 'Document Assistant', to: '/document-assistant', icon: MessageSquare, moduleKey: 'doc_assistant' },
    ],
  },

  // 15. Settings
  {
    id: 'grp_settings',
    labelKey: 'sidebar.group.settings',
    defaultLabel: 'Settings',
    defaultOpen: false,
    separator: true,
    items: [
      { labelKey: 'nav.settings', defaultLabel: 'Organization & Branding', to: '/settings', icon: SlidersHorizontal },
      { labelKey: 'nav.users', defaultLabel: 'Users & Permissions', to: '/users', icon: Users, roleGate: ['admin', 'manager'] },
      { labelKey: 'nav.integrations', defaultLabel: 'Integrations', to: '/integrations', icon: Link2, roleGate: ['admin', 'manager'] },
      { labelKey: 'nav.notifications', defaultLabel: 'Notifications', to: '/notifications', icon: Bell },
      { labelKey: 'nav.audit_log', defaultLabel: 'Audit Log', to: '/admin/audit-log', icon: ShieldCheck, roleGate: ['admin', 'manager'] },
      { labelKey: 'nav.legal_entities', defaultLabel: 'Companies & Tax Entities', to: '/admin/legal-entities', icon: Building2, moduleKey: 'legal_entities', adminOnly: true },
    ],
  },
];

export const NAV_GROUP_ALIASES: Readonly<Record<string, string>> = {
  grp_assistant: 'grp_automation_ai',
  grp_overview: 'grp_dashboard',
  grp_estimating: 'grp_boq',
  grp_cost_data: 'grp_boq',
  grp_drawings: 'grp_designs',
  grp_scheduling: 'grp_planning',
  grp_cost_control: 'grp_finance',
  grp_commercial: 'grp_crm',
  grp_quality: 'grp_site',
  grp_safety: 'grp_site',
  grp_handover: 'grp_site',
  grp_field: 'grp_site',
  grp_documents: 'grp_designs',
  grp_controls_bi: 'grp_reports',
};

export function canonicalGroupId(id: string): string {
  return NAV_GROUP_ALIASES[id] ?? id;
}
