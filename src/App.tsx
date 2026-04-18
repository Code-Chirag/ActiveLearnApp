import { QueryClient, QueryClientProvider } from "@tanstack/react-query";
import { BrowserRouter, Navigate, Route, Routes, useParams } from "react-router-dom";
import { Toaster as Sonner } from "@/components/ui/sonner";
import { Toaster } from "@/components/ui/toaster";
import { TooltipProvider } from "@/components/ui/tooltip";
import Index from "./pages/Index.tsx";
import Login from "./pages/Login";
import Signup from "./pages/Signup";
import ConfirmEmail from "./pages/ConfirmEmail";
import LearnFlow from "./pages/LearnFlow.tsx";
import SubjectTopics from "./pages/SubjectTopics.tsx";
import TopicContent from "./pages/TopicContent.tsx";
import Progress from "./pages/Progress.tsx";
import NotFound from "./pages/NotFound.tsx";
import ProtectedRoute from "@/components/ProtectedRoute";
import Layout from "@/components/Layout";
import { ThemeProvider } from "@/components/ThemeProvider";

const queryClient = new QueryClient();

function LegacyLearnRedirect() {
  const { conceptId = "periodic-table" } = useParams<{ conceptId?: string }>();
  return <Navigate to={`/learn/chemistry/${conceptId}/quiz`} replace />;
}

function LegacySubjectTopicRedirect() {
  const { subject = "chemistry", topic = "periodic-table" } = useParams<{
    subject?: string;
    topic?: string;
  }>();
  return <Navigate to={`/learn/${subject}/${topic}/quiz`} replace />;
}

const App = () => (
  <ThemeProvider>
    <QueryClientProvider client={queryClient}>
      <TooltipProvider>
        <Toaster />
        <Sonner />
        <BrowserRouter>
          <Routes>
            <Route path="/login" element={<Login />} />
            <Route path="/signup" element={<Signup />} />
            <Route path="/auth/callback" element={<ConfirmEmail />} />
            <Route path="/" element={
              <ProtectedRoute>
                <Layout>
                  <Index />
                </Layout>
              </ProtectedRoute>
            } />
            <Route path="/learn" element={
              <ProtectedRoute>
                <Layout>
                  <div className="min-h-svh p-8 text-center flex items-center justify-center">
                    <div>
                      <h1 className="text-4xl font-display font-bold mb-4 bg-gradient-to-r from-primary to-secondary bg-clip-text text-transparent">
                        Learn
                      </h1>
                      <p className="text-xl text-muted-foreground max-w-md mx-auto">
                        Select a concept from the home screen to start learning
                      </p>
                    </div>
                  </div>
                </Layout>
              </ProtectedRoute>
            } />
            <Route path="/learn/:conceptId" element={
              <ProtectedRoute>
                <Layout>
                  <LegacyLearnRedirect />
                </Layout>
              </ProtectedRoute>
            } />
            <Route path="/learn/subject/:subject" element={
              <ProtectedRoute>
                <Layout>
                  <SubjectTopics />
                </Layout>
              </ProtectedRoute>
            } />
            <Route path="/learn/:subject/:topic" element={
              <ProtectedRoute>
                <Layout>
                  <LegacySubjectTopicRedirect />
                </Layout>
              </ProtectedRoute>
            } />
            <Route path="/learn/:subject/:topic/content" element={
              <ProtectedRoute>
                <Layout>
                  <TopicContent />
                </Layout>
              </ProtectedRoute>
            } />
            <Route path="/learn/:subject/:topic/quiz" element={
              <ProtectedRoute>
                <Layout>
                  <LearnFlow />
                </Layout>
              </ProtectedRoute>
            } />
            <Route path="/progress" element={
              <ProtectedRoute>
                <Layout>
                  <Progress />
                </Layout>
              </ProtectedRoute>
            } />
            <Route path="*" element={<NotFound />} />
          </Routes>
        </BrowserRouter>
      </TooltipProvider>
    </QueryClientProvider>
  </ThemeProvider>
);

export default App;

