import { motion } from "framer-motion";
import { ChevronRight, Target } from "lucide-react";

interface SubjectCardProps {
  name: string;
  icon: string;
  className?: string;
  onClick: () => void;
  index: number;
  completedChapters?: number;
  totalChapters?: number;
}

const subjectStyles: Record<
  string,
  {
    bg: string;
    text: string;
  }
> = {
  Chemistry: { bg: "bg-[#dff1e6] dark:bg-emerald-950", text: "text-[#4f725d] dark:text-emerald-300" },
  Physics: { bg: "bg-[#f7e6d3] dark:bg-amber-950", text: "text-[#8c673f] dark:text-amber-300" },
  Biology: { bg: "bg-[#e2f3dc] dark:bg-green-950", text: "text-[#4f7448] dark:text-green-300" },
  Mathematics: { bg: "bg-[#e6def7] dark:bg-indigo-950", text: "text-[#5d4a95] dark:text-indigo-300" },
  English: { bg: "bg-[#deebf9] dark:bg-sky-950", text: "text-[#4d739c] dark:text-sky-300" },
  "Physical Education": { bg: "bg-[#e4f3ee] dark:bg-teal-950", text: "text-[#3f6f61] dark:text-teal-300" },
  "Computer Programming": { bg: "bg-[#e8ebf8] dark:bg-blue-950", text: "text-[#4b5c95] dark:text-blue-300" },
};

export default function SubjectCard({
  name,
  icon,
  className = "",
  onClick,
  index,
  completedChapters = 0,
  totalChapters = 0,
}: SubjectCardProps) {
  const style = subjectStyles[name] || subjectStyles.English;

  return (
    <motion.button
      initial={{ opacity: 0, scale: 0.95 }}
      animate={{ opacity: 1, scale: 1 }}
      transition={{ delay: index * 0.1, duration: 0.4 }}
      onClick={onClick}
      className={`group relative flex h-[180px] w-full min-w-0 flex-col justify-between overflow-hidden rounded-[24px] border border-border shadow-sm transition-all duration-300 sm:p-5 p-4 ${style.bg} ${className}`}
      whileHover={{ scale: 1.025, y: -4 }}
    >
      <div className="relative z-10 flex h-full flex-col justify-between items-start w-full">
        <div className="flex w-full items-start justify-between">
          <div className="flex h-11 w-11 items-center justify-center rounded-2xl bg-background/80 text-2xl shadow-sm border border-border">
            {icon}
          </div>
          {totalChapters > 0 && (
            <div className={`flex items-center gap-1.5 rounded-full bg-background/50 px-2.5 py-1 border border-border/40 backdrop-blur-sm ${style.text}`}>
              <Target className="h-3.5 w-3.5" />
              <span className="text-[10px] font-bold uppercase tracking-tight">
                {completedChapters}/{totalChapters} Chapters
              </span>
            </div>
          )}
        </div>
        
        <div className="w-full text-left">
          <h3 className="text-xl sm:text-2xl leading-tight font-display font-black tracking-tight text-foreground">
            {name}
          </h3>

          {totalChapters > 0 && (
            <div className="mt-2 w-full space-y-1.5">
              <div className="flex justify-between items-center text-[9px] font-bold uppercase tracking-wider text-muted-foreground">
                <span>Progress</span>
                <span>{Math.round((completedChapters / totalChapters) * 100)}%</span>
              </div>
              <div className="h-1.5 w-full rounded-full bg-border overflow-hidden">
                <motion.div
                  initial={{ width: 0 }}
                  animate={{ width: `${(completedChapters / totalChapters) * 100}%` }}
                  transition={{ duration: 0.8, delay: index * 0.1 + 0.5 }}
                  className="h-full rounded-full bg-primary"
                />
              </div>
            </div>
          )}

          <div className="mt-3 flex items-center justify-between w-full rounded-xl bg-background/50 px-3 py-2 border border-border group-hover:bg-background/80 transition-colors">
            <span className="text-[11px] font-bold uppercase tracking-wider text-muted-foreground">
              Start Learning
            </span>
            <ChevronRight className="h-4 w-4 text-muted-foreground" />
          </div>
        </div>
      </div>
    </motion.button>
  );
}

