import { useEffect, useState } from "react";
import { useNavigate } from "react-router-dom";
import { useAuth } from "@/context/AuthContext";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from "@/components/ui/card";
import { Label } from "@/components/ui/label";
import { motion } from "framer-motion";
import { classLevels } from "@/data/seed";
import { createUserProgress } from "@/services/supabaseUserProgress";
import { fetchAvailableClasses, type ClassOption } from "@/services/supabaseUserProgress";

export default function Signup() {
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [name, setName] = useState("");
  const [selectedClassId, setSelectedClassId] = useState("");
  const [classOptions, setClassOptions] = useState<ClassOption[]>([]);
  const [error, setError] = useState("");
  const [loading, setLoading] = useState(false);
  const { signup } = useAuth();
  const navigate = useNavigate();

  useEffect(() => {
    void (async () => {
      const availableClasses = await fetchAvailableClasses();
      if (availableClasses.length > 0) {
        setClassOptions(availableClasses);
        setSelectedClassId(availableClasses[0].id);
        return;
      }

      const fallback = classLevels.map((classLevel, index) => ({
        id: classLevel.id,
        name: classLevel.name,
        slug: classLevel.id,
        grade_number: 9 + index,
      }));

      setClassOptions(fallback);
      setSelectedClassId(fallback[0]?.id || "");
    })();
  }, []);

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    setLoading(true);
    setError("");
    const result = await signup(email, password, name, selectedClassId);
    setLoading(false);
    
    if (result.success) {
      // Get the current user from Supabase auth
      const { data: { user } } = await (await import('@/lib/supabase')).supabase.auth.getUser();
      if (user?.id) {
        const selectedClass = classLevels.find((classLevel) => classLevel.id === (classOptions.find((option) => option.id === selectedClassId)?.slug || selectedClassId));
        const firstSubject = selectedClass?.subjects[0];
        const firstConcept = firstSubject?.topics[0]?.concepts[0];

        if (firstSubject && firstConcept) {
          console.log('Creating user progress for user:', user.id);
          const progressCreated = await createUserProgress({
            user_id: user.id,
            subject: firstSubject.name,
            topic: firstConcept.id,
            xp: 0,
            streak: 0,
            mastery_percent: 0,
            last_concept: null,
          });
          console.log('User progress created:', progressCreated);
        }
      }
      navigate("/");
    } else {
      setError(result.error || "Signup failed. Please try again.");
    }
  };

  return (
    <div className="min-h-svh bg-gradient-to-br from-purple-50 via-pink-50 to-orange-50 flex items-center justify-center p-4">
      <motion.div
        initial={{ opacity: 0, y: 30 }}
        animate={{ opacity: 1, y: 0 }}
        className="w-full max-w-md"
      >
        <Card className="shadow-2xl border-0">
          <CardHeader className="text-center space-y-1">
            <h1 className="text-3xl font-display font-black bg-gradient-to-r from-indigo-600 via-purple-600 to-pink-600 bg-clip-text text-transparent">
              Join ActiveLearn
            </h1>
            <CardDescription>Create your account</CardDescription>
          </CardHeader>
          <CardContent className="space-y-4">
            {error && (
              <div className="p-3 bg-destructive/10 border border-destructive/30 rounded-xl text-destructive text-sm">
                {error}
              </div>
            )}
            <form onSubmit={handleSubmit} className="space-y-4">
              <div className="space-y-2">
                <Label htmlFor="name">Name (optional)</Label>
                <Input
                  id="name"
                  type="text"
                  placeholder="John Doe"
                  value={name}
                  onChange={(e) => setName(e.target.value)}
                />
              </div>
              <div className="space-y-2">
                <Label htmlFor="email">Email</Label>
                <Input
                  id="email"
                  type="email"
                  placeholder="your@email.com"
                  value={email}
                  onChange={(e) => setEmail(e.target.value)}
                  required
                />
              </div>
              <div className="space-y-2">
                <Label htmlFor="class">Class</Label>
                <select
                  id="class"
                  value={selectedClassId}
                  onChange={(e) => setSelectedClassId(e.target.value)}
                  className="flex h-11 w-full rounded-xl border border-input bg-background px-3 py-2 text-sm ring-offset-background focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring"
                  required
                >
                  {classOptions.map((classOption) => (
                    <option key={classOption.id} value={classOption.id}>
                      {classOption.name}
                    </option>
                  ))}
                </select>
              </div>
              <div className="space-y-2">
                <Label htmlFor="password">Password</Label>
                <Input
                  id="password"
                  type="password"
                  placeholder="••••••••"
                  value={password}
                  onChange={(e) => setPassword(e.target.value)}
                  required
                  minLength={6}
                />
              </div>
              <Button type="submit" className="w-full" disabled={loading}>
                {loading ? "Creating..." : "Create Account"}
              </Button>
            </form>
            <div className="text-center pt-6">
              <p className="text-sm text-muted-foreground">
                Already have an account?{" "}
                <button
                  onClick={() => navigate("/login")}
                  className="text-primary hover:text-primary-foreground font-semibold underline-offset-2 transition-colors"
                >
                  Sign in
                </button>
              </p>
            </div>
          </CardContent>
        </Card>
      </motion.div>
    </div>
  );
}

