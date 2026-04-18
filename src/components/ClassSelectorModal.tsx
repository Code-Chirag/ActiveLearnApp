import { motion, AnimatePresence } from "framer-motion";
import { Check } from "lucide-react";
import { useAuth } from "@/context/AuthContext";
import type { ClassOption } from "@/services/supabaseUserProgress";

interface ClassSelectorModalProps {
  open: boolean;
  onOpenChange: (open: boolean) => void;
  classOptions: ClassOption[];
  onSelectClass: (classId: string) => Promise<void>;
}

export default function ClassSelectorModal({
  open,
  onOpenChange,
  classOptions,
  onSelectClass,
}: ClassSelectorModalProps) {
  const { user } = useAuth();

  const handleSelectClass = async (classId: string) => {
    await onSelectClass(classId);
    onOpenChange(false);
  };

  return (
    <AnimatePresence>
      {open && (
        <>
          {/* Backdrop - click to close */}
          <motion.div
            initial={{ opacity: 0 }}
            animate={{ opacity: 1 }}
            exit={{ opacity: 0 }}
            transition={{ duration: 0.15 }}
            className="fixed inset-0 z-40"
            onClick={() => onOpenChange(false)}
          />

          {/* Dropdown Panel */}
          <motion.div
            initial={{ opacity: 0, scale: 0.95, y: -10 }}
            animate={{ opacity: 1, scale: 1, y: 0 }}
            exit={{ opacity: 0, scale: 0.95, y: -10 }}
            transition={{ duration: 0.2, ease: "easeOut" }}
            className="fixed top-16 right-4 z-50 w-80 bg-white dark:bg-slate-900 rounded-2xl shadow-2xl border border-slate-200 dark:border-white/10 overflow-hidden"
          >
            {/* Header */}
            <div className="bg-gradient-to-r from-indigo-500 via-purple-500 to-pink-500 px-5 py-4">
              <h3 className="text-lg font-display font-bold text-white">
                Select Your Class
              </h3>
              <p className="text-white/75 text-xs mt-1">
                Choose a class to continue learning
              </p>
            </div>

            {/* Class Options */}
            <div className="p-3 space-y-2 max-h-[70vh] overflow-y-auto">
              {classOptions.map((classOption, index) => {
                const isActive = user?.selectedClassId === classOption.id;
                const gradientColors = [
                  "from-blue-400 to-blue-600",
                  "from-green-400 to-green-600",
                  "from-purple-400 to-purple-600",
                  "from-orange-400 to-orange-600",
                ];
                const gradient = gradientColors[index % gradientColors.length];

                return (
                  <motion.button
                    key={classOption.id}
                    initial={{ opacity: 0, x: -15 }}
                    animate={{ opacity: 1, x: 0 }}
                    transition={{ delay: index * 0.05 }}
                    whileHover={{ scale: 1.02, x: 4 }}
                    whileTap={{ scale: 0.98 }}
                    onClick={() => handleSelectClass(classOption.id)}
                    className={`w-full p-3 rounded-xl transition-all text-left font-semibold flex items-center justify-between group ${
                      isActive
                        ? "bg-gradient-to-r from-indigo-50 to-purple-50 border border-indigo-300 dark:from-indigo-900/30 dark:to-purple-900/30 dark:border-indigo-700"
                        : "bg-slate-50 border border-transparent hover:border-indigo-200 dark:bg-white/5 dark:hover:border-white/20"
                    }`}
                  >
                    <div className="flex items-center gap-3 flex-1">
                      <div
                        className={`w-10 h-10 rounded-lg bg-gradient-to-br ${gradient} flex items-center justify-center text-white font-bold text-sm shadow-md flex-shrink-0`}
                      >
                        {classOption.grade_number || index + 9}
                      </div>
                      <div className="min-w-0">
                        <p className="text-sm text-slate-900 dark:text-white font-bold">
                          {classOption.name}
                        </p>
                        <p className="text-xs text-slate-500 dark:text-slate-400">
                          Grade {classOption.grade_number || index + 9}
                        </p>
                      </div>
                    </div>
                    {isActive && (
                      <Check className="w-5 h-5 text-indigo-600 dark:text-indigo-400 flex-shrink-0 ml-2" />
                    )}
                  </motion.button>
                );
              })}
            </div>

            {/* Footer */}
            <div className="border-t border-slate-200 dark:border-white/10 px-5 py-3 bg-slate-50 dark:bg-slate-800/50">
              <button
                onClick={() => onOpenChange(false)}
                className="w-full py-2 text-xs font-semibold text-slate-700 dark:text-slate-300 hover:bg-slate-200 dark:hover:bg-white/10 rounded-lg transition-colors"
              >
                Close
              </button>
            </div>
          </motion.div>
        </>
      )}
    </AnimatePresence>
  );
}
