import { motion } from "framer-motion";
import { Flame, Zap } from "lucide-react";

interface TopBarProps {
  xp: number;
  streak: number;
}

export default function TopBar({ xp, streak }: TopBarProps) {
  return (
    <div className="sticky top-0 z-50 flex items-center justify-between px-4 py-3 bg-card border-b border-border">
      <div className="flex items-center gap-1.5">
        <Flame className="w-5 h-5 text-warning" />
        <span className="text-sm font-display font-semibold xp-counter text-foreground">
          {streak}
        </span>
      </div>
      <h1 className="text-base font-display font-semibold text-foreground">Catalyst</h1>
      <motion.div
        className="flex items-center gap-1.5 bg-primary/10 px-3 py-1 rounded-full"
        key={xp}
        animate={{ scale: [1, 1.1, 1] }}
        transition={{ duration: 0.3 }}
      >
        <Zap className="w-4 h-4 text-primary" />
        <span className="text-sm font-display font-bold xp-counter text-primary">{xp}</span>
      </motion.div>
    </div>
  );
}
