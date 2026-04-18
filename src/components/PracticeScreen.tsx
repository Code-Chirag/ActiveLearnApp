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
    return <div>Loading question...</div>;
  }

  const difficultyColors = {
    easy: "bg-orange-100 text-orange-700",
    medium: "bg-yellow-100 text-yellow-700",
    hard: "bg-red-100 text-red-700",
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
          <span className="text-sm font-semibold text-gray-700">
            Question {questionIndex + 1} of {totalQuestions}
          </span>
          <div className="flex items-center gap-2">
            <Zap className="w-4 h-4 text-orange-500" />
            <span className="font-semibold text-gray-900">{totalXP} XP</span>
          </div>
        </div>
        <div className="w-full h-2.5 bg-gray-200 rounded-full overflow-hidden">
          <motion.div
            initial={{ width: 0 }}
            animate={{ width: `${progress}%` }}
            className="h-full bg-gradient-to-r from-purple-600 to-indigo-600"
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
          <h3 className="text-2xl font-display font-bold text-gray-900">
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
                    ? "bg-green-50 border-green-400 text-green-900"
                    : showIncorrect
                      ? "bg-red-50 border-red-400 text-red-900"
                      : isSelected
                        ? "bg-purple-50 border-purple-400 text-purple-900"
                        : "bg-white border-gray-200 text-gray-900 hover:border-purple-300 hover:bg-purple-50/30"
                } ${isAnswered ? "cursor-default" : "cursor-pointer"}`}
              >
                <div className="flex items-center justify-between">
                  <span>{option}</span>
                  {showCorrect && <CheckCircle className="w-5 h-5" />}
                  {showIncorrect && <XCircle className="w-5 h-5" />}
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
                ? "bg-green-50 border-green-200"
                : "bg-red-50 border-red-200"
            }`}
          >
            <div className="flex items-start gap-3 mb-3">
              {isCorrect ? (
                <CheckCircle className="w-6 h-6 text-green-600 flex-shrink-0 mt-0.5" />
              ) : (
                <XCircle className="w-6 h-6 text-red-600 flex-shrink-0 mt-0.5" />
              )}
              <div className="flex-1">
                <h4
                  className={`font-bold text-lg mb-2 ${
                    isCorrect ? "text-green-900" : "text-red-900"
                  }`}
                >
                  {isCorrect ? "Excellent!" : "Not quite right"}
                </h4>
                <p className={isCorrect ? "text-green-800" : "text-red-800"}>
                  {currentQuestion.explanation}
                </p>
              </div>
            </div>
            {isCorrect && (
              <div className="flex items-center gap-2 text-sm font-bold text-green-700 bg-green-100/50 px-3 py-2 rounded-lg w-fit">
                <Zap className="w-4 h-4" />
                +{xpGain} XP Earned!
              </div>
            )}
          </motion.div>
        )}
      </AnimatePresence>

      {/* Next Button */}
      {isAnswered && (
        <motion.button
          initial={{ opacity: 0, y: 20 }}
          animate={{ opacity: 1, y: 0 }}
          onClick={handleNext}
          className="w-full py-4 px-6 rounded-xl font-bold text-white bg-gradient-to-r from-purple-600 to-indigo-600 hover:shadow-lg hover:shadow-purple-500/25 hover:-translate-y-1 transition-all"
        >
          {questionIndex + 1 >= totalQuestions
            ? "Complete Journey"
            : "Next Question"}
        </motion.button>
      )}
    </motion.div>
  );
}
