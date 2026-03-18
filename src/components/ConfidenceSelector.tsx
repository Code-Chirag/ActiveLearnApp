import { motion } from "framer-motion";
import { ConfidenceLevel } from "@/data/types";
import { ChevronDown, ChevronRight, ChevronUp } from "lucide-react";

interface ConfidenceSelectorProps {
  onSelect: (level: ConfidenceLevel) => void;
}

const levels: { level: ConfidenceLevel; label: string; description: string; icon: React.ReactNode }[] = [
  {
    level: "low",
    label: "I'm New",
    description: "Start from the basics",
    icon: <ChevronDown className="w-5 h-5" />,
  },
  {
    level: "medium",
    label: "Somewhat Familiar",
    description: "I know some concepts",
    icon: <ChevronRight className="w-5 h-5" />,
  },
  {
    level: "high",
    label: "Pretty Confident",
    description: "Challenge me!",
    icon: <ChevronUp className="w-5 h-5" />,
  },
];

export default function ConfidenceSelector({ onSelect }: ConfidenceSelectorProps) {
  return (
    <motion.div
      initial={{ opacity: 0, y: 16 }}
      animate={{ opacity: 1, y: 0 }}
      className="flex flex-col items-center gap-6 px-4"
    >
      <div className="text-center">
        <h2 className="text-xl font-display font-semibold text-foreground">
          How confident are you?
        </h2>
        <p className="text-sm text-muted-foreground mt-1">
          We'll adapt the difficulty for you
        </p>
      </div>

      <div className="w-full max-w-md space-y-3">
        {levels.map((item, i) => (
          <motion.button
            key={item.level}
            initial={{ opacity: 0, y: 12 }}
            animate={{ opacity: 1, y: 0 }}
            transition={{ delay: i * 0.05 + 0.15, duration: 0.3, ease: [0.23, 1, 0.32, 1] }}
            onClick={() => onSelect(item.level)}
            className={`w-full flex items-center gap-4 p-4 rounded-lg border-2 text-left transition-all min-h-[56px]
              ${item.level === "high"
                ? "bg-primary text-primary-foreground border-primary btn-press"
                : item.level === "medium"
                  ? "bg-card border-primary/40 hover:border-primary btn-press"
                  : "bg-card border-border hover:border-muted-foreground btn-press"
              }`}
          >
            <div className={`w-10 h-10 rounded-full flex items-center justify-center shrink-0
              ${item.level === "high" ? "bg-primary-foreground/20" : "bg-primary/10"}`}>
              {item.icon}
            </div>
            <div>
              <p className="font-display font-semibold">{item.label}</p>
              <p className={`text-sm ${item.level === "high" ? "text-primary-foreground/70" : "text-muted-foreground"}`}>
                {item.description}
              </p>
            </div>
          </motion.button>
        ))}
      </div>
    </motion.div>
  );
}
