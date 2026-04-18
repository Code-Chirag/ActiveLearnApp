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
      className="group relative w-full overflow-hidden rounded-[32px] border border-indigo-100/80 bg-[linear-gradient(135deg,rgba(244,114,182,0.18),rgba(99,102,241,0.14)_45%,rgba(255,255,255,0.95)_100%)] p-6 sm:p-8 text-left shadow-[0_24px_60px_rgba(165,180,252,0.22)] transition-all duration-500 dark:border-white/12 dark:bg-[linear-gradient(135deg,rgba(99,102,241,0.34),rgba(59,130,246,0.18)_45%,rgba(15,23,42,0.88)_100%)] dark:shadow-[inset_0_1px_0_rgba(255,255,255,0.22),0_30px_60px_rgba(15,23,42,0.28)]"
      whileHover={{ scale: 1.01, y: -4 }}
    >
      <div className="absolute inset-0 bg-[radial-gradient(circle_at_top_right,rgba(255,255,255,0.6),transparent_30%),radial-gradient(circle_at_bottom_left,rgba(129,140,248,0.16),transparent_28%)] dark:bg-[radial-gradient(circle_at_top_right,rgba(255,255,255,0.18),transparent_30%),radial-gradient(circle_at_bottom_left,rgba(56,189,248,0.14),transparent_28%)]" />
      <div className="relative z-10 flex flex-col gap-6 lg:flex-row lg:items-center lg:justify-between">
        <div className="flex max-w-2xl flex-col gap-3">
          <div className="flex items-center gap-3">
            <div className="w-12 h-12 bg-gradient-to-br from-orange-400 to-orange-500 rounded-2xl flex items-center justify-center shadow-lg group-hover:shadow-xl transition-shadow">
              <Play className="w-6 h-6 text-white drop-shadow-md" fill="white" />
            </div>
            <p className="text-sm font-display font-bold text-indigo-500 dark:text-sky-100 uppercase tracking-[0.28em]">
              Continue Learning
            </p>
          </div>
          <p className="text-2xl font-display font-bold text-slate-900 dark:text-white drop-shadow-sm sm:text-3xl">
            {conceptName}
          </p>
          <p className="text-sm text-slate-600 dark:text-slate-200/88 font-semibold tracking-[0.18em] uppercase">
            {subjectPath}
          </p>
        </div>
        <div className="grid gap-4 sm:grid-cols-[minmax(0,180px)_auto] sm:items-center lg:min-w-[320px]">
          <div className="rounded-[26px] border border-white/70 bg-white/75 p-4 shadow-[inset_0_1px_0_rgba(255,255,255,0.6)] dark:border-white/12 dark:bg-slate-950/22 dark:shadow-[inset_0_1px_0_rgba(255,255,255,0.12)]">
            <p className="text-xs font-semibold uppercase tracking-[0.22em] text-slate-500 dark:text-slate-300">Progress</p>
            <div className="mt-3 h-3 overflow-hidden rounded-full border border-slate-200 bg-slate-100 dark:border-white/10 dark:bg-white/10">
              <motion.div
                className="h-full bg-gradient-to-r from-emerald-400 via-cyan-400 to-sky-300 rounded-full shadow-md"
                initial={{ width: 0 }}
                animate={{ width: `${progress}%` }}
                transition={{ duration: 1.2 }}
              />
            </div>
            <p className="mt-3 text-2xl font-display font-black text-slate-900 dark:text-white">{progress}%</p>
          </div>
          <div className="flex items-center justify-between rounded-[26px] border border-indigo-100/80 bg-white/85 px-5 py-4 text-slate-900 shadow-[inset_0_1px_0_rgba(255,255,255,0.6)] dark:border-white/12 dark:bg-white/8 dark:text-white dark:shadow-[inset_0_1px_0_rgba(255,255,255,0.12)]">
            <span className="text-sm font-semibold uppercase tracking-[0.22em] text-indigo-600 dark:text-slate-200">Resume</span>
            <ChevronRight className="w-6 h-6 text-indigo-600 dark:text-white group-hover:translate-x-2 transition-all" />
          </div>
        </div>
      </div>
    </motion.button>
  );
}

