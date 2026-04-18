import { motion } from "framer-motion";
import { Home, Play, BarChart3 } from "lucide-react";
import { useNavigate, useLocation } from "react-router-dom";

const navItems = [
  { icon: Home, path: "/", label: "Home" },
  { icon: Play, path: "/learn", label: "Learn" },
  { icon: BarChart3, path: "/progress", label: "Progress" },
];

export default function BottomNav() {
  const navigate = useNavigate();
  const location = useLocation();
  
  const handleNav = (path: string) => {
    navigate(path);
  };

  return (
    <div className="fixed bottom-0 left-0 right-0 bg-white/82 backdrop-blur-2xl border-t border-slate-200/80 shadow-[0_-14px_40px_rgba(148,163,184,0.18)] z-50 md:hidden dark:bg-slate-950/70 dark:border-white/10 dark:shadow-[0_-14px_40px_rgba(2,6,23,0.35)]">
      <motion.div
        initial={{ y: 100 }}
        animate={{ y: 0 }}
        className="px-6 py-3 flex gap-4"
      >
        {navItems.map(({ icon: Icon, path, label }, index) => {
          const isActive = location.pathname === path;
          return (
            <motion.button
              key={path}
              onClick={() => handleNav(path)}
              whileTap={{ scale: 0.95 }}
              whileHover={{ scale: 1.05 }}
              className={`flex-1 p-3 rounded-xl transition-all duration-200 flex flex-col items-center gap-1 ${
                isActive
                  ? "bg-gradient-to-br from-indigo-500 to-purple-500 text-white shadow-[0_14px_28px_rgba(99,102,241,0.25)] dark:bg-white dark:bg-none dark:text-slate-900 dark:shadow-[0_12px_28px_rgba(255,255,255,0.22)]"
                  : "text-slate-500 hover:text-slate-900 hover:bg-white dark:text-slate-300 dark:hover:text-white dark:hover:bg-white/8"
              }`}
            >
              <Icon className={`w-6 h-6 ${isActive ? "" : ""}`} />
              <span className="text-xs font-medium">{label}</span>
            </motion.button>
          );
        })}
      </motion.div>
    </div>
  );
}

