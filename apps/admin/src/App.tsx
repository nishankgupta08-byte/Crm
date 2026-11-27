import { Activity, ArrowUpRight, Bell, CalendarDays, ChevronDown, CircleHelp, Command, ContactRound, LayoutDashboard, ListTodo, Search, Settings2, UsersRound } from "lucide-react";

const nav = [
  { label: "Overview", icon: LayoutDashboard, active: true },
  { label: "People & contacts", icon: ContactRound },
  { label: "Leads", icon: Activity },
  { label: "Events & MUN", icon: CalendarDays },
  { label: "Community", icon: UsersRound },
  { label: "Tasks", icon: ListTodo }
];

function App() {
  return (
    <div className="app-shell">
      <aside className="sidebar glass-panel">
        <a className="brand" href="#"><span className="brand-mark">Y</span><span>Youthinity<small>OPERATIONS</small></span></a>
        <div className="workspace-switch"><span className="workspace-dot" /> Youthinity Collective <ChevronDown size={15} /></div>
        <p className="nav-caption">WORKSPACE</p>
        <nav>{nav.map(({ label, icon: Icon, active }) => <a className={active ? "nav-link active" : "nav-link"} href="#" key={label}><Icon size={17} />{label}</a>)}</nav>
        <p className="nav-caption secondary-caption">MANAGE</p>
        <a className="nav-link" href="#"><Settings2 size={17} /> Settings</a>
        <div className="sidebar-bottom"><CircleHelp size={17} /> Help centre <span className="version">v0.1</span></div>
      </aside>
      <main className="main-area">
        <header className="topbar"><div className="crumb">Workspace <span>/</span> Overview</div><div className="top-actions"><button className="icon-button" aria-label="Search"><Search size={18} /></button><button className="icon-button" aria-label="Notifications"><Bell size={18} /></button><div className="avatar">YG</div></div></header>
        <section className="welcome-row"><div><div className="eyebrow">THURSDAY, YOUR WORKSPACE</div><h1>Good to see you.</h1><p className="subheading">Here’s what’s happening across your collective.</p></div><button className="primary-button"><Command size={16} /> Quick actions <span>⌘ K</span></button></section>
        <section className="metric-grid">
          <article className="metric-card"><div className="metric-label">Total contacts <ContactRound size={17} /></div><div className="metric-value">—</div><div className="metric-foot">Connect your CRM data to get started</div></article>
          <article className="metric-card"><div className="metric-label">Active leads <Activity size={17} /></div><div className="metric-value">—</div><div className="metric-foot">Lead pipeline overview</div></article>
          <article className="metric-card"><div className="metric-label">Upcoming events <CalendarDays size={17} /></div><div className="metric-value">—</div><div className="metric-foot">Events and MUN calendar</div></article>
          <article className="metric-card"><div className="metric-label">Open tasks <ListTodo size={17} /></div><div className="metric-value">—</div><div className="metric-foot">Your team's pending work</div></article>
        </section>
        <section className="content-grid">
          <article className="surface activity-card"><div className="section-heading"><div><span className="eyebrow">YOUR ORGANISATION</span><h2>Workspace activity</h2></div><button className="text-button">View all <ArrowUpRight size={15} /></button></div><div className="empty-state"><div className="empty-icon"><Activity size={22} /></div><h3>Your activity will appear here</h3><p>Once your team starts adding contacts, events and tasks, you’ll see the latest updates here.</p></div></article>
          <article className="surface setup-card"><span className="eyebrow">GETTING STARTED</span><h2>Make this space yours.</h2><p>Your independent Youthinity workspace is ready for its next steps.</p><div className="setup-step"><span>01</span><div><strong>Connect your database</strong><small>Configure the dedicated Supabase project</small></div></div><div className="setup-step"><span>02</span><div><strong>Invite your core team</strong><small>Set up roles and permissions</small></div></div><div className="setup-step"><span>03</span><div><strong>Bring in your community</strong><small>Start adding contacts and leads</small></div></div></article>
        </section>
        <footer className="footer-note">Youthinity CRM <span>·</span> A clearer way to move together.</footer>
      </main>
    </div>
  );
}

export default App;
