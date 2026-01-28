"use client"

import { useEffect, useState } from "react"
import { useRouter } from "next/navigation"
import Link from "next/link"
import { Button } from "@/components/ui/button"

export default function SplashScreen() {
  const router = useRouter()
  const [isLoading, setIsLoading] = useState(false)

  useEffect(() => {
    // Check if user is already authenticated (would check with auth provider in real app)
    const hasVisited = localStorage.getItem("hasVisited")
    if (!hasVisited && new URL(window.location.href).pathname === "/") {
      localStorage.setItem("hasVisited", "true")
    }
  }, [])

  const handleGoogleAuth = async () => {
    setIsLoading(true)
    // This would integrate with Google OAuth
    // For now, redirect to home after a delay
    setTimeout(() => {
      router.push("/dashboard")
      setIsLoading(false)
    }, 800)
  }

  return (
    <div className="min-h-screen flex items-center justify-center relative overflow-hidden">
      <div className="absolute inset-0 bg-gradient-to-br from-green-700 via-white to-orange-600">
        {/* Flag stripe pattern */}
        <div className="absolute inset-0">
          <div className="h-full w-2/5 bg-green-700 opacity-20"></div>
          <div className="absolute inset-y-0 right-0 w-3/5 bg-white opacity-10"></div>
        </div>

        {/* Animated overlay circles */}
        <div className="absolute top-10 right-20 w-32 h-32 bg-green-600 rounded-full mix-blend-overlay opacity-20 animate-pulse"></div>
        <div
          className="absolute bottom-20 left-10 w-40 h-40 bg-orange-500 rounded-full mix-blend-overlay opacity-20 animate-pulse"
          style={{ animationDelay: "1s" }}
        ></div>
      </div>

      {/* Content */}
      <div className="relative z-10 container mx-auto px-4 text-center max-w-md">
        <div className="mb-8 flex justify-center">
          <div className="text-6xl animate-bounce" style={{ animationDuration: "2s" }}>
            ⭐
          </div>
        </div>

        {/* Branding */}
        <div className="mb-8 space-y-3">
          <h1 className="text-4xl font-bold text-white drop-shadow-lg">KP Sahulat</h1>
          <h2 className="text-2xl font-bold text-white drop-shadow-lg">Bazaar</h2>
          <p className="text-white/90 text-sm drop-shadow-md">روزانہ سرکاری نرخ نامہ</p>
        </div>

        {/* Tagline */}
        <div className="mb-12 space-y-2">
          <p className="text-white font-semibold drop-shadow-md">Government Price Monitoring</p>
          <p className="text-white/80 text-sm drop-shadow-md">منصفانہ نرخوں کی نگرانی</p>
        </div>

        <div className="space-y-3">
          <Button
            onClick={handleGoogleAuth}
            disabled={isLoading}
            className="w-full bg-white text-green-700 hover:bg-white/90 font-bold py-6 text-base"
          >
            {isLoading ? "Connecting..." : "Continue with Google"}
          </Button>

          <Link href="/home" className="block">
            <Button
              variant="outline"
              className="w-full border-white text-white hover:bg-white/10 font-semibold py-6 text-base bg-transparent"
            >
              Skip for Now
            </Button>
          </Link>
        </div>

        {/* Government badge */}
        <div className="mt-8 pt-6 border-t border-white/30">
          <p className="text-white/70 text-xs">✓ Government of Khyber Pakhtunkhwa Official Platform</p>
        </div>
      </div>
    </div>
  )
}
