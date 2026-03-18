import { motion } from "framer-motion";
import { SessionResult } from "@/data/types";
import { Trophy, Target, RotateCcw, ArrowRight, Brain } from "lucide-react";

interface SummaryScreenProps {
  result: SessionResult;
  conceptName: string;
  onPracticeAgain: () => void;
  onNext: () => void;
  isRecallMode?: boolean;
}

export default function SummaryScreen({
  result,
  conceptName,
  onPracticeAgain,
  onNext,
  isRecallMode,
}: SummaryScreenProps) {
  const passed = result.accuracy >= 70;
  const mastered = result.accuracy >= 80;

  return (
    <motion.div
      initial={{ opacity: 0, scale: 0.95 }}
      animate={{ opacity: 1, scale: 1 }}
      className="flex flex-col items-center gap-6 px-4 py-8"
    >
      {isRecallMode && (
        <div className="flex items-center gap-2 px-3 py-1.5 bg-primary/10 rounded-full">
          <Brain className="w-4 h-4 text-primary" />
          <span className="text-xs font-display font-bold text-primary">Active Recall</span>
        </div>
      )}

      {/* Score circle */}
      <motion.div
        initial={{ scale: 0 }}
        animate={{ scale: 1 }}
        transition={{ type: "spring", damping: 12, delay: 0.2 }}
        className={`w-28 h-28 rounded-full flex flex-col items-center justify-center border-4
          ${mastered ? "border-success bg-success/10" : passed ? "border-primary bg-primary/10" : "border-warning bg-warning/10"}`}
      >
        <span className="text-3xl font-display font-bold xp-counter text-foreground">{result.accuracy}%</span>
        <span className="text-xs text-muted-foreground">Accuracy</span>
      </motion.div>

      <h2 className="text-xl font-display font-semibold text-foreground text-center">
        {mastered
          ? "Mastered! 🌟"
          : passed
            ? "Great Job! 🎉"
            : "Keep Practicing! 💪"}
      </h2>
      <p className="text-sm text-muted-foreground text-center">{conceptName}</p>

      {mastered && isRecallMode && (
        <div className="px-4 py-2 bg-success/10 border border-success/30 rounded-lg">
          <p className="text-sm text-success font-display font-semibold text-center">
            ✓ Removed from weak concepts!
          </p>
        </div>
      )}

      {/* Stats */}
      <div className="w-full max-w-sm grid grid-cols-3 gap-3">
        {[
          { icon: <Target className="w-5 h-5 text-primary" />, label: "Correct", value: `${result.correctAnswers}/${result.totalQuestions}` },
          { icon: <Trophy className="w-5 h-5 text-warning" />, label: "XP Earned", value: `+${result.xpEarned}` },
          { icon: <RotateCcw className="w-5 h-5 text-muted-foreground" />, label: "To Review", value: String(result.weakAreas.length) },
        ].map((stat, i) => (
          <motion.div
            key={stat.label}
            initial={{ opacity: 0, y: 12 }}
            animate={{ opacity: 1, y: 0 }}
            transition={{ delay: 0.3 + i * 0.1 }}
            className="flex flex-col items-center gap-1 p-3 bg-card border border-border rounded-lg"
          >
            {stat.icon}
            <span className="text-lg font-display font-bold xp-counter text-foreground">{stat.value}</span>
            <span className="text-xs text-muted-foreground">{stat.label}</span>
          </motion.div>
        ))}
      </div>

      {/* Weak areas */}
      {result.weakAreas.length > 0 && (
        <div className="w-full max-w-sm">
          <p className="text-sm font-display font-semibold text-foreground mb-2">Review these:</p>
          <div className="space-y-2">
            {result.weakAreas.slice(0, 3).map((area, i) => (
              <div key={i} className="text-sm p-3 bg-destructive/5 border border-destructive/20 rounded-lg text-foreground">
                {area}
              </div>
            ))}
          </div>
        </div>
      )}

      {/* Actions */}
      <div className="w-full max-w-sm space-y-3 mt-2">
        <button
          onClick={onPracticeAgain}
          className="w-full py-3.5 rounded-lg border-2 border-primary text-primary font-display font-semibold btn-press"
        >
          <RotateCcw className="w-4 h-4 inline mr-2" />
          Practice Again
        </button>
        <button
          onClick={onNext}
          className="w-full py-3.5 rounded-lg bg-primary text-primary-foreground font-display font-semibold btn-press"
        >
          {passed ? "Next Concept" : "Back to Topics"}
          <ArrowRight className="w-4 h-4 inline ml-2" />
        </button>
      </div>
    </motion.div>
  );
}
