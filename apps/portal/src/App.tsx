import { ArrowRight, CalendarDays, Compass, GraduationCap, ShieldCheck, Sparkles } from "lucide-react";

export default function App() {
  return <main className="portal-page">
    <header className="portal-nav"><a className="portal-brand" href="#"><span>Y</span> Youthinity</a><div className="invite-pill"><ShieldCheck size={14}/> INVITE-ONLY COMMUNITY</div></header>
    <section className="portal-hero"><div className="portal-kicker"><Sparkles size={14}/> YOUR NEXT CHAPTER STARTS HERE</div><h1>Find your people.<br/><em>Make your impact.</em></h1><p>A space for young people to connect, discover opportunities and turn ideas into action.</p><button className="portal-cta" disabled>Invitation access opens soon <ArrowRight size={17}/></button><small className="portal-note">Access is available to invited Youthinity members.</small></section>
    <section className="portal-cards"><article><span><Compass size={18}/></span><h2>Discover</h2><p>Explore events, initiatives and opportunities built around young people.</p></article><article><span><CalendarDays size={18}/></span><h2>Take part</h2><p>Keep track of your applications, registrations and upcoming experiences.</p></article><article><span><GraduationCap size={18}/></span><h2>Grow together</h2><p>Stay connected with your community and access your achievements.</p></article></section>
    <footer className="portal-footer">YOUTHINITY <span>·</span> CONNECT. CREATE. CONTRIBUTE.</footer>
  </main>;
}
