"use client"

import { useState } from "react"
import Header from "@/components/header"
import BottomNav from "@/components/bottom-nav"
import { Card } from "@/components/ui/card"
import { Badge } from "@/components/ui/badge"
import { MapPin, Phone, Clock, Truck } from "lucide-react"

export default function OrderTrackingPage() {
  const [language, setLanguage] = useState<"en" | "ur">("en")

  const orderSteps = [
    { id: 1, title: language === "en" ? "Order Confirmed" : "آرڈر تصدیق شدہ", completed: true, icon: "✓" },
    { id: 2, title: language === "en" ? "Preparing Items" : "اشیاء تیار ہو رہی ہیں", completed: true, icon: "📦" },
    { id: 3, title: language === "en" ? "Out for Delivery" : "ڈیلیوری کے لیے روانہ", completed: true, icon: "🚚" },
    { id: 4, title: language === "en" ? "Delivered" : "ڈیلیور شدہ", completed: false, icon: "🏠" },
  ]

  const riderInfo = {
    name: "Muhammad Ali",
    phone: "+92-300-1234567",
    vehicle: "Green Bike • ABC-1234",
    eta: "12 mins",
    rating: 4.9,
  }

  return (
    <div className="min-h-screen bg-background pb-24">
      <Header language={language} setLanguage={setLanguage} />

      <main className="container mx-auto max-w-2xl px-4 py-6">
        <h1 className="text-2xl font-bold mb-2">{language === "en" ? "Track Your Order" : "اپنا آرڈر ٹریک کریں"}</h1>
        <p className="text-muted-foreground mb-6">ORD-ABC123XYZ</p>

        {/* Order Timeline */}
        <Card className="p-6 mb-6">
          <div className="space-y-4">
            {orderSteps.map((step, index) => (
              <div key={step.id} className="flex gap-4">
                <div className="flex flex-col items-center">
                  <div
                    className={`w-8 h-8 rounded-full flex items-center justify-center text-sm font-bold ${
                      step.completed ? "bg-green-600 text-white" : "bg-muted text-muted-foreground"
                    }`}
                  >
                    {step.icon}
                  </div>
                  {index < orderSteps.length - 1 && (
                    <div className={`w-0.5 h-12 ${step.completed ? "bg-green-600" : "bg-muted"}`}></div>
                  )}
                </div>
                <div className="flex-1 pt-1">
                  <p className={`font-semibold ${step.completed ? "text-foreground" : "text-muted-foreground"}`}>
                    {step.title}
                  </p>
                  {step.completed && <p className="text-xs text-muted-foreground mt-1">Completed</p>}
                </div>
              </div>
            ))}
          </div>
        </Card>

        {/* Rider Info */}
        <Card className="p-6 mb-6 bg-green-50 border-2 border-green-200">
          <h2 className="font-bold mb-4 flex items-center gap-2">
            <Truck className="w-5 h-5 text-green-600" />
            {language === "en" ? "Rider Information" : "رائیڈر کی معلومات"}
          </h2>
          <div className="space-y-3">
            <div className="flex justify-between items-center">
              <span className="font-semibold">{riderInfo.name}</span>
              <Badge className="bg-green-600">{riderInfo.rating} ⭐</Badge>
            </div>
            <div className="flex items-center gap-2 text-sm">
              <Phone className="w-4 h-4 text-green-600" />
              <span>{riderInfo.phone}</span>
            </div>
            <div className="flex items-center gap-2 text-sm">
              <Truck className="w-4 h-4 text-green-600" />
              <span>{riderInfo.vehicle}</span>
            </div>
            <div className="flex items-center gap-2 text-sm">
              <Clock className="w-4 h-4 text-green-600" />
              <span>
                {language === "en" ? "ETA" : "تخمینہ"}: {riderInfo.eta}
              </span>
            </div>
          </div>
        </Card>

        {/* Live Map Placeholder */}
        <Card className="p-6 mb-6 bg-muted flex flex-col items-center justify-center h-64">
          <MapPin className="w-12 h-12 text-green-600 mb-2 opacity-50" />
          <p className="text-muted-foreground text-center">{language === "en" ? "Live Map View" : "لائیو میپ ویو"}</p>
        </Card>

        {/* Delivery Address */}
        <Card className="p-6">
          <h3 className="font-bold mb-3 flex items-center gap-2">
            <MapPin className="w-5 h-5" />
            {language === "en" ? "Delivery Address" : "ڈیلیوری پتہ"}
          </h3>
          <p className="text-sm text-muted-foreground">House #123, Street 4, Sector F-11, Islamabad, Pakistan</p>
        </Card>
      </main>

      <BottomNav language={language} />
    </div>
  )
}
