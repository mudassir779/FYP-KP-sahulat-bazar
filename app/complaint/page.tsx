"use client"

import { useState } from "react"
import Header from "@/components/header"
import BottomNav from "@/components/bottom-nav"
import { Card } from "@/components/ui/card"
import { Button } from "@/components/ui/button"
import { Input } from "@/components/ui/input"
import { AlertCircle, MapPin, Upload, CheckCircle2 } from "lucide-react"

const COMPLAINT_TYPES = [
  { value: "overpricing", label: { en: "Overpricing", ur: "زیادہ قیمت" } },
  { value: "fraud", label: { en: "Fraud/Malpractice", ur: "دھوکہ" } },
  { value: "quality", label: { en: "Quality Issue", ur: "معیار میں مسئلہ" } },
  { value: "weights", label: { en: "Incorrect Weights", ur: "غلط وزن" } },
]

export default function ComplaintPage() {
  const [language, setLanguage] = useState<"en" | "ur">("en")
  const [step, setStep] = useState(1)
  const [formData, setFormData] = useState({
    type: "",
    shopName: "",
    location: "",
    photo: null as string | null,
    description: "",
  })
  const [submitted, setSubmitted] = useState(false)
  const [complaintId, setComplaintId] = useState("")

  const handleTypeSelect = (type: string) => {
    setFormData({ ...formData, type })
    setStep(2)
  }

  const handleSubmit = () => {
    const id = "CMPLT" + Math.random().toString(36).substr(2, 9).toUpperCase()
    setComplaintId(id)
    setSubmitted(true)
  }

  if (submitted) {
    return (
      <div className="min-h-screen bg-background pb-24">
        <Header language={language} setLanguage={setLanguage} />

        <main className="container mx-auto max-w-4xl px-4 py-8 min-h-[70vh] flex items-center justify-center">
          <div className="w-full max-w-md space-y-6">
            {/* Success Icon */}
            <div className="flex justify-center">
              <div
                className="w-24 h-24 rounded-full border-4 border-primary bg-primary/10 flex items-center justify-center animate-bounce"
                style={{ animationDuration: "1s" }}
              >
                <CheckCircle2 className="w-16 h-16 text-primary" />
              </div>
            </div>

            {/* Success Message */}
            <div className="text-center space-y-2">
              <h2 className="text-3xl font-bold text-foreground">
                {language === "en" ? "Complaint Submitted!" : "شکایت جمع ہوگئی!"}
              </h2>
              <p className="text-muted-foreground text-base leading-relaxed">
                {language === "en"
                  ? "Your complaint has been received and will be reviewed by our team."
                  : "آپ کی شکایت موصول ہوگئی اور ہماری ٹیم اس پر غور کرے گی۔"}
              </p>
            </div>

            {/* Complaint ID Box */}
            <Card className="bg-gradient-to-br from-green-50 to-green-100 border-2 border-primary p-6 text-center">
              <p className="text-xs font-semibold text-muted-foreground mb-2 uppercase tracking-wider">
                {language === "en" ? "Complaint ID" : "شکایت ID"}
              </p>
              <p className="font-mono font-bold text-2xl text-primary tracking-wider">{complaintId}</p>
            </Card>

            {/* Tracking Info */}
            <div className="bg-green-50 border border-green-200 rounded-lg p-4 text-center">
              <p className="text-sm text-muted-foreground">
                {language === "en"
                  ? "Track your complaint status anytime using this ID"
                  : "اس ID کو استعمال کر کے اپنی شکایت کی حالت جانچیں"}
              </p>
            </div>

            {/* Action Buttons */}
            <div className="space-y-3">
              <Button
                onClick={() => {
                  setSubmitted(false)
                  setStep(1)
                  setFormData({ type: "", shopName: "", location: "", photo: null, description: "" })
                }}
                className="w-full py-6 text-base font-semibold"
              >
                {language === "en" ? "File Another Complaint" : "ایک اور شکایت درج کریں"}
              </Button>

              <Button
                variant="outline"
                onClick={() => (window.location.href = "/home")}
                className="w-full py-6 text-base font-semibold"
              >
                {language === "en" ? "Back to Home" : "گھر واپس جائیں"}
              </Button>
            </div>
          </div>
        </main>
        <BottomNav language={language} />
      </div>
    )
  }

  return (
    <div className="min-h-screen bg-background pb-24">
      <Header language={language} setLanguage={setLanguage} />

      <main className="container mx-auto max-w-4xl px-4 py-6">
        <h2 className="text-2xl font-bold mb-4">{language === "en" ? "File Complaint" : "شکایت درج کریں"}</h2>

        {/* Step Indicator */}
        <div className="flex gap-2 mb-6">
          {[1, 2, 3].map((s) => (
            <div
              key={s}
              className={`h-2 flex-1 rounded-full transition-colors ${s <= step ? "bg-primary" : "bg-muted"}`}
            />
          ))}
        </div>

        {/* Step 1: Complaint Type */}
        {step === 1 && (
          <div>
            <h3 className="font-bold mb-4">{language === "en" ? "Select Issue Type" : "مسئلے کی قسم منتخب کریں"}</h3>
            <div className="grid gap-3">
              {COMPLAINT_TYPES.map((type) => (
                <Card
                  key={type.value}
                  className="p-4 cursor-pointer hover:border-primary transition-colors"
                  onClick={() => handleTypeSelect(type.value)}
                >
                  <div className="flex items-center gap-3">
                    <AlertCircle className="w-5 h-5 text-primary" />
                    <span className="font-semibold">{type.label[language]}</span>
                  </div>
                </Card>
              ))}
            </div>
          </div>
        )}

        {/* Step 2: Shop Details */}
        {step === 2 && (
          <div className="space-y-4">
            <div>
              <label className="text-sm font-semibold mb-2 block">
                {language === "en" ? "Shop Name" : "دکان کا نام"}
              </label>
              <Input
                placeholder={language === "en" ? "Enter shop name" : "دکان کا نام درج کریں"}
                value={formData.shopName}
                onChange={(e) => setFormData({ ...formData, shopName: e.target.value })}
              />
            </div>

            <div>
              <label className="text-sm font-semibold mb-2 block flex items-center gap-2">
                <MapPin className="w-4 h-4" />
                {language === "en" ? "Location" : "مقام"}
              </label>
              <Input
                placeholder={language === "en" ? "Area/Street" : "علاقہ/سڑک"}
                value={formData.location}
                onChange={(e) => setFormData({ ...formData, location: e.target.value })}
              />
            </div>

            <div className="flex gap-2">
              <Button variant="outline" onClick={() => setStep(1)} className="flex-1">
                {language === "en" ? "Back" : "واپس"}
              </Button>
              <Button onClick={() => setStep(3)} disabled={!formData.shopName || !formData.location} className="flex-1">
                {language === "en" ? "Next" : "آگے"}
              </Button>
            </div>
          </div>
        )}

        {/* Step 3: Photo & Description */}
        {step === 3 && (
          <div className="space-y-4">
            <div className="border-2 border-dashed border-muted rounded-lg p-8 text-center cursor-pointer hover:border-primary transition-colors">
              <Upload className="w-8 h-8 text-muted-foreground mx-auto mb-2" />
              <p className="font-semibold mb-1">
                {language === "en" ? "Upload Evidence Photo" : "ثبوت کی تصویر اپ لوڈ کریں"}
              </p>
              <p className="text-xs text-muted-foreground">
                {language === "en" ? "Price board or product" : "قیمت کی تخت یا سامان"}
              </p>
            </div>

            <div>
              <label className="text-sm font-semibold mb-2 block">{language === "en" ? "Description" : "تفصیل"}</label>
              <textarea
                className="w-full p-3 border border-border rounded-lg resize-none"
                rows={4}
                placeholder={language === "en" ? "Describe the issue..." : "مسئلے کی تفصیل دیں..."}
                value={formData.description}
                onChange={(e) => setFormData({ ...formData, description: e.target.value })}
              />
            </div>

            <div className="flex gap-2">
              <Button variant="outline" onClick={() => setStep(2)} className="flex-1">
                {language === "en" ? "Back" : "واپس"}
              </Button>
              <Button onClick={handleSubmit} disabled={!formData.description} className="flex-1">
                {language === "en" ? "Submit Complaint" : "شکایت جمع کریں"}
              </Button>
            </div>
          </div>
        )}
      </main>

      <BottomNav language={language} />
    </div>
  )
}
