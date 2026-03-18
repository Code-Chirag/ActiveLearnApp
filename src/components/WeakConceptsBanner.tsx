import { motion } from "framer-motion";
import { Brain, ArrowRight } from "lucide-react";
import { WeakConcept } from "@/data/types";

interface WeakConceptsBannerProps {
  concepts: WeakConcept[];
  onStart: (conceptId: string) => void;
}

export default function WeakConceptsBanner({ concepts, onStart }: WeakConceptsBannerProps) {
  return (
    <motion.div
      initial={{ opacity: 0, y: -8 }}
      animate={{ opacity: 1, y: 0 }}
      className="mb-6 p-4 bg-warning/10 border-2 border-warning/30 rounded-lg"
    >
      <div className="flex items-center gap-2 mb-3">
        <Brain className="w-5 h-5 text-warning" />
        <h3 className="text-sm font-display font-bold text-foreground">Active Recall</h3>
        <span className="text-xs bg-warning/20 text-warning px-2 py-0.5 rounded-full font-display font-bold">
          {concepts.length}
        </span>
      </div>
      <p className="text-xs text-muted-foreground mb-3">
        These concepts need review. Quick 3-question quizzes to strengthen your memory.
      </p>
      <div className="space-y-2">
        {concepts.slice(0, 3).map((wc) => (
          <button
            key={wc.conceptId}
            onClick={() => onStart(wc.conceptId)}
            className="w-full flex items-center justify-between p-3 bg-card border border-border rounded-lg hover:border-warning/50 transition-colors"
          >
            <div className="text-left">
              <p className="text-sm font-display font-semibold text-foreground">{wc.conceptName}</p>
              <p className="text-xs text-muted-foreground">
                Last: {wc.accuracy}% accuracy
              </p>
            </div>
            <ArrowRight className="w-4 h-4 text-warning shrink-0" />
          </button>
        ))}
      </div>
    </motion.div>
  );
}
