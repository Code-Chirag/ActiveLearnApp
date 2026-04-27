import { motion, AnimatePresence } from "framer-motion";
import { 
  ArrowLeft, 
  Trash2, 
  Pencil, 
  Mail, 
  Phone, 
  Camera, 
  User, 
  Image as ImageIcon, 
  MapPin,
  Globe,
  GraduationCap,
  Layers,
  Sparkles,
  Check,
  X as CloseIcon
} from "lucide-react";
import { useState, useEffect } from "react";
import { useNavigate } from "react-router-dom";
import { useAuth } from "@/context/AuthContext";
import { Input } from "@/components/ui/input";
import { toast } from "sonner";

export default function Profile() {
  const navigate = useNavigate();
  const { user, updateProfile } = useAuth();
  const [showAvatarMenu, setShowAvatarMenu] = useState(false);
  const [isEditing, setIsEditing] = useState(false);
  const [loading, setLoading] = useState(false);

  const [formData, setFormData] = useState({
    name: user?.name || "Learner",
    email: user?.email || "No email provided",
    phone: "+91 98765 43210",
    exam: "IIT-JEE",
    city: "Gurugram",
    state: "Haryana"
  });

  // Sync with AuthContext user object when it changes (e.g. from TopBar)
  useEffect(() => {
    if (user && !isEditing) {
      setFormData(prev => ({
        ...prev,
        name: user.name || prev.name,
        email: user.email || prev.email
      }));
    }
  }, [user, isEditing]);

  const handleInputChange = (field: string, value: string) => {
    setFormData(prev => ({ ...prev, [field]: value }));
  };

  const handleSave = async () => {
    setLoading(true);
    try {
      const success = await updateProfile({
        name: formData.name
      });

      if (success) {
        setIsEditing(false);
        toast.success("Profile updated successfully!");
      } else {
        toast.error("Failed to update profile. Please try again.");
      }
    } catch (error) {
      console.error("Profile update error:", error);
      toast.error("An error occurred while updating your profile.");
    } finally {
      setLoading(false);
    }
  };

  const handleCancel = () => {
    setIsEditing(false);
    setFormData(prev => ({
      ...prev,
      name: user?.name || "Learner"
    }));
  };

  const menuItems = [
    { icon: <ImageIcon className="w-4 h-4" />, label: "Upload photo", onClick: () => console.log("Upload") },
    { icon: <Trash2 className="w-4 h-4 text-red-500" />, label: "Remove photo", onClick: () => console.log("Remove"), color: "text-red-500" },
    { icon: <User className="w-4 h-4" />, label: "View photo", onClick: () => console.log("View") },
  ];

  return (
    <div className="min-h-screen bg-[radial-gradient(circle_at_20%_10%,#f9edff_0%,#f4f6ff_44%,#f8f9ff_100%)] dark:bg-[radial-gradient(circle_at_20%_10%,#1a1033_0%,#0f172a_44%,#020617_100%)] text-slate-900 dark:text-slate-100 pb-20 selection:bg-indigo-500/30">
      
      {/* Background Decorative Elements */}
      <div className="fixed inset-0 overflow-hidden pointer-events-none">
        <div className="absolute top-[10%] right-[5%] w-[30%] h-[30%] bg-purple-200/40 dark:bg-purple-900/10 blur-[100px] rounded-full" />
        <div className="absolute bottom-[10%] left-[5%] w-[30%] h-[30%] bg-indigo-200/40 dark:bg-indigo-900/10 blur-[100px] rounded-full" />
      </div>

      {/* Header */}
      <header className="sticky top-0 z-50 bg-white/60 dark:bg-slate-950/40 backdrop-blur-2xl border-b border-indigo-100/50 dark:border-white/5 px-4 h-[72px] flex items-center justify-between">
        <div className="flex items-center gap-3">
          <button 
            onClick={() => navigate(-1)}
            className="p-2.5 hover:bg-white/80 dark:hover:bg-white/5 active:scale-95 rounded-2xl transition-all border border-indigo-50/50 dark:border-white/5 shadow-sm"
          >
            <ArrowLeft className="w-6 h-6 text-indigo-600 dark:text-indigo-400" />
          </button>
          <div className="flex items-center gap-2">
             <div className="flex h-9 w-9 items-center justify-center rounded-xl bg-gradient-to-br from-indigo-500 via-purple-500 to-pink-500 shadow-lg shadow-indigo-500/20">
                <Sparkles className="h-5 w-5 text-white fill-white" />
              </div>
              <span className="text-xl font-black tracking-tight bg-gradient-to-r from-indigo-900 to-purple-900 dark:from-white dark:to-white/60 bg-clip-text text-transparent">
                Profile
              </span>
          </div>
        </div>
        
        <div className="flex items-center gap-2">
          {isEditing ? (
            <div className="flex items-center gap-2">
              <button 
                onClick={handleCancel}
                className="px-4 py-2 text-sm font-bold text-slate-500 hover:bg-slate-100 dark:hover:bg-white/10 rounded-xl transition-all"
              >
                Cancel
              </button>
              <button 
                onClick={handleSave}
                disabled={loading}
                className="px-5 py-2 bg-indigo-600 hover:bg-indigo-700 disabled:opacity-50 text-white text-sm font-bold rounded-xl shadow-lg shadow-indigo-500/20 active:scale-95 transition-all flex items-center gap-2"
              >
                {loading ? (
                  <div className="h-4 w-4 border-2 border-white/30 border-t-white rounded-full animate-spin" />
                ) : (
                  <Check className="w-4 h-4" />
                )}
                Save
              </button>
            </div>
          ) : (
            <div className="w-10" /> /* Spacer to keep title centered if needed, or just empty */
          )}
        </div>
      </header>

      <main className="max-w-2xl mx-auto px-5 pt-10 space-y-12 relative z-10">
        
        {/* Section 1: Your Details */}
        <section className="space-y-8">
          <div className="flex items-center justify-between">
            <h2 className="text-2xl font-black tracking-tight text-slate-900 dark:text-white flex items-center gap-3">
              <div className="w-2 h-8 bg-gradient-to-b from-indigo-500 to-purple-600 rounded-full" />
              Your Details
            </h2>
            {!isEditing && (
              <motion.button 
                whileTap={{ scale: 0.9 }}
                onClick={() => setIsEditing(true)}
                className="px-5 py-2.5 bg-white/80 dark:bg-white/5 hover:bg-white dark:hover:bg-white/10 rounded-2xl border border-indigo-100/50 dark:border-white/10 transition-all flex items-center gap-2 text-sm font-bold text-indigo-600 dark:text-slate-400 shadow-sm backdrop-blur-md"
              >
                <Pencil className="w-4 h-4" />
                Edit
              </motion.button>
            )}
          </div>

          <div className="flex flex-col items-center space-y-10">
            {/* Avatar with Overlay */}
            <div className="relative group">
              <motion.div 
                whileHover={{ scale: 1.02 }}
                onClick={() => setShowAvatarMenu(true)}
                className="w-40 h-40 rounded-[48px] bg-gradient-to-br from-indigo-400 via-purple-400 to-pink-400 p-[3px] cursor-pointer shadow-2xl shadow-indigo-500/10"
              >
                <div className="w-full h-full rounded-[45px] bg-white dark:bg-slate-900 flex items-center justify-center overflow-hidden border-4 border-white dark:border-slate-950">
                  <User className="w-20 h-20 text-slate-200 dark:text-slate-800" />
                </div>
                <div className="absolute -bottom-1 -right-1 bg-indigo-600 p-3 rounded-2xl shadow-xl transform group-hover:scale-110 transition-transform border-4 border-white dark:border-slate-950">
                  <Camera className="w-5 h-5 text-white" />
                </div>
              </motion.div>

              {/* Avatar Menu */}
              <AnimatePresence>
                {showAvatarMenu && (
                  <>
                    <motion.div 
                      initial={{ opacity: 0 }}
                      animate={{ opacity: 1 }}
                      exit={{ opacity: 0 }}
                      onClick={() => setShowAvatarMenu(false)}
                      className="fixed inset-0 z-50 bg-slate-900/20 dark:bg-slate-950/60 backdrop-blur-sm"
                    />
                    <motion.div
                      initial={{ opacity: 0, scale: 0.95, y: 10 }}
                      animate={{ opacity: 1, scale: 1, y: 0 }}
                      exit={{ opacity: 0, scale: 0.95, y: 10 }}
                      className="absolute top-full mt-4 left-1/2 -translate-x-1/2 z-[60] w-64 bg-white/90 dark:bg-slate-900/90 backdrop-blur-2xl border border-indigo-100/50 dark:border-white/10 rounded-[32px] shadow-2xl overflow-hidden p-2.5"
                    >
                      {menuItems.map((item, i) => (
                        <button
                          key={i}
                          onClick={() => {
                            item.onClick();
                            setShowAvatarMenu(false);
                          }}
                          className={`w-full flex items-center gap-3 px-4 py-4 hover:bg-indigo-50 dark:hover:bg-white/5 transition-all text-sm font-bold rounded-2xl ${item.color || "text-slate-700 dark:text-slate-200"}`}
                        >
                          <div className={`p-2.5 rounded-xl ${item.color ? 'bg-red-500/10' : 'bg-indigo-500/10 dark:bg-indigo-500/20'}`}>
                            {item.icon}
                          </div>
                          {item.label}
                        </button>
                      ))}
                    </motion.div>
                  </>
                )}
              </AnimatePresence>
            </div>

            {/* Basic Info List */}
            <div className="w-full grid grid-cols-1 md:grid-cols-2 gap-5">
              <DetailRow 
                icon={<User className="w-5 h-5 text-indigo-500" />} 
                label="Full Name" 
                value={formData.name} 
                isEditing={isEditing}
                onChange={(val) => handleInputChange('name', val)}
              />
              <DetailRow 
                icon={<Mail className="w-5 h-5 text-purple-500" />} 
                label="Email Address" 
                value={formData.email} 
                isEditing={isEditing}
                onChange={(val) => handleInputChange('email', val)}
              />
              <div className="md:col-span-2">
                <DetailRow 
                  icon={<Phone className="w-5 h-5 text-pink-500" />} 
                  label="Phone Number" 
                  value={formData.phone} 
                  isEditing={isEditing}
                  onChange={(val) => handleInputChange('phone', val)}
                />
              </div>
            </div>
          </div>
        </section>

        {/* Section 2: Other Details */}
        <section className="space-y-8">
          <h2 className="text-2xl font-black tracking-tight text-slate-900 dark:text-white flex items-center gap-3">
            <div className="w-2 h-8 bg-gradient-to-b from-purple-500 to-pink-600 rounded-full" />
            Other Details
          </h2>
          <div className="bg-white/40 dark:bg-white/5 backdrop-blur-xl rounded-[40px] border border-white/60 dark:border-white/10 overflow-hidden divide-y divide-indigo-100/30 dark:divide-white/5 shadow-xl shadow-indigo-500/5">
            <OtherDetailRow 
              icon={<GraduationCap className="w-6 h-6" />} 
              label="Exam Target" 
              value={formData.exam} 
              gradient="from-blue-500 to-indigo-600"
              isEditing={isEditing}
              onChange={(val) => handleInputChange('exam', val)}
            />
            <OtherDetailRow 
              icon={<MapPin className="w-6 h-6" />} 
              label="City" 
              value={formData.city} 
              gradient="from-orange-500 to-red-600"
              isEditing={isEditing}
              onChange={(val) => handleInputChange('city', val)}
            />
            <OtherDetailRow 
              icon={<Globe className="w-6 h-6" />} 
              label="State / Region" 
              value={formData.state} 
              gradient="from-pink-500 to-fuchsia-600"
              isEditing={isEditing}
              onChange={(val) => handleInputChange('state', val)}
            />
          </div>
        </section>

      </main>
    </div>
  );
}

function DetailRow({ 
  icon, 
  label, 
  value, 
  isEditing, 
  onChange 
}: { 
  icon: React.ReactNode, 
  label: string, 
  value: string,
  isEditing?: boolean,
  onChange?: (val: string) => void
}) {
  return (
    <div className="flex items-center gap-5 p-6 bg-white/60 dark:bg-white/[0.03] hover:bg-white/80 dark:hover:bg-white/[0.05] rounded-[32px] border border-white dark:border-white/5 transition-all group shadow-sm backdrop-blur-md">
      <div className="p-3.5 bg-indigo-50 dark:bg-slate-900 rounded-2xl border border-indigo-100/50 dark:border-white/10 group-hover:scale-110 transition-transform flex-shrink-0">
        {icon}
      </div>
      <div className="flex flex-col min-w-0 flex-1">
        <span className="text-[11px] font-black uppercase tracking-[0.2em] text-slate-400 dark:text-slate-500 mb-1">{label}</span>
        {isEditing ? (
          <Input 
            value={value} 
            onChange={(e) => onChange?.(e.target.value)}
            className="h-8 bg-transparent border-none p-0 focus-visible:ring-0 text-base font-bold text-slate-900 dark:text-white"
            autoFocus={label === "Full Name"}
          />
        ) : (
          <span className="text-base font-bold text-slate-900 dark:text-white truncate">{value}</span>
        )}
      </div>
    </div>
  );
}

function OtherDetailRow({ 
  icon, 
  label, 
  value, 
  gradient,
  isEditing,
  onChange
}: { 
  icon: React.ReactNode, 
  label: string, 
  value: string, 
  gradient: string,
  isEditing?: boolean,
  onChange?: (val: string) => void
}) {
  return (
    <div className={`flex items-center justify-between px-8 py-7 hover:bg-white/40 dark:hover:bg-white/[0.02] transition-all cursor-default group`}>
      <div className="flex items-center gap-5 flex-1 mr-4">
        <div className={`bg-gradient-to-br ${gradient} p-2.5 rounded-2xl shadow-lg shadow-black/5 group-hover:rotate-6 transition-transform flex-shrink-0`}>
          <div className="text-white">{icon}</div>
        </div>
        <div className="flex flex-col min-w-0 flex-1">
          <span className="text-sm font-bold text-slate-500 dark:text-slate-400">{label}</span>
          {isEditing && (
             <Input 
              value={value} 
              onChange={(e) => onChange?.(e.target.value)}
              className="h-8 bg-transparent border-none p-0 focus-visible:ring-0 text-base font-black text-slate-900 dark:text-white"
            />
          )}
        </div>
      </div>
      {!isEditing && (
        <span className="text-base font-black text-slate-900 dark:text-white text-right">{value}</span>
      )}
    </div>
  );
}
