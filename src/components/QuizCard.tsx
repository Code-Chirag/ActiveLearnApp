import { useState } from "react";
import { motion, AnimatePresence } from "framer-motion";
import { Question, AnswerState, Difficulty } from "@/data/types";

interface QuizCardProps {
  question: Question;
  current: number;
  total: number;
  onAnswer: (correct: boolean) => void;
  difficulty: Difficulty;
}

export default function QuizCard({ question, current, total, onAnswer, difficulty }: QuizCardProps) {
  const [selected, setSelected] = useState<string | null>(null);
  const [state, setState] = useState<AnswerState>("idle");

  const handleSelect = (optionId: string) => {
    if (state !== "idle") return;
    setSelected(optionId);
    const correct = optionId === question.correctOptionId;
    setState(correct ? "correct" : "incorrect");
  };

  const handleContinue = () => {
    const correct = selected === question.correctOptionId;
    setSelected(null);
    setState("idle");
    onAnswer(correct);
  };

  const getOptionClass = (optionId: string) => {
    if (state === "idle") {
      return optionId === selected
        ? "border-primary bg-primary/10"
        : "border-border bg-card hover:border-primary/40";
    }
    if (optionId === question.correctOptionId) {
      return "border-success bg-success/10";
    }
    if (optionId === selected && state === "incorrect") {
      return "border-destructive bg-destructive/10";
    }
    return "border-border bg-card opacity-50";
  };

  return (
    <div className="flex flex-col h-full px-4">
      {/* Segmented progress */}
      <div className="flex items-center gap-1.5 mb-2">
        {Array.from({ length: total }).map((_, i) => (
          <motion.div
            key={i}
            className={`flex-1 h-2 rounded-full transition-colors ${
              i < current ? "bg-primary" : i === current ? "bg-primary/40" : "bg-muted"
            }`}
            initial={i === current ? { scaleX: 0 } : {}}
            animate={i === current ? { scaleX: 1 } : {}}
            transition={{ type: "spring", damping: 20, stiffness: 200 }}
            style={{ transformOrigin: "left" }}
          />
        ))}
      </div>

      <motion.div
        key={question.id}
        initial={{ opacity: 0, y: 20 }}
        animate={{ opacity: 1, y: 0 }}
        transition={{ duration: 0.3, ease: [0.23, 1, 0.32, 1] }}
        className="flex-1 flex flex-col"
      >
        <div className="flex items-center justify-between">
          <span className="text-xs font-display font-bold tracking-widest uppercase text-muted-foreground">
            Question {current + 1}/{total}
          </span>
          <span
            className={`text-[10px] font-display font-bold uppercase px-2 py-0.5 rounded-full
              ${difficulty === "easy" ? "bg-success/15 text-success" : ""}
              ${difficulty === "medium" ? "bg-warning/15 text-warning" : ""}
              ${difficulty === "hard" ? "bg-destructive/15 text-destructive" : ""}
            `}
          >
            {difficulty}
          </span>
        </div>
        <h2 className="mt-2 text-lg font-display font-semibold text-foreground leading-tight">
          {question.text}
        </h2>

        <div className="mt-6 space-y-3 flex-1">
          {question.options.map((opt, i) => (
            <motion.button
              key={opt.id}
              initial={{ opacity: 0, y: 8 }}
              animate={{ opacity: 1, y: 0 }}
              transition={{ delay: i * 0.05, duration: 0.25 }}
              onClick={() => handleSelect(opt.id)}
              disabled={state !== "idle"}
              className={`w-full text-left p-4 rounded-lg border-2 font-body transition-all min-h-[48px]
                ${getOptionClass(opt.id)}`}
            >
              <span className="text-foreground">{opt.text}</span>
            </motion.button>
          ))}
        </div>
      </motion.div>

      {/* Feedback Drawer */}
      <AnimatePresence>
        {state !== "idle" && (
          <motion.div
            initial={{ y: "100%" }}
            animate={{ y: 0 }}
            exit={{ y: "100%" }}
            transition={{ type: "spring", damping: 25, stiffness: 300 }}
            className={`fixed bottom-0 left-0 right-0 p-5 pb-8 rounded-t-2xl z-50
              ${state === "correct" ? "bg-success" : "bg-destructive"}`}
          >
            <motion.div
              initial={{ opacity: 0, y: 8 }}
              animate={{ opacity: 1, y: 0 }}
              transition={{ delay: 0.15 }}
            >
              <h3 className="text-lg font-display font-bold text-primary-foreground">
                {state === "correct" ? "You're a natural! 🎉" : "Not quite 🤔"}
              </h3>
              <div className="mt-2 p-3 bg-card/20 rounded-lg">
                <p className="text-sm text-primary-foreground/90">{question.explanation}</p>
              </div>
              <button
                onClick={handleContinue}
                className="w-full mt-4 py-3 rounded-lg font-display font-semibold text-foreground bg-card btn-press"
                style={{ boxShadow: "0 4px 0 0 hsl(0 0% 80%)" }}
              >
                {state === "correct" ? "Keep Going →" : "Got It →"}
              </button>
            </motion.div>
          </motion.div>
        )}
      </AnimatePresence>
    </div>
  );
}
