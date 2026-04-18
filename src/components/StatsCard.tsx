import { motion } from "framer-motion";
import { Flame, Zap, Target } from "lucide-react";

interface StatsCardProps {
  icon: "streak" | "xp" | "mastery";
  value: number | string;
  label: string;
}

const iconStyles = {
  streak: {
    bgColor: "from-orange-400/30 to-amber-300/10",
    icon: <Flame className="w-6 h-6 text-orange-200" />,
  },
  xp: {
    bgColor: "from-sky-400/30 to-cyan-300/10",
    icon: <Zap className="w-6 h-6 text-sky-200" />,
  },
  mastery: {
    bgColor: "from-emerald-400/30 to-teal-300/10",
    icon: <Target className="w-6 h-6 text-emerald-200" />,
  },
};

export default function StatsCard({ icon, value, label }: StatsCardProps) {
  const style = iconStyles[icon];

  return (
    <motion.div
      initial={{ opacity: 0, scale: 0.95 }}
      animate={{ opacity: 1, scale: 1 }}
      className="group relative h-24 sm:h-[104px] rounded-[20px] border border-slate-100/90 bg-white shadow-[0_16px_32px_rgba(148,163,184,0.16)] transition-all duration-300 overflow-hidden flex flex-col justify-between p-3 sm:p-3.5 backdrop-blur-xl dark:border-white/10 dark:bg-[linear-gradient(145deg,rgba(99,102,241,0.3)_0%,rgba(30,41,59,0.85)_72%,rgba(15,23,42,0.98)_100%)] dark:shadow-[inset_0_1px_0_rgba(255,255,255,0.12),0_20px_36px_rgba(2,6,23,0.18)]"
      whileHover={{ y: -4 }}
    >
      <div className="absolute inset-x-3 top-0 h-px bg-slate-100 dark:bg-sky-100/18" />
      <div className="relative z-10 flex flex-col h-full justify-between">
        <div className={`w-8 h-8 sm:w-9 sm:h-9 rounded-[16px] bg-gradient-to-br ${style.bgColor} flex items-center justify-center border border-slate-100 shadow-[inset_0_1px_0_rgba(255,255,255,0.4)] dark:border-white/10 dark:shadow-[inset_0_1px_0_rgba(255,255,255,0.18)]`}>
          {style.icon}
        </div>
        <div>
          <p className="text-[1.45rem] sm:text-[1.6rem] font-display font-black text-slate-900 dark:text-sky-50 leading-none mb-1">
            {value}
          </p>
          <p className="text-[9px] sm:text-[10px] font-bold text-slate-500 dark:text-sky-100/75 uppercase tracking-[0.18em]">
            {label}
          </p>
        </div>
      </div>
    </motion.div>
  );
}

