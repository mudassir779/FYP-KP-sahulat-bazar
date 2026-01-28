"use client"

import { Download, Apple } from "lucide-react"
import { Button } from "@/components/ui/button"
import { Card } from "@/components/ui/card"

interface AppCTAProps {
  language: "en" | "ur"
}

export default function AppCTA({ language }: AppCTAProps) {
  return (
    <section className="mb-8">
      <Card className="bg-gradient-to-r from-primary/10 to-accent/10 p-6 border-primary/20">
        <h3 className="text-lg font-bold mb-2">{language === "en" ? "Download Our App" : "ہماری ایپ ڈاؤن لوڈ کریں"}</h3>
        <p className="text-sm text-muted-foreground mb-4">
          {language === "en"
            ? "Get instant notifications for price updates and complaint status"
            : "قیمت کی تبدیلیوں اور شکایت کی حالت کے لیے فوری اطلاعات حاصل کریں"}
        </p>
        <div className="flex gap-3">
          <Button className="bg-primary text-primary-foreground hover:bg-primary/90 flex-1">
            <Download className="w-4 h-4" />
            {language === "en" ? "Google Play" : "گوگل پلے"}
          </Button>
          <Button variant="outline" className="flex-1 bg-transparent">
            <Apple className="w-4 h-4" />
            {language === "en" ? "App Store" : "ایپ سٹور"}
          </Button>
        </div>
      </Card>
    </section>
  )
}
