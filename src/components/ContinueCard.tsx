import { motion } from "framer-motion";
import { Play, ChevronRight } from "lucide-react";
import { useNavigate } from "react-router-dom";

interface ContinueCardProps {
  topicId: string;
  conceptName: string;
  subjectPath: string;
  progress: number;
  onContinue: () => void;
}

export default function ContinueCard({ topicId, conceptName, subjectPath, progress, onContinue }: ContinueCardProps) {
  const navigate = useNavigate();

  const handleClick = () => {
    navigate(`/learn/chemistry/${topicId}`);
    onContinue();
  };

  return (
    <motion.button
      onClick={handleClick}
      className="group relative w-full overflow-hidden rounded-[32px] border border-border bg-card p-6 sm:p-8 text-left shadow-md transition-all duration-500 hover:shadow-lg"
      whileHover={{ scale: 1.01, y: -4 }}
    >
      <div className="absolute inset-0 bg-primary/5" />
      <div className="relative z-10 flex flex-col gap-6 lg:flex-row lg:items-center lg:justify-between">
        <div className="flex max-w-2xl flex-col gap-3">
          <div className="flex items-center gap-3">
            <div className="w-12 h-12 bg-primary rounded-2xl flex items-center justify-center shadow-lg group-hover:shadow-xl transition-shadow">
              <Play className="w-6 h-6 text-primary-foreground" fill="currentColor" />
            </div>
            <p className="text-sm font-display font-bold text-muted-foreground uppercase tracking-[0.28em]">
              Continue Learning
            </p>
          </div>
          <p className="text-2xl font-display font-bold text-foreground sm:text-3xl">
            {conceptName}
          </p>
          <p className="text-sm text-muted-foreground font-semibold tracking-[0.18em] uppercase">
            {subjectPath}
          </p>
        </div>
        <div className="grid gap-4 sm:grid-cols-[minmax(0,180px)_auto] sm:items-center lg:min-w-[320px]">
          <div className="rounded-[26px] border border-border bg-background p-4">
            <p className="text-xs font-semibold uppercase tracking-[0.22em] text-muted-foreground">Progress</p>
            <div className="mt-3 h-3 overflow-hidden rounded-full border border-border bg-muted">
              <motion.div
                className="h-full bg-primary rounded-full"
                initial={{ width: 0 }}
                animate={{ width: `${progress}%` }}
                transition={{ duration: 1.2 }}
              />
            </div>
            <p className="mt-3 text-2xl font-display font-black text-foreground">{progress}%</p>
          </div>
          <div className="flex items-center justify-between rounded-[26px] border border-border bg-background px-5 py-4 text-foreground">
            <span className="text-sm font-semibold uppercase tracking-[0.22em] text-muted-foreground">Resume</span>
            <ChevronRight className="w-6 h-6 text-muted-foreground group-hover:translate-x-2 transition-all" />
          </div>
        </div>
      </div>
    </motion.button>
  );
}

