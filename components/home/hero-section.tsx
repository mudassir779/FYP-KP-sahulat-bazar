"use client"

interface HeroSectionProps {
  language: "en" | "ur"
}

export default function HeroSection({ language }: HeroSectionProps) {
  return (
    <section className="mt-6 mb-8">
      <div className="relative overflow-hidden bg-gradient-to-br from-green-700 via-primary to-green-600 rounded-2xl p-8 text-primary-foreground text-center space-y-4 border-2 border-amber-400/50">
        <div className="absolute inset-0 opacity-10 pointer-events-none">
          <div className="absolute top-0 left-0 w-1/3 h-full bg-white"></div>
          <div className="absolute top-0 right-0 w-2/3 h-full bg-orange-400"></div>
        </div>

        <div className="absolute top-4 right-4 text-3xl animate-spin" style={{ animationDuration: "20s" }}>
          ⭐
        </div>

        <div className="relative z-10 space-y-4">
          <div className="inline-block bg-green-600 text-white px-4 py-1 rounded-full text-sm font-semibold shadow-lg">
            ✓ Government Verified
          </div>
          <h2 className="text-3xl font-bold leading-tight text-pretty">
            {language === "en"
              ? "روزانہ سرکاری نرخ نامہ - شکایت - ہوم ڈیلیوری"
              : "Daily Price List • Complaints • Home Delivery"}
          </h2>
          <p className="text-primary-foreground/90 text-balance">
            {language === "en"
              ? "Monitor fair prices, file complaints with evidence, and order from verified shops"
              : "منصفانہ نرخوں کی نگرانی کریں، شکایات درج کریں، اور تصدیق شدہ دکانوں سے آرڈر کریں"}
          </p>
          <div className="flex gap-3 pt-4 justify-center">
            <button className="bg-white text-green-700 hover:bg-amber-300 text-primary font-bold py-2 px-6 rounded-lg transition-all transform hover:scale-105 flex items-center gap-2">
              {language === "en" ? "Get Started" : "شروع کریں"}
              <span>→</span>
            </button>
          </div>
        </div>
      </div>
    </section>
  )
}
