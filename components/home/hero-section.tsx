"use client"

import Link from "next/link"

interface HeroSectionProps {
  language: "en" | "ur"
}

export default function HeroSection({ language }: HeroSectionProps) {
  return (
    <section className="mt-6 mb-8">
      <div className="relative overflow-hidden rounded-2xl p-8 text-white text-center space-y-4 border-4 border-l-white border-r-green-600 shadow-xl" style={{ background: 'linear-gradient(to right, #f5f5f5 33%, #0f6d3a 33%)' }}>
        {/* Crescent and Star */}
        <div className="absolute top-1/2 right-1/3 -translate-y-1/2 text-white text-9xl opacity-20 pointer-events-none">
          ☪
        </div>
        <div className="absolute top-1/3 right-1/4 text-white text-7xl opacity-20 pointer-events-none">
          ⭐
        </div>

        <div className="absolute top-4 right-4 text-2xl animate-bounce" style={{ animationDuration: "3s" }}>
          🇵🇰
        </div>

        <div className="relative z-10 space-y-4">
          <div className="inline-block bg-green-600 text-white px-4 py-1 rounded-full text-sm font-semibold shadow-lg">
            ✓ Government Verified
          </div>
          <h2 className="text-3xl font-bold leading-tight text-pretty text-white drop-shadow-lg" style={{ textShadow: '2px 2px 4px rgba(0,0,0,0.3)' }}>
            {language === "en"
              ? "روزانہ سرکاری نرخ نامہ - شکایت - ہوم ڈیلیوری"
              : "Daily Price List • Complaints • Home Delivery"}
          </h2>
          <p className="text-white text-balance font-medium drop-shadow-md" style={{ textShadow: '1px 1px 3px rgba(0,0,0,0.3)' }}>
            {language === "en"
              ? "Monitor fair prices, file complaints with evidence, and order from verified shops"
              : "منصفانہ نرخوں کی نگرانی کریں، شکایات درج کریں، اور تصدیق شدہ دکانوں سے آرڈر کریں"}
          </p>
          <div className="flex gap-3 pt-4 justify-center">
            <Link href="/prices" className="bg-white text-green-700 hover:bg-green-50 font-bold py-3 px-8 rounded-lg transition-all transform hover:scale-105 hover:shadow-xl active:scale-95 flex items-center gap-2 group">
              {language === "en" ? "Get Started" : "شروع کریں"}
              <span className="group-hover:translate-x-1 transition-transform">→</span>
            </Link>
          </div>
        </div>
      </div>
    </section>
  )
}
