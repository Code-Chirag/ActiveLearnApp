import { motion } from "framer-motion";
import { Flame, Zap, User, LogOut, School } from "lucide-react";
import { useAuth } from "@/context/AuthContext";
import { classLevels } from "@/data/seed";
import { fetchAvailableClasses, type ClassOption } from "@/services/supabaseUserProgress";
import { Button } from "@/components/ui/button";
import { DropdownMenu, DropdownMenuContent, DropdownMenuItem, DropdownMenuTrigger } from "@/components/ui/dropdown-menu";
import { useState, useEffect } from "react";
import { useNavigate } from "react-router-dom";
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
  const { user, logout, setSelectedClass } = useAuth();
  const [open, setOpen] = useState(false);
  const [classModalOpen, setClassModalOpen] = useState(false);
  const [classOptions, setClassOptions] = useState<ClassOption[]>([]);

  useEffect(() => {
    void (async () => {
      const availableClasses = await fetchAvailableClasses();
      if (availableClasses.length > 0) {
        setClassOptions(availableClasses);
        return;
      }

      setClassOptions(
        classLevels.map((classLevel, index) => ({
          id: classLevel.id,
          name: classLevel.name,
          slug: classLevel.id,
          grade_number: 9 + index,
        }))
      );
    })();
  }, []);

  const handleLogout = async () => {
    console.log('Starting logout...');
    // Force close dropdown immediately
    setOpen(false);
    
    try {
      await logout();
      console.log('Logout successful');
      console.log('Navigating to login...');
      
      // Small delay to ensure state updates complete
      setTimeout(() => {
        navigate('/login', { replace: true });
      }, 100);
    } catch (error) {
      console.error('Logout error:', error);
    }
  };

  const handleClassSwitch = async (classId: string) => {
    const updated = await setSelectedClass(classId);
    if (updated) {
      setOpen(false);
      navigate("/", { replace: true });
    }
  };

  const firstName = user?.name?.trim().split(" ")[0] || "Learner";
  const greeting = `${getTimeGreeting()}, ${firstName}`;
  const momentumText =
    streak > 0
      ? `${streak}-day streak alive`
      : xp > 0
      ? `${xp} XP earned so far`
      : "Start your streak today";

  return (
    <div className="fixed inset-x-0 top-0 z-50 flex items-center justify-between px-3 py-3 sm:px-4 bg-white/75 backdrop-blur-2xl border-b border-slate-200/70 w-full shadow-[0_18px_40px_rgba(148,163,184,0.16)] dark:bg-slate-950/55 dark:border-white/10 dark:shadow-[0_18px_40px_rgba(2,6,23,0.32)]">
      <div className="flex items-center gap-2 sm:gap-3 min-w-0">
        <h1 className="text-lg sm:text-xl md:text-2xl font-display font-bold bg-gradient-to-r from-indigo-600 via-purple-600 to-pink-600 bg-clip-text text-transparent whitespace-nowrap">
          ActiveLearn
        </h1>

        {/* Personalized greeting */}
        <div className="hidden md:flex items-center gap-2 rounded-2xl border border-indigo-100 bg-white/85 px-3.5 py-1.5 dark:border-white/10 dark:bg-white/6">
          <div className="h-7 w-7 rounded-full bg-gradient-to-br from-indigo-500 to-violet-500 text-white text-xs font-bold flex items-center justify-center">
            {firstName[0]?.toUpperCase() || "L"}
          </div>
          <div className="leading-tight">
            <p className="text-sm font-semibold text-indigo-900 dark:text-indigo-200 max-w-[190px] truncate">
              {greeting}
            </p>
            <p className="text-[11px] font-medium text-indigo-500 dark:text-indigo-300">
              {momentumText}
            </p>
          </div>
        </div>

      </div>
      <div className="flex items-center gap-3">
        <motion.div
          className="flex items-center gap-1.5 rounded-full border border-orange-200 bg-orange-50/90 px-2 py-1 sm:px-3"
          key={`streak-${streak}`}
          animate={{ scale: [1, 1.05, 1] }}
          transition={{ duration: 0.28 }}
        >
          <Flame className="w-3.5 sm:w-4 h-3.5 sm:h-4 text-orange-500" />
          <span className="text-xs sm:text-sm font-display font-bold text-orange-700">{streak}</span>
          <span className="hidden sm:inline text-xs font-medium text-orange-500">streak</span>
        </motion.div>

        <motion.div
          className="flex items-center gap-1.5 rounded-full border border-indigo-200 bg-indigo-50/90 px-2 py-1 sm:px-3 dark:border-white/10 dark:bg-white/8"
          key={`xp-${xp}`}
          animate={{ scale: [1, 1.06, 1] }}
          transition={{ duration: 0.28 }}
        >
          <Zap className="w-3.5 sm:w-4 h-3.5 sm:h-4 text-indigo-500" />
          <span className="text-xs sm:text-sm font-display font-bold xp-counter text-indigo-700">{xp}</span>
          <span className="hidden sm:inline text-xs font-medium text-indigo-500">XP</span>
        </motion.div>
        <ThemeToggle />
        <div className="flex items-center gap-2">
          <DropdownMenu open={open} onOpenChange={setOpen}>
            <DropdownMenuTrigger asChild>
              <Button variant="ghost" size="icon" className="h-9 sm:h-10 w-9 sm:w-10 rounded-full border border-slate-200/80 bg-white/85 text-slate-700 hover:bg-white dark:border-white/10 dark:bg-white/5 dark:text-slate-100 dark:hover:bg-white/10">
                <User className="h-4 sm:h-5 w-4 sm:w-5" />
              </Button>
            </DropdownMenuTrigger>
            <DropdownMenuContent className="w-56" align="end">
              <div className="flex items-center gap-2 p-2">
                <div className="w-8 h-8 bg-gradient-to-br from-indigo-400 to-purple-400 rounded-full flex items-center justify-center shadow-md">
                  <span className="text-white font-bold text-xs">{user?.name?.[0] || 'G'}</span>
                </div>
                <div className="text-sm leading-none">
                  <p className="font-semibold text-foreground">{user?.name || 'Guest'}</p>
                  <p className="mt-1 text-xs text-muted-foreground">{user?.selectedClassName || "Class 11"}</p>
                </div>
              </div>
              <DropdownMenuItem className="cursor-pointer focus:bg-transparent">
                Profile
              </DropdownMenuItem>
              <DropdownMenuItem 
                onSelect={() => {
                  setClassModalOpen(true);
                  setOpen(false);
                }}
                className="cursor-pointer focus:bg-transparent flex items-center gap-2"
              >
                <School className="h-4 w-4" />
                <span>Switch Class</span>
              </DropdownMenuItem>
              <DropdownMenuItem 
                onSelect={handleLogout}
                className="cursor-pointer focus:bg-transparent text-destructive flex items-center gap-2 w-full"
              >
                <LogOut className="h-4 w-4 pointer-events-none" />
                <span>Log out</span>
              </DropdownMenuItem>
            </DropdownMenuContent>
          </DropdownMenu>
        </div>
      </div>
      
      <ClassSelectorModal
        open={classModalOpen}
        onOpenChange={setClassModalOpen}
        classOptions={classOptions}
        onSelectClass={handleClassSwitch}
      />
    </div>
  );
}
