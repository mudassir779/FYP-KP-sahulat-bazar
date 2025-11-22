"use client"

import { ShieldCheck, Volume2, Globe } from "lucide-react"
import { Button } from "@/components/ui/button"

interface HeaderProps {
  language: "en" | "ur"
  setLanguage: (lang: "en" | "ur") => void
}

export default function Header({ language, setLanguage }: HeaderProps) {
  return (
    <header className="sticky top-0 z-40 bg-primary text-primary-foreground border-b border-border shadow-md">
      <div className="container mx-auto max-w-4xl px-4 py-3 flex items-center justify-between">
        <div className="flex items-center gap-2">
          <div className="bg-primary-foreground p-2 rounded-lg">
            <ShieldCheck className="w-6 h-6 text-primary" />
          </div>
          <div>
            <h1 className="font-bold text-lg leading-tight">KP Sahulat</h1>
            <p className="text-xs opacity-90">{language === "en" ? "Price & Delivery" : "نرخ اور ڈیلیوری"}</p>
          </div>
        </div>

        <div className="flex items-center gap-2">
          <Button
            variant="ghost"
            size="icon"
            className="text-primary-foreground hover:bg-primary/90"
            onClick={() => setLanguage(language === "en" ? "ur" : "en")}
          >
            <Globe className="w-5 h-5" />
          </Button>
          <Button variant="ghost" size="icon" className="text-primary-foreground hover:bg-primary/90">
            <Volume2 className="w-5 h-5" />
          </Button>
        </div>
      </div>
    </header>
  )
}
