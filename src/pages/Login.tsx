import { useState } from "react";
import { useNavigate } from "react-router-dom";
import { Lock, Mail, Sparkles } from "lucide-react";
import { motion } from "framer-motion";
import { useAuth } from "@/context/AuthContext";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import loginImage from "@/images/login_image.png";

const Logo = () => (
  <div className="flex h-10 w-10 items-center justify-center rounded-xl bg-gradient-to-br from-fuchsia-400 via-violet-400 to-indigo-500 shadow-md">
    <Sparkles className="h-6 w-6 text-white" />
  </div>
);

const GoogleIcon = () => (
  <svg viewBox="0 0 48 48" className="h-5 w-5" aria-hidden="true">
    <path fill="#FFC107" d="M43.611 20.083H42V20H24v8h11.303C33.655 32.657 29.197 36 24 36c-6.627 0-12-5.373-12-12s5.373-12 12-12c3.059 0 5.842 1.154 7.961 3.039l5.657-5.657C34.046 6.053 29.27 4 24 4 12.955 4 4 12.955 4 24s8.955 20 20 20 20-8.955 20-20c0-1.341-.138-2.65-.389-3.917z" />
    <path fill="#FF3D00" d="M6.306 14.691l6.571 4.819C14.655 15.108 18.961 12 24 12c3.059 0 5.842 1.154 7.961 3.039l5.657-5.657C34.046 6.053 29.27 4 24 4c-7.682 0-14.41 4.337-17.694 10.691z" />
    <path fill="#4CAF50" d="M24 44c5.166 0 9.86-1.977 13.409-5.191l-6.19-5.238C29.143 35.091 26.715 36 24 36c-5.176 0-9.625-3.329-11.283-7.946l-6.52 5.025C9.446 39.556 16.7 44 24 44z" />
    <path fill="#1976D2" d="M43.611 20.083H42V20H24v8h11.303a12.046 12.046 0 01-4.084 5.571l.003-.002 6.19 5.238C37 39.172 44 34 44 24c0-1.341-.138-2.65-.389-3.917z" />
  </svg>
);

const FacebookIcon = () => (
  <svg viewBox="0 0 24 24" className="h-5 w-5" aria-hidden="true">
    <circle cx="12" cy="12" r="12" fill="#1877F2" />
    <path fill="#fff" d="M13.274 19.5V12.78h2.256l.338-2.62h-2.594V8.487c0-.758.21-1.275 1.298-1.275h1.386V4.867A18.8 18.8 0 0014.004 4c-1.93 0-3.252 1.178-3.252 3.342v1.819H8.5v2.62h2.252V19.5h2.522z" />
  </svg>
);

type SocialButtonProps = {
  icon: React.ReactNode;
  label: string;
};

function SocialButton({ icon, label }: SocialButtonProps) {
  return (
    <button
      type="button"
      className="flex h-12 w-full items-center rounded-[14px] border border-slate-200 bg-white px-4 text-base font-medium text-slate-500 shadow-[0_1px_2px_rgba(15,23,42,0.04)] transition-colors hover:bg-slate-50"
    >
      <span className="mr-4 ml-1 text-lg">{icon}</span>
      <span>{label}</span>
    </button>
  );
}

export default function Login() {
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [error, setError] = useState("");
  const [loading, setLoading] = useState(false);
  const { login } = useAuth();
  const navigate = useNavigate();

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    setLoading(true);
    setError("");
    const result = await login(email, password);
    setLoading(false);
    if (result.success) {
      navigate("/");
    } else {
      setError(result.error || "Invalid email or password");
    }
  };

  return (
    <div className="fixed inset-0 overflow-hidden bg-[radial-gradient(circle_at_20%_10%,#f9edff_0%,#f4f6ff_44%,#f8f9ff_100%)] px-3 py-3 md:px-6 md:py-6">
      <motion.div
        initial={{ opacity: 0, y: 20 }}
        animate={{ opacity: 1, y: 0 }}
        transition={{ duration: 0.35, ease: "easeOut" }}
        className="mx-auto grid h-full w-full max-w-6xl overflow-hidden rounded-[28px] border border-[#e7eaf2] bg-white shadow-[0_28px_70px_rgba(148,163,184,0.22)] md:grid-cols-2"
      >
        <div className="relative hidden h-full border-r border-[#eceff6] bg-[linear-gradient(165deg,#fbf1ff_2%,#e9f2ff_52%,#f5f8ff_100%)] md:flex md:items-center md:justify-center">
          <div className="absolute left-6 top-6 z-10 flex items-center gap-3 rounded-xl bg-white/80 px-4 py-2 shadow-sm backdrop-blur">
            <Logo />
            <span className="bg-gradient-to-r from-[#4c5be7] to-[#b936e8] bg-clip-text text-[22px] font-black tracking-tight text-transparent">
              ActiveLearn
            </span>
          </div>

          <img
            src={loginImage}
            alt="Science illustration"
            className="w-[82%] max-w-[470px] object-contain drop-shadow-[0_28px_50px_rgba(126,150,200,0.33)]"
            draggable={false}
          />
        </div>

        <div className="flex h-full items-center justify-center bg-[#fbfcff] px-6 py-8 sm:px-8 md:px-10">
          <div className="w-full max-w-[410px]">
            <div className="mb-6 md:mb-7">
              <h1 className="text-3xl font-semibold leading-tight tracking-[-0.01em] text-[#6c6e84] sm:text-4xl">Welcome Back</h1>
              <p className="mt-2 text-base font-normal text-[#9296ab] sm:text-lg">Log in to your account</p>
            </div>

            {error ? (
              <div className="mb-5 rounded-xl border border-rose-200 bg-rose-50 px-4 py-3 text-sm font-medium text-rose-600">
                {error}
              </div>
            ) : null}

            <form onSubmit={handleSubmit} className="space-y-3.5">
              <label className="relative block">
                <Mail className="pointer-events-none absolute left-4 top-1/2 h-5 w-5 -translate-y-1/2 text-[#a8acc0]" />
                <Input
                  id="email"
                  type="email"
                  placeholder="Email Address"
                  value={email}
                  onChange={(e) => setEmail(e.target.value)}
                  className="h-12 rounded-[14px] border-[#e7e9f2] bg-white pl-12 pr-4 text-base text-[#848aa0] shadow-none placeholder:text-[#b0b4c6] focus-visible:ring-2 focus-visible:ring-[#d6d8e7]"
                  required
                />
              </label>

              <label className="relative block">
                <Lock className="pointer-events-none absolute left-4 top-1/2 h-5 w-5 -translate-y-1/2 text-[#a8acc0]" />
                <Input
                  id="password"
                  type="password"
                  placeholder="Password"
                  value={password}
                  onChange={(e) => setPassword(e.target.value)}
                  className="h-12 rounded-[14px] border-[#e7e9f2] bg-white pl-12 pr-28 text-base text-[#848aa0] shadow-none placeholder:text-[#b0b4c6] focus-visible:ring-2 focus-visible:ring-[#d6d8e7]"
                  required
                />
                <button
                  type="button"
                  className="absolute right-3 top-1/2 -translate-y-1/2 text-sm text-[#989db0] transition-colors hover:text-[#7f84a0]"
                >
                  Forgot password?
                </button>
              </label>

              <Button
                type="submit"
                disabled={loading}
                className="mt-2 h-12 w-full rounded-[999px] border-0 bg-[linear-gradient(90deg,#ffa336_0%,#ffd46c_100%)] text-lg font-medium text-white shadow-[0_10px_24px_rgba(255,168,62,0.35)] transition-all hover:brightness-[1.02]"
              >
                {loading ? "Signing in..." : "Log in"}
              </Button>
            </form>

            <div className="my-6 flex items-center gap-4">
              <div className="h-px flex-1 bg-[#eaedf5]" />
              <span className="text-sm text-[#b5b9cb]">or</span>
              <div className="h-px flex-1 bg-[#eaedf5]" />
            </div>

            <div className="space-y-3.5">
              <SocialButton icon={<GoogleIcon />} label="Log in with Google" />
              <SocialButton icon={<FacebookIcon />} label="Log in with Facebook" />
            </div>

            <p className="mt-6 text-center text-sm text-[#a0a5b8]">
              Don&apos;t have an account?{" "}
              <button
                type="button"
                onClick={() => navigate("/signup")}
                className="font-medium text-[#4a8ff6] transition-colors hover:text-[#2f77e4]"
              >
                Sign up
              </button>
            </p>
          </div>
        </div>
      </motion.div>
    </div>
  );
}
