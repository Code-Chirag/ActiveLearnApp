import { motion } from "framer-motion";

interface ProgressStepperProps {
  currentStep: "watch" | "gauge" | "practice" | "done";
}

export default function ProgressStepper({ currentStep }: ProgressStepperProps) {
  const steps = [
    { id: "watch", label: "Watch", icon: "📺" },
    { id: "gauge", label: "Gauge", icon: "📊" },
    { id: "practice", label: "Practice", icon: "✏️" },
    { id: "done", label: "Done", icon: "🎉" },
  ];

  const stepOrder = ["watch", "gauge", "practice", "done"];
  const currentIndex = stepOrder.indexOf(currentStep);

  return (
    <div className="flex items-center justify-center gap-2 mb-8 px-4 w-full">
      {steps.map((step, index) => {
        const isActive = index === currentIndex;
        const isCompleted = index < currentIndex;

        return (
          <div key={step.id} className="flex items-center gap-2">
            <motion.div
              initial={false}
              animate={{
                scale: isActive ? 1.1 : 1,
                backgroundColor: isActive
                  ? "rgba(147, 51, 234, 0.8)"
                  : isCompleted
                    ? "rgba(34, 197, 94, 0.8)"
                    : "rgba(209, 213, 219, 0.6)",
              }}
              className="w-10 h-10 rounded-full flex items-center justify-center font-semibold text-sm text-white shadow-md ring-2 ring-white/20"
            >
              {isCompleted ? "✓" : step.icon}
            </motion.div>

            <span
              className={`text-xs font-semibold hidden sm:inline transition-colors ${
                isActive
                  ? "text-purple-700"
                  : isCompleted
                    ? "text-green-700"
                    : "text-gray-500"
              }`}
            >
              {step.label}
            </span>

            {index < steps.length - 1 && (
              <motion.div
                animate={{
                  backgroundColor:
                    index < currentIndex
                      ? "rgba(34, 197, 94, 0.6)"
                      : "rgba(209, 213, 219, 0.4)",
                }}
                className="hidden sm:block w-8 h-1 rounded-full mx-1"
              />
            )}
          </div>
        );
      })}
    </div>
  );
}

