import React, { useState, useMemo, useEffect } from "react";
import { motion, AnimatePresence } from "framer-motion";
import { HelpCircle, Plus, Info, ArrowLeft, ChevronRight, Target, ChevronDown, MessageSquare, Trash2 } from "lucide-react";
import { useNavigate } from "react-router-dom";
import { classLevels } from "@/data/seed";
import { useAuth } from "@/context/AuthContext";
import { createStudyPlan, deleteStudyPlan, fetchStudyPlans } from "@/services/api";
import { supabase } from "@/lib/supabase";
import {
  Select,
  SelectContent,
  SelectItem,
  SelectTrigger,
  SelectValue,
} from "@/components/ui/select";

type Tab = "Previous" | "Current" | "Upcoming";

interface Goal {
  id: string;
  subjectName: string;
  chapterName: string;
  comment: string;
  timestamp: number;
}

export default function Planner() {
  const navigate = useNavigate();
  const { user } = useAuth();
  const [activeTab, setActiveTab] = useState<Tab>("Current");
  const [goals, setGoals] = useState<Goal[]>([]);
  const [isModalOpen, setIsModalOpen] = useState(false);
  
  // Form State
  const [selectedSubjectId, setSelectedSubjectId] = useState("");
  const [selectedChapterId, setSelectedChapterId] = useState("");
  const [comment, setComment] = useState("");

  const selectedClassSlug = user?.selectedClassSlug ?? "class-11";
  
  const subjects = useMemo(() => {
    const cls = classLevels.find(c => c.id === selectedClassSlug) || classLevels[2]; // Fallback to Class 11
    return cls.subjects;
  }, [selectedClassSlug]);

  const chapters = useMemo(() => {
    if (!selectedSubjectId) return [];
    const sub = subjects.find(s => s.id === selectedSubjectId);
    if (!sub) return [];
    // Flatten topics into a single chapters list for easier selection
    return sub.topics.flatMap(t => t.concepts.map(c => ({
      id: c.id,
      name: c.name
    })));
  }, [selectedSubjectId, subjects]);

  const progress = goals.length > 0 ? 35 : 0; 

  const days = [
    { day: "Mon", date: 20 },
    { day: "Tue", date: 21 },
    { day: "Wed", date: 22 },
    { day: "Thu", date: 23 },
    { day: "Fri", date: 24 },
    { day: "Sat", date: 25 },
    { day: "Sun", date: 26 },
  ];

  const handleDeleteGoal = async (planId: string) => {
    const success = await deleteStudyPlan(planId);
    if (success) {
      setGoals(goals.filter(g => g.id !== planId));
    }
  };

  const handleAddGoal = async (e: React.FormEvent) => {
    e.preventDefault();
    if (selectedSubjectId && selectedChapterId && user?.id) {
      const ch = chapters.find(c => c.id === selectedChapterId);
      
      if (ch) {
        const { data: chapterData } = await supabase
          .from("chapters")
          .select("id")
          .eq("slug", selectedChapterId)
          .maybeSingle();

        const chapterUuid = chapterData?.id;

        if (chapterUuid) {
          const dateStr = new Date().toISOString().split('T')[0];
          const success = await createStudyPlan(user.id, chapterUuid, dateStr);
          
          if (success) {
            // Refresh goals from database
            const plans = await fetchStudyPlans(user.id, dateStr);
            setGoals(plans.map(p => ({
                id: p.id,
                subjectName: p.chapters?.subjects?.name || "Unknown",
                chapterName: p.chapters?.name || "Unknown",
                comment: "",
                timestamp: new Date(p.created_at).getTime()
            })));
            
            setSelectedSubjectId("");
            setSelectedChapterId("");
            setComment("");
            setIsModalOpen(false);
          } else {
            console.error("[Planner] Failed to save plan");
          }
        }
      }
    }
  };

  // Add useEffect to load existing goals on mount
  useEffect(() => {
    if (user?.id) {
        const dateStr = new Date().toISOString().split('T')[0];
        fetchStudyPlans(user.id, dateStr).then(plans => {
            setGoals(plans.map(p => ({
                id: p.id,
                subjectName: p.chapters?.subjects?.name || "Unknown",
                chapterName: p.chapters?.name || "Unknown",
                comment: "",
                timestamp: new Date(p.created_at).getTime()
            })));
        });
    }
  }, [user?.id]);

  return (
    <div className="min-h-svh bg-gradient-to-b from-indigo-50 via-purple-50 to-pink-50 selection:bg-indigo-500/30 overflow-x-hidden">
      {/* Background Orbs */}
      <div className="pointer-events-none absolute inset-0 overflow-hidden">
        <div className="absolute left-[5%] top-12 h-64 w-64 rounded-full bg-indigo-300/20 blur-3xl" />
        <div className="absolute right-[5%] bottom-20 h-96 w-96 rounded-full bg-purple-300/20 blur-3xl" />
      </div>

      <div className="relative max-w-2xl mx-auto px-4 py-6 sm:px-6 sm:py-8 flex flex-col min-h-svh">
        
        {/* Header Section */}
        <header className="flex flex-col gap-6 mb-8">
          <div className="flex items-center justify-between">
            <button 
              onClick={() => navigate(-1)}
              className="p-2.5 rounded-full bg-white/80 border border-indigo-100 text-indigo-600 shadow-sm hover:bg-white transition-colors"
            >
              <ArrowLeft className="w-5 h-5" />
            </button>
            <button className="flex items-center gap-2 px-4 py-2 rounded-full bg-white/80 border border-indigo-100 text-indigo-600 text-xs font-bold hover:bg-indigo-50 transition-colors shadow-sm">
              <HelpCircle className="w-4 h-4" />
              How It Works
            </button>
          </div>
          <h1 className="text-4xl font-display font-black text-slate-900 tracking-tight">My Planner</h1>
        </header>

        {/* Navigation Tabs */}
        <nav className="flex bg-white/60 backdrop-blur-sm p-1.5 rounded-[24px] border border-indigo-100 shadow-sm mb-10">
          {(["Previous", "Current", "Upcoming"] as Tab[]).map((tab) => (
            <button
              key={tab}
              onClick={() => setActiveTab(tab)}
              className={`flex-1 py-3 text-sm font-bold rounded-[18px] transition-all duration-300 ${
                activeTab === tab 
                  ? "bg-gradient-to-r from-violet-600 to-indigo-600 text-white shadow-lg shadow-indigo-200" 
                  : "text-slate-500 hover:text-indigo-600 hover:bg-indigo-50/50"
              }`}
            >
              {tab}
            </button>
          ))}
        </nav>

        {/* Main Content Card */}
        <div className="bg-white/70 backdrop-blur-md rounded-[34px] border border-white/80 p-6 sm:p-8 shadow-[0_24px_60px_rgba(165,180,252,0.18)] mb-8">
          
          {/* Progress Section */}
          <section className="mb-10">
            <div className="flex justify-between items-end mb-4">
              <h2 className="text-base font-bold text-slate-700 uppercase tracking-widest">Weekly Progress</h2>
              <span className="text-3xl font-display font-black text-indigo-600">{progress}%</span>
            </div>
            <div className="h-2.5 w-full bg-indigo-100/50 rounded-full overflow-hidden">
              <motion.div 
                initial={{ width: 0 }}
                animate={{ width: `${progress}%` }}
                transition={{ duration: 1, ease: "easeOut" }}
                className="h-full bg-gradient-to-r from-violet-500 to-indigo-500 rounded-full shadow-[0_0_12px_rgba(99,102,241,0.3)]"
              />
            </div>
          </section>

          {/* Calendar Strip */}
          <section className="flex justify-between gap-2 mb-10">
            {days.map((item) => {
              const isToday = item.date === 25;
              return (
                <div key={item.date} className="flex flex-col items-center gap-3">
                  <span className={`text-[10px] uppercase font-black tracking-tighter ${isToday ? "text-indigo-600" : "text-slate-400"}`}>
                    {item.day}
                  </span>
                  <div className={`w-10 h-14 sm:w-12 sm:h-16 flex items-center justify-center rounded-[20px] transition-all duration-500 ${
                    isToday 
                      ? "bg-gradient-to-br from-violet-600 to-indigo-600 text-white font-bold shadow-xl shadow-indigo-200 active:scale-95" 
                      : "bg-white/50 text-slate-600 border border-indigo-50 hover:border-indigo-100"
                  }`}>
                    <span className="text-base sm:text-xl font-display font-bold">{item.date}</span>
                  </div>
                </div>
              );
            })}
          </section>

          {/* Divider */}
          <div className="border-t border-dashed border-indigo-100 w-full mb-10" />

          {/* Goals List / Empty State */}
          <main className="min-h-[200px] flex flex-col">
            {goals.length === 0 ? (
              <div className="flex-1 flex flex-col items-center justify-center text-center gap-4">
                <div className="w-16 h-16 rounded-full bg-indigo-50 flex items-center justify-center">
                  <Target className="w-8 h-8 text-indigo-300" />
                </div>
                <p className="text-slate-400 text-lg font-bold">No Goals Added</p>
              </div>
            ) : (
              <div className="space-y-4">
                {goals.map((goal, i) => (
                  <motion.div 
                    initial={{ opacity: 0, y: 10 }}
                    animate={{ opacity: 1, y: 0 }}
                    transition={{ delay: i * 0.1 }}
                    key={goal.id} 
                    className="bg-white/80 border border-indigo-50 p-5 rounded-2xl flex flex-col gap-2 hover:border-indigo-200 hover:shadow-md transition-all cursor-pointer group"
                  >
                    <div className="flex items-center justify-between">
                      <div className="flex items-center gap-3">
                        <div className="w-2 h-8 rounded-full bg-indigo-500" />
                        <div>
                          <h4 className="text-sm font-black text-slate-900 leading-none">{goal.chapterName}</h4>
                          <p className="text-[10px] font-bold text-slate-400 uppercase mt-1 tracking-wider">{goal.subjectName}</p>
                        </div>
                      </div>
                      <button 
                        onClick={() => handleDeleteGoal(goal.id)}
                        className="p-2 text-slate-300 hover:text-red-500 transition-colors"
                      >
                        <Trash2 className="w-4 h-4" />
                      </button>
                    </div>
                    {goal.comment && (
                      <div className="mt-2 pl-5">
                        <p className="text-xs text-slate-500 italic flex gap-2">
                          <MessageSquare className="w-3 h-3 shrink-0 mt-0.5" />
                          "{goal.comment}"
                        </p>
                      </div>
                    )}
                  </motion.div>
                ))}
              </div>
            )}
          </main>
        </div>

        {/* CTA Button */}
        <div className="pb-10 pt-2 flex justify-center sticky bottom-6 z-20">
          <button 
            onClick={() => setIsModalOpen(true)}
            className="bg-gradient-to-r from-violet-600 to-indigo-600 hover:from-violet-700 hover:to-indigo-700 text-white px-10 py-5 rounded-[24px] font-black flex items-center gap-3 transition-all active:scale-95 shadow-2xl shadow-indigo-200"
          >
            <Plus className="w-6 h-6 stroke-[3px]" />
            Add New Goal
          </button>
        </div>

        {/* Add Goal Modal */}
        <AnimatePresence>
          {isModalOpen && (
            <div className="fixed inset-0 z-[100] flex items-end sm:items-center justify-center p-4">
              <motion.div 
                initial={{ opacity: 0 }}
                animate={{ opacity: 1 }}
                exit={{ opacity: 0 }}
                onClick={() => setIsModalOpen(false)}
                className="absolute inset-0 bg-slate-900/60 backdrop-blur-sm"
              />
              <motion.form 
                onSubmit={handleAddGoal}
                initial={{ y: "100%" }}
                animate={{ y: 0 }}
                exit={{ y: "100%" }}
                transition={{ type: "spring", damping: 30, stiffness: 300 }}
                className="relative w-full max-w-md bg-white border border-indigo-100 p-8 rounded-[38px] shadow-2xl"
              >
                <div className="w-12 h-1.5 bg-indigo-100 rounded-full mx-auto mb-6 sm:hidden" />
                <h3 className="text-2xl font-display font-black text-slate-900 mb-6 text-left">Set New Learning Goal</h3>
                
                <div className="space-y-4 mb-8 text-left">
                  {/* Subject Dropdown */}
                  <div className="space-y-2">
                    <label className="text-[10px] font-black text-violet-500 uppercase tracking-widest ml-1">Subject</label>
                    <Select value={selectedSubjectId} onValueChange={(val) => {
                      setSelectedSubjectId(val);
                      setSelectedChapterId("");
                    }}>
                      <SelectTrigger className="w-full bg-violet-50/80 border-2 border-violet-100 rounded-[22px] px-5 h-[60px] text-indigo-900 focus:ring-4 focus:ring-violet-500/10 focus:border-violet-400 transition-all font-bold">
                        <SelectValue placeholder="Select Subject" />
                      </SelectTrigger>
                      <SelectContent className="bg-[#FBFAFF] border-2 border-violet-200 rounded-[24px] shadow-2xl overflow-hidden z-[110]">
                        {subjects.map(s => (
                          <SelectItem 
                            key={s.id} 
                            value={s.id}
                            className="py-3 px-5 focus:bg-violet-100 focus:text-violet-900 font-bold transition-colors cursor-pointer [&_svg]:hidden"
                          >
                            {s.name}
                          </SelectItem>
                        ))}
                      </SelectContent>
                    </Select>
                  </div>

                  {/* Chapter Dropdown */}
                  <div className="space-y-2">
                    <label className="text-[10px] font-black text-violet-500 uppercase tracking-widest ml-1">Chapter / Concept</label>
                    <Select 
                      disabled={!selectedSubjectId} 
                      value={selectedChapterId} 
                      onValueChange={setSelectedChapterId}
                    >
                      <SelectTrigger className="w-full bg-violet-50/80 border-2 border-violet-100 rounded-[22px] px-5 h-[60px] text-indigo-900 focus:ring-4 focus:ring-violet-500/10 focus:border-violet-400 transition-all font-bold disabled:opacity-40">
                        <SelectValue placeholder="Select Chapter" />
                      </SelectTrigger>
                      <SelectContent className="bg-[#FBFAFF] border-2 border-violet-200 rounded-[24px] shadow-2xl overflow-hidden z-[110]">
                        {chapters.map(c => (
                          <SelectItem 
                            key={c.id} 
                            value={c.id}
                            className="py-3 px-5 focus:bg-violet-100 focus:text-violet-900 font-bold transition-colors cursor-pointer [&_svg]:hidden"
                          >
                            {c.name}
                          </SelectItem>
                        ))}
                      </SelectContent>
                    </Select>
                  </div>

                  {/* Comment Box */}
                  <div className="space-y-2">
                    <label className="text-[10px] font-black text-violet-500 uppercase tracking-widest ml-1">Extra Notes / Elaborate</label>
                    <textarea 
                      placeholder="What exactly do you want to focus on?"
                      value={comment}
                      onChange={(e) => setComment(e.target.value)}
                      rows={3}
                      className="w-full bg-violet-50/80 border-2 border-violet-100 rounded-[22px] px-5 py-4 text-indigo-900 placeholder:text-indigo-300 focus:outline-none focus:border-violet-400 focus:ring-4 focus:ring-violet-500/10 transition-all font-medium resize-none shadow-sm"
                    />
                  </div>
                </div>

                <div className="flex gap-4">
                  <button 
                    type="button"
                    onClick={() => setIsModalOpen(false)}
                    className="flex-1 py-4 text-slate-400 font-black hover:text-slate-600 transition-colors uppercase tracking-widest text-xs"
                  >
                    Cancel
                  </button>
                  <button 
                    type="submit"
                    className="flex-[2] bg-gradient-to-r from-violet-600 to-indigo-600 text-white py-4 rounded-2xl font-black hover:opacity-90 transition-opacity shadow-lg shadow-indigo-100 uppercase tracking-widest text-xs"
                  >
                    Save Goal
                  </button>
                </div>
              </motion.form>
            </div>
          )}
        </AnimatePresence>

      </div>
    </div>
  );
}
