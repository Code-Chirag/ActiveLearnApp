import { motion } from "framer-motion";
import { Flame, Sparkles, Zap, User, LogOut, School, ArrowLeft } from "lucide-react";
import { useAuth } from "@/context/AuthContext";
import { classLevels } from "@/data/seed";
import { fetchAvailableClasses, type ClassOption } from "@/services/supabaseUserProgress";
import { Button } from "@/components/ui/button";
import { DropdownMenu, DropdownMenuContent, DropdownMenuItem, DropdownMenuTrigger } from "@/components/ui/dropdown-menu";
import { useState, useEffect, useMemo } from "react";
import { useNavigate, useLocation } from "react-router-dom";
import ThemeToggle from "./ThemeToggle";
import ClassSelectorModal from "./ClassSelectorModal";

interface TopBarProps {
  xp: number;
  streak: number;
}

function getTimeGreeting(): string {
  const hour = new Date().getHours();
  if (hour < 12) return "Good morning";
  if (hour < 18) return "Good afternoon";
  return "Good evening";
}

export default function TopBar({ xp, streak }: TopBarProps) {
  const navigate = useNavigate();
  const location = useLocation();
  const { user, logout, setSelectedClass } = useAuth();
  const [classModalOpen, setClassModalOpen] = useState(false);
  const [classOptions, setClassOptions] = useState<ClassOption[]>([]);

  const handleTitleClick = () => {
    navigate("/");
  };
  
  useEffect(() => {
    void (async () => {
      try {
        const availableClasses = await fetchAvailableClasses();
        if (availableClasses && availableClasses.length > 0) {
          setClassOptions(availableClasses);
          return;
        }
        
        // Fallback to static seed data if DB is empty
        const staticOptions: ClassOption[] = classLevels.map(cl => ({
          id: cl.id,
          name: cl.name,
          slug: cl.id,
          grade_number: parseInt(cl.id.replace(/\D/g, '')) || 11
        }));
        setClassOptions(staticOptions);
      } catch (error) {
        console.error("Error initializing classes:", error);
      }
    })();
  }, []);

  const displayClassName = useMemo(() => {
    if (user?.selectedClassName) return user.selectedClassName;
    if (user?.selectedClassId) {
      const matched = classLevels.find(cl => cl.id === user.selectedClassId);
      return matched?.name || "Select Class";
    }
    return "Select Class";
  }, [user?.selectedClassName, user?.selectedClassId]);

  const isDashboard = location.pathname === "/" || location.pathname === "/dashboard";

  return (
    <header className="fixed top-0 left-0 right-0 h-[72px] z-[60] bg-white/70 dark:bg-slate-900/70 backdrop-blur-lg border-b border-slate-200/50 dark:border-white/10 px-4 md:px-8 flex items-center justify-between">
      <div className="flex items-center gap-4">
        {!isDashboard && (
          <Button 
            variant="ghost" 
            size="icon" 
            onClick={() => navigate(-1)}
            className="md:hidden"
          >
            <ArrowLeft className="w-5 h-5 text-slate-600 dark:text-slate-400" />
          </Button>
        )}
        
        <div className="flex items-center gap-4">
          <div 
            onClick={handleTitleClick}
            className="flex items-center gap-3 cursor-pointer group"
          >
            <div className="flex h-10 w-10 items-center justify-center rounded-xl bg-gradient-to-br from-fuchsia-400 via-violet-400 to-indigo-500 shadow-lg group-hover:scale-110 transition-transform duration-200">
              <Sparkles className="h-6 w-6 text-white fill-white" />
            </div>
            <span className="hidden sm:block lg:block bg-gradient-to-r from-[#4c5be7] to-[#b936e8] bg-clip-text text-[22px] font-black tracking-tight text-transparent">
              ActiveLearn
            </span>
          </div>

          {isDashboard && (
            <div className="hidden md:flex flex-col ml-1 border-l border-slate-200 dark:border-white/10 pl-4">
              <span className="text-[10px] font-black uppercase tracking-widest text-slate-400 dark:text-slate-500 leading-none mb-1">
                {getTimeGreeting()}
              </span>
              <span className="text-sm font-bold text-slate-900 dark:text-white leading-none">
                {user?.name || "Learner"}
              </span>
            </div>
          )}
        </div>
      </div>

      <div className="flex items-center gap-2 md:gap-4">
        {/* Streak Box */}
        <div className="flex items-center gap-1.5 bg-white/50 dark:bg-white/5 px-2.5 md:px-3.5 py-1.5 rounded-2xl border border-slate-200 dark:border-white/10 shadow-sm transition-all hover:bg-white/80 dark:hover:bg-white/10">
          <div className="w-7 h-7 rounded-full bg-orange-100 dark:bg-orange-500/20 flex items-center justify-center">
            <Flame className="w-4 h-4 text-orange-500 fill-orange-500" />
          </div>
          <span className="text-sm font-bold text-slate-700 dark:text-slate-200">{streak}</span>
        </div>

        {/* XP Box */}
        <div className="flex items-center gap-1.5 bg-white/50 dark:bg-white/5 px-2.5 md:px-3.5 py-1.5 rounded-2xl border border-slate-200 dark:border-white/10 shadow-sm transition-all hover:bg-white/80 dark:hover:bg-white/10">
          <div className="w-7 h-7 rounded-full bg-indigo-100 dark:bg-indigo-500/20 flex items-center justify-center">
            <Zap className="w-4 h-4 text-indigo-500 fill-indigo-500" />
          </div>
          <span className="text-sm font-bold text-slate-700 dark:text-slate-200">{xp} XP</span>
        </div>

        <div className="flex items-center gap-3 ml-1 md:ml-2">
          <div className="hidden sm:block">
            <button
              onClick={() => setClassModalOpen(true)}
              className="flex items-center gap-2 bg-white/50 dark:bg-white/5 px-3 py-2 rounded-2xl border border-slate-200 dark:border-white/10 shadow-sm transition-all hover:bg-white/80 dark:hover:bg-white/10 text-sm font-bold text-slate-700 dark:text-slate-200"
            >
              <School className="w-4 h-4 text-indigo-500" />
              <span className="max-w-[100px] truncate">
                {displayClassName}
              </span>
            </button>
          </div>

          <ThemeToggle />

          <DropdownMenu>
            <DropdownMenuTrigger asChild>
              <Button variant="ghost" size="icon" className="rounded-full w-10 h-10 border border-slate-200 dark:border-white/10 p-0 overflow-hidden">
                <div className="w-full h-full bg-gradient-to-br from-indigo-100 to-purple-100 dark:from-indigo-900/40 dark:to-purple-900/40 flex items-center justify-center">
                  <User className="w-5 h-5 text-indigo-600 dark:text-indigo-400" />
                </div>
              </Button>
            </DropdownMenuTrigger>
            <DropdownMenuContent align="end" className="w-56 rounded-2xl p-2 mt-2 shadow-2xl border-slate-200 dark:border-white/10">
              <div className="px-3 py-3 border-b border-slate-100 dark:border-white/5 mb-2">
                <p className="text-sm font-bold text-slate-900 dark:text-white truncate">{user?.name || "Learner"}</p>
                <p className="text-xs text-slate-500 dark:text-slate-400 truncate">{user?.email}</p>
              </div>
              <DropdownMenuItem 
                onClick={() => navigate("/profile")}
                className="rounded-xl gap-2 py-2.5 cursor-pointer"
              >
                <User className="w-4 h-4 text-slate-500" />
                <span>View Profile</span>
              </DropdownMenuItem>
              <DropdownMenuItem 
                onClick={() => setClassModalOpen(true)}
                className="rounded-xl gap-2 py-2.5 cursor-pointer"
              >
                <School className="w-4 h-4 text-slate-500" />
                <span>Switch Class</span>
              </DropdownMenuItem>
              <DropdownMenuItem 
                onClick={() => logout()}
                className="rounded-xl gap-2 py-2.5 text-destructive focus:text-destructive cursor-pointer"
              >
                <LogOut className="w-4 h-4" />
                <span>Log Out</span>
              </DropdownMenuItem>
            </DropdownMenuContent>
          </DropdownMenu>
        </div>
      </div>

      <ClassSelectorModal
        open={classModalOpen}
        onOpenChange={setClassModalOpen}
        classOptions={classOptions}
        onSelectClass={async (id) => {
          await setSelectedClass(id);
          setClassModalOpen(false);
        }}
      />
    </header>
  );
}
