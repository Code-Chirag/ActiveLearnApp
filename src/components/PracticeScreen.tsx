import { motion, AnimatePresence } from "framer-motion";
import { CheckCircle, XCircle, Zap } from "lucide-react";
import { useState } from "react";
import { Question } from "@/data/lessonTypes";

interface PracticeScreenProps {
  questions: Question[];
  currentDifficulty: "easy" | "medium" | "hard";
  questionIndex: number;
  totalQuestions: number;
  score: number;
  totalXP: number;
  onAnswer: (isCorrect: boolean) => void;
  onNext: () => void;
  onComplete: () => void;
}

export default function PracticeScreen({
  questions,
  currentDifficulty,
  questionIndex,
  totalQuestions,
  score,
  totalXP,
  onAnswer,
  onNext,
  onComplete,
}: PracticeScreenProps) {
  const [selectedOption, setSelectedOption] = useState<number | null>(null);
  const [isAnswered, setIsAnswered] = useState(false);
  const [isCorrect, setIsCorrect] = useState(false);
  const [xpGain, setXpGain] = useState(0);

  const currentQuestion = questions[questionIndex];
  const progress = ((questionIndex + 1) / totalQuestions) * 100;

  const handleSelectOption = (index: number) => {
    if (isAnswered) return;

    setSelectedOption(index);
    const correct = index === currentQuestion.correctIndex;
    setIsCorrect(correct);
    setXpGain(correct ? 10 : 0);
    setIsAnswered(true);
    onAnswer(correct);
  };

  const handleNext = () => {
    if (questionIndex + 1 >= totalQuestions) {
      onComplete();
    } else {
      setSelectedOption(null);
      setIsAnswered(false);
      setIsCorrect(false);
      onNext();
    }
  };

  if (!currentQuestion) {
    return <div className="text-foreground p-4">Loading question...</div>;
  }

  const difficultyColors = {
    easy: "bg-orange-500/10 text-orange-600 dark:text-orange-400",
    medium: "bg-yellow-500/10 text-yellow-600 dark:text-yellow-400",
    hard: "bg-red-500/10 text-red-600 dark:text-red-400",
  };

  return (
    <motion.div
      initial={{ opacity: 0, y: 20 }}
      animate={{ opacity: 1, y: 0 }}
      exit={{ opacity: 0, y: -20 }}
      className="w-full max-w-2xl mx-auto px-4"
    >
      {/* Progress Bar */}
      <div className="mb-8">
        <div className="flex justify-between items-center mb-3">
          <span className="text-sm font-semibold text-muted-foreground">
            Question {questionIndex + 1} of {totalQuestions}
          </span>
          <div className="flex items-center gap-2">
            <Zap className="w-4 h-4 text-orange-500" />
            <span className="font-semibold text-foreground">{totalXP} XP</span>
          </div>
        </div>
        <div className="w-full h-2.5 bg-muted rounded-full overflow-hidden">
          <motion.div
            initial={{ width: 0 }}
            animate={{ width: `${progress}%` }}
            className="h-full bg-primary"
          />
        </div>
      </div>

      {/* Question Card */}
      <motion.div
        initial={{ opacity: 0, scale: 0.95 }}
        animate={{ opacity: 1, scale: 1 }}
        className="mb-8"
      >
        <div className="flex items-center justify-between mb-4">
          <h3 className="text-2xl font-display font-bold text-foreground dark:text-slate-100">
            {currentQuestion.question}
          </h3>
          <span
            className={`px-3 py-1 rounded-full text-xs font-bold uppercase tracking-widest ${
              difficultyColors[currentQuestion.difficulty]
            }`}
          >
            {currentQuestion.difficulty}
          </span>
        </div>
      </motion.div>

      {/* Options */}
      <div className="space-y-3 mb-8">
        <AnimatePresence>
          {currentQuestion.options.map((option, index) => {
            const isSelected = selectedOption === index;
            const isCorrectOption = index === currentQuestion.correctIndex;
            const showCorrect = isAnswered && isCorrectOption;
            const showIncorrect = isAnswered && isSelected && !isCorrectOption;

            return (
              <motion.button
                key={index}
                initial={{ opacity: 0, x: -20 }}
                animate={{ opacity: 1, x: 0 }}
                transition={{ delay: index * 0.05 }}
                onClick={() => handleSelectOption(index)}
                disabled={isAnswered}
                className={`w-full p-4 rounded-xl text-left font-semibold transition-all duration-300 border-2 ${
                  showCorrect
                    ? "bg-emerald-500/10 border-emerald-500 text-emerald-900 dark:text-emerald-100"
                    : showIncorrect
                      ? "bg-red-500/10 border-red-500 text-red-900 dark:text-red-100"
                      : isSelected
                        ? "bg-primary/10 border-primary text-primary"
                        : "bg-card border-border text-foreground hover:border-primary hover:bg-muted"
                } ${isAnswered ? "cursor-default" : "cursor-pointer"}`}
              >
                <div className="flex items-center justify-between">
                  <span>{option}</span>
                  {showCorrect && <CheckCircle className="w-5 h-5 text-emerald-600" />}
                  {showIncorrect && <XCircle className="w-5 h-5 text-red-600" />}
                </div>
              </motion.button>
            );
          })}
        </AnimatePresence>
      </div>

      {/* Feedback */}
      <AnimatePresence>
        {isAnswered && (
          <motion.div
            initial={{ opacity: 0, y: 10 }}
            animate={{ opacity: 1, y: 0 }}
            exit={{ opacity: 0, y: -10 }}
            className={`p-6 rounded-xl mb-8 border-2 ${
              isCorrect
                ? "bg-emerald-500/10 border-emerald-500/20"
                : "bg-red-500/10 border-red-500/20"
            }`}
          >
            <div className="flex items-start gap-3 mb-3">
              {isCorrect ? (
                <CheckCircle className="w-6 h-6 text-emerald-600 flex-shrink-0 mt-0.5" />
              ) : (
                <XCircle className="w-6 h-6 text-red-600 flex-shrink-0 mt-0.5" />
              )}
              <div className="flex-1">
                <h4
                  className={`font-bold text-lg mb-2 ${
                    isCorrect ? "text-emerald-900 dark:text-emerald-100" : "text-red-900 dark:text-red-100"
                  }`}
                >
                  {isCorrect ? "Excellent!" : "Not quite right"}
                </h4>
                <p className={isCorrect ? "text-emerald-800 dark:text-emerald-200" : "text-red-800 dark:text-red-200"}>
                  {currentQuestion.explanation}
                </p>
              </div>
            </div>
            {isCorrect && (
              <div className="flex items-center gap-2 text-sm font-bold text-emerald-700 bg-emerald-500/10 px-3 py-2 rounded-lg w-fit">
                <Zap className="w-4 h-4" />
                +{xpGain} XP Earned!
              </div>
            )}
          </motion.div>
        )}
      </AnimatePresence>

      {/* Next Button */}
      <div className="flex flex-col gap-3 mt-8">
        {isAnswered && (
          <motion.button
            initial={{ opacity: 0, y: 20 }}
            animate={{ opacity: 1, y: 0 }}
            onClick={handleNext}
            className="w-full py-4 px-6 rounded-xl font-bold text-primary-foreground bg-primary hover:shadow-lg transition-all"
          >
            {questionIndex + 1 >= totalQuestions
              ? "Complete Journey"
              : "Next Question"}
          </motion.button>
        )}
        
        <motion.button
          initial={{ opacity: 0, y: 20 }}
          animate={{ opacity: 1, y: 0 }}
          transition={{ delay: 0.1 }}
          onClick={onComplete}
          className="w-full py-3 px-6 rounded-xl font-semibold text-destructive hover:bg-destructive/10 transition-all border border-transparent hover:border-destructive/20"
        >
          Submit Early
        </motion.button>
      </div>
    </motion.div>
  );
}
