import { motion } from "framer-motion";
import { Home, Play, BarChart3 } from "lucide-react";
import { useNavigate, useLocation } from "react-router-dom";

const navItems = [
  { icon: Home, path: "/", label: "Home" },
  { icon: Play, path: "/learn", label: "Learn" },
  { icon: BarChart3, path: "/progress", label: "Progress" },
];

export default function SideNav() {
  const navigate = useNavigate();
  const location = useLocation();
  
  const handleNav = (path: string) => {
    navigate(path);
  };

  return (
    <div className="fixed left-0 top-0 h-screen z-[100] shadow-2xl w-16 md:w-20">
      <motion.div
        initial={{ x: -100 }}
        animate={{ x: 0 }}
        className="bg-white/90 backdrop-blur-md border-r border-border/50 shadow-[4px_0_20px_rgba(0,0,0,0.08)] h-full p-6 flex flex-col gap-6 pt-24"
      >
        {navItems.map(({ icon: Icon, path, label }, index) => {
          const isActive = location.pathname === path;
          return (
            <motion.button
              key={path}
              onClick={() => handleNav(path)}
              whileTap={{ scale: 0.95 }}
              whileHover={{ scale: 1.05 }}
              className={`p-3 rounded-2xl transition-all duration-200 flex flex-col items-center gap-1 w-full ${
                isActive
                  ? "bg-gradient-to-r from-primary to-primary-foreground text-background shadow-lg shadow-primary/25"
                  : "text-muted-foreground hover:text-foreground hover:bg-muted"
              }`}
            >
              <Icon className={`w-6 h-6 ${isActive ? "drop-shadow-lg" : ""}`} />
              {label && (
                <span className={`text-xs font-medium tracking-tight whitespace-nowrap ${isActive ? 'text-background' : 'text-muted-foreground'}`}>
                  {label}
                </span>
              )}
            </motion.button>
          );
        })}
      </motion.div>
    </div>
  );
}

