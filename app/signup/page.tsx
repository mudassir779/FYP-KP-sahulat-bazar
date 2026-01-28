"use client"

import type React from "react"

import { useState } from "react"
import { useRouter } from "next/navigation"
import Link from "next/link"
import { Button } from "@/components/ui/button"
import { Input } from "@/components/ui/input"
import { Card } from "@/components/ui/card"
import { Mail, Lock, User, Eye, EyeOff, CheckCircle2 } from "lucide-react"

export default function SignUpPage() {
  const router = useRouter()
  const [language, setLanguage] = useState<"en" | "ur">("en")
  const [formData, setFormData] = useState({
    name: "",
    email: "",
    password: "",
    confirmPassword: "",
  })
  const [isLoading, setIsLoading] = useState(false)
  const [showPassword, setShowPassword] = useState(false)
  const [showConfirmPassword, setShowConfirmPassword] = useState(false)

  const handleSignUp = async (e: React.FormEvent) => {
    e.preventDefault()
    if (formData.password !== formData.confirmPassword) {
      alert(language === "en" ? "Passwords do not match" : "پاس ورڈز میل نہیں کھاتے")
      return
    }

    setIsLoading(true)
    // Simulate sign up
    setTimeout(() => {
      localStorage.setItem("userAuth", "true")
      router.push("/home")
      setIsLoading(false)
    }, 1000)
  }

  const handleGoogleSignUp = async () => {
    setIsLoading(true)
    // Google OAuth would be integrated here
    setTimeout(() => {
      localStorage.setItem("userAuth", "true")
      router.push("/home")
      setIsLoading(false)
    }, 1000)
  }

  return (
    <div className="min-h-screen bg-white flex items-center justify-center p-4 relative overflow-hidden">
      {/* Green Glow Effect */}
      <div className="absolute left-0 bottom-0 w-[600px] h-[600px] bg-green-600/20 blur-[120px] rounded-full -translate-x-1/3 translate-y-1/3 pointer-events-none" />
      {/* Language Toggle */}
      <button
        onClick={() => setLanguage(language === "en" ? "ur" : "en")}
        className="absolute top-4 right-4 px-3 py-1 bg-white rounded-full text-sm font-semibold text-green-700 border border-green-200"
      >
        {language === "en" ? "اردو" : "EN"}
      </button>

      <Card className="w-full max-w-md p-8 shadow-lg">
        {/* Header */}
        <div className="mb-8 text-center">
          <div className="inline-block bg-green-100 rounded-full p-3 mb-4">
            <CheckCircle2 className="w-8 h-8 text-green-700" />
          </div>
          <h1 className="text-3xl font-bold text-foreground mb-2">KP Sahulat</h1>
          <p className="text-muted-foreground">{language === "en" ? "Create Account" : "اکاؤنٹ بنائیں"}</p>
        </div>

        {/* Sign Up Form */}
        <form onSubmit={handleSignUp} className="space-y-4">
          {/* Full Name Input */}
          <div>
            <label className="text-sm font-semibold mb-2 block text-foreground">
              {language === "en" ? "Full Name" : "مکمل نام"}
            </label>
            <div className="relative">
              <User className="absolute left-3 top-3 w-5 h-5 text-muted-foreground" />
              <Input
                type="text"
                placeholder={language === "en" ? "Your full name" : "آپ کا مکمل نام"}
                value={formData.name}
                onChange={(e) => setFormData({ ...formData, name: e.target.value })}
                className="pl-10"
                required
              />
            </div>
          </div>

          {/* Email Input */}
          <div>
            <label className="text-sm font-semibold mb-2 block text-foreground">
              {language === "en" ? "Email Address" : "ای میل"}
            </label>
            <div className="relative">
              <Mail className="absolute left-3 top-3 w-5 h-5 text-muted-foreground" />
              <Input
                type="email"
                placeholder={language === "en" ? "you@example.com" : "آپ کی ای میل"}
                value={formData.email}
                onChange={(e) => setFormData({ ...formData, email: e.target.value })}
                className="pl-10"
                required
              />
            </div>
          </div>

          {/* Password Input */}
          <div>
            <label className="text-sm font-semibold mb-2 block text-foreground">
              {language === "en" ? "Password" : "پاس ورڈ"}
            </label>
            <div className="relative">
              <Lock className="absolute left-3 top-3 w-5 h-5 text-muted-foreground" />
              <Input
                type={showPassword ? "text" : "password"}
                placeholder={language === "en" ? "••••••••" : "••••••••"}
                value={formData.password}
                onChange={(e) => setFormData({ ...formData, password: e.target.value })}
                className="pl-10 pr-10"
                required
              />
              <button
                type="button"
                onClick={() => setShowPassword(!showPassword)}
                className="absolute right-3 top-3 text-muted-foreground hover:text-foreground"
              >
                {showPassword ? <EyeOff className="w-5 h-5" /> : <Eye className="w-5 h-5" />}
              </button>
            </div>
          </div>

          {/* Confirm Password Input */}
          <div>
            <label className="text-sm font-semibold mb-2 block text-foreground">
              {language === "en" ? "Confirm Password" : "پاس ورڈ کی تصدیق"}
            </label>
            <div className="relative">
              <Lock className="absolute left-3 top-3 w-5 h-5 text-muted-foreground" />
              <Input
                type={showConfirmPassword ? "text" : "password"}
                placeholder={language === "en" ? "••••••••" : "••••••••"}
                value={formData.confirmPassword}
                onChange={(e) => setFormData({ ...formData, confirmPassword: e.target.value })}
                className="pl-10 pr-10"
                required
              />
              <button
                type="button"
                onClick={() => setShowConfirmPassword(!showConfirmPassword)}
                className="absolute right-3 top-3 text-muted-foreground hover:text-foreground"
              >
                {showConfirmPassword ? <EyeOff className="w-5 h-5" /> : <Eye className="w-5 h-5" />}
              </button>
            </div>
          </div>

          {/* Sign Up Button */}
          <Button type="submit" disabled={isLoading} className="w-full py-6 font-semibold text-base bg-blue-600 hover:bg-blue-700">
            {isLoading
              ? language === "en"
                ? "Creating Account..."
                : "اکاؤنٹ بنایا جا رہا ہے..."
              : language === "en"
                ? "Create Account"
                : "اکاؤنٹ بنائیں"}
          </Button>
        </form>

        {/* Divider */}
        <div className="my-6 relative">
          <div className="absolute inset-0 flex items-center">
            <div className="w-full border-t border-muted"></div>
          </div>
          <div className="relative flex justify-center text-xs uppercase">
            <span className="bg-background px-2 text-muted-foreground">{language === "en" ? "Or" : "یا"}</span>
          </div>
        </div>

        {/* Google Sign Up */}
        <Button
          type="button"
          onClick={handleGoogleSignUp}
          disabled={isLoading}
          variant="outline"
          className="w-full py-6 font-semibold text-base flex items-center justify-center gap-2 bg-transparent"
        >
          <svg className="w-5 h-5" viewBox="0 0 24 24">
            <path
              fill="#4285F4"
              d="M22.56 12.25c0-.78-.07-1.53-.2-2.25H12v4.26h5.92c-.26 1.37-1.04 2.53-2.21 3.31v2.77h3.57c2.08-1.92 3.28-4.74 3.28-8.09z"
            />
            <path
              fill="#34A853"
              d="M12 23c2.97 0 5.46-.98 7.28-2.66l-3.57-2.77c-.98.66-2.23 1.06-3.71 1.06-2.86 0-5.29-1.93-6.16-4.53H2.18v2.84C3.99 20.53 7.7 23 12 23z"
            />
            <path
              fill="#FBBC05"
              d="M5.84 14.09c-.22-.66-.35-1.36-.35-2.09s.13-1.43.35-2.09V7.07H2.18C1.43 8.55 1 10.22 1 12s.43 3.45 1.18 4.93l2.85-2.22.81-.62z"
            />
            <path
              fill="#EA4335"
              d="M12 5.38c1.62 0 3.06.56 4.21 1.64l3.15-3.15C17.45 2.09 14.97 1 12 1 7.7 1 3.99 3.47 2.18 7.07l3.66 2.84c.87-2.6 3.3-4.53 6.16-4.53z"
            />
          </svg>
          {language === "en" ? "Sign Up with Google" : "Google کے ساتھ سائن اپ کریں"}
        </Button>

        {/* Sign In Link */}
        <p className="text-center text-sm text-muted-foreground mt-6">
          {language === "en" ? "Already have an account?" : "پہلے سے اکاؤنٹ ہے؟"}{" "}
          <Link href="/login" className="text-primary font-semibold hover:underline">
            {language === "en" ? "Sign In" : "سائن ان کریں"}
          </Link>
        </p>
      </Card>
    </div>
  )
}
