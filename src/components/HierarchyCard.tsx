import { motion } from "framer-motion";
import { ChevronRight } from "lucide-react";

interface HierarchyCardProps {
  icon?: string;
  title: string;
  subtitle?: string;
  onClick: () => void;
  index: number;
  variant?: "default" | "concept";
  mastered?: boolean;
}

export default function HierarchyCard({
  icon,
  title,
  subtitle,
  onClick,
  index,
  variant = "default",
  mastered,
}: HierarchyCardProps) {
  return (
    <motion.button
      initial={{ opacity: 0, y: 16 }}
      animate={{ opacity: 1, y: 0 }}
      transition={{ delay: index * 0.05, duration: 0.3, ease: [0.23, 1, 0.32, 1] }}
      onClick={onClick}
      className={`w-full flex items-center gap-4 p-4 rounded-lg border-2 text-left transition-colors min-h-[56px]
        ${mastered
          ? "bg-success/10 border-success/30"
          : "bg-card border-border hover:border-primary/40"
        }`}
    >
      {icon && <span className="text-2xl">{icon}</span>}
      {variant === "concept" && (
        <div
          className={`w-10 h-10 rounded-full border-2 flex items-center justify-center shrink-0
            ${mastered ? "bg-success border-success" : "border-primary bg-primary/10"}`}
        >
          {mastered ? (
            <span className="text-success-foreground text-sm">✓</span>
          ) : (
            <span className="text-primary text-xs font-bold">{index + 1}</span>
          )}
        </div>
      )}
      <div className="flex-1 min-w-0">
        <p className="font-display font-semibold text-foreground truncate">{title}</p>
        {subtitle && (
          <p className="text-sm text-muted-foreground truncate">{subtitle}</p>
        )}
      </div>
      <ChevronRight className="w-5 h-5 text-muted-foreground shrink-0" />
    </motion.button>
  );
}
