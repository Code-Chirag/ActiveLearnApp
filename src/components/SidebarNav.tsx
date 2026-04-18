import { motion } from "framer-motion";
import { Home, Play, BarChart3 } from "lucide-react";
import { useNavigate, useLocation } from "react-router-dom";

const navItems = [
  { icon: Home, path: "/", label: "Home" },
  { icon: Play, path: "/learn", label: "Learn" },
  { icon: BarChart3, path: "/progress", label: "Progress" },
];

export default function SidebarNav() {
  const navigate = useNavigate();
  const location = useLocation();
  
  const handleNav = (path: string) => {
    navigate(path);
  };

  return (
    <div className="hidden md:block fixed left-0 top-0 h-screen w-20 bg-white/65 backdrop-blur-2xl border-r border-slate-200/70 shadow-[16px_0_40px_rgba(148,163,184,0.14)] z-50 dark:bg-slate-950/45 dark:border-white/10 dark:shadow-[16px_0_40px_rgba(2,6,23,0.24)]">
      <motion.div
        className="h-full pt-24 pb-12 flex flex-col gap-6 px-3 justify-center"
        initial={{ x: -100 }}
        animate={{ x: 0 }}
      >
        {navItems.map(({ icon: Icon, path, label }, index) => {
          const isActive = location.pathname === path;
          return (
            <motion.button
              key={path}
              onClick={() => handleNav(path)}
              whileTap={{ scale: 0.95 }}
              whileHover={{ scale: 1.05 }}
              className={`p-3 rounded-xl transition-all duration-200 flex flex-col items-center gap-1 w-full ${
                isActive
                  ? "bg-gradient-to-br from-indigo-500 to-purple-500 text-white shadow-[0_14px_28px_rgba(99,102,241,0.28)] dark:bg-white dark:bg-none dark:text-slate-900 dark:shadow-[0_12px_30px_rgba(255,255,255,0.24)]"
                  : "text-slate-500 hover:text-slate-900 hover:bg-white/70 dark:text-slate-300 dark:hover:text-white dark:hover:bg-white/8"
              }`}
            >
              <Icon className="w-6 h-6" />
              <span className={`text-xs font-medium whitespace-nowrap ${isActive ? "text-white dark:text-slate-900" : "text-inherit"}`}>
                {label}
              </span>
            </motion.button>
          );
        })}
      </motion.div>
    </div>
  );
}

