"use client"

import type React from "react"
import { useState, useEffect } from "react"
import { useRouter } from "next/navigation"
import Header from "@/components/header"
import BottomNav from "@/components/bottom-nav"
import { Card } from "@/components/ui/card"
import { Button } from "@/components/ui/button"
import { Tabs, TabsContent, TabsList, TabsTrigger } from "@/components/ui/tabs"
import { Input } from "@/components/ui/input"
import { MapPin, Phone, Mail, Star, CheckCircle, AlertCircle, Edit, LogOut, X, Upload } from "lucide-react"

export default function ProfilePage() {
  const [language, setLanguage] = useState<"en" | "ur">("en")
  const [activeTab, setActiveTab] = useState("user")
  const [isEditingProfile, setIsEditingProfile] = useState(false)
  const [profileImage, setProfileImage] = useState("AA")
  const router = useRouter()

  const [userProfile, setUserProfile] = useState({
    name: "Ahmed Ali",
    email: "ahmed@example.com",
    phone: "+92-300-1234567",
    city: "Peshawar",
    joinDate: "March 2024",
    complaintsFiled: 12,
    complaintsResolved: 10,
    avatar: "AA",
  })

  const [editForm, setEditForm] = useState(userProfile)

  useEffect(() => {
    const savedProfile = localStorage.getItem("userProfile")
    const savedProfileImage = localStorage.getItem("profileImage")

    if (savedProfile) {
      const parsedProfile = JSON.parse(savedProfile)
      setUserProfile(parsedProfile)
      setEditForm(parsedProfile)
    }

    if (savedProfileImage) {
      setProfileImage(savedProfileImage)
    }
  }, [])

  // Mock shop profile data
  const shopProfile = {
    name: "Al-Baraka Super Store",
    owner: "Muhammad Hassan",
    phone: "+92-300-9876543",
    address: "Main Bazaar, Peshawar",
    email: "albaraka@shop.com",
    status: "Verified",
    rating: 4.5,
    reviews: 128,
    violations: 0,
    verifiedDate: "January 2024",
  }

  const handleProfileImageUpload = (e: React.ChangeEvent<HTMLInputElement>) => {
    const file = e.target.files?.[0]
    if (file) {
      const reader = new FileReader()
      reader.onload = (event) => {
        const imageData = event.target?.result as string
        setProfileImage(imageData)
        localStorage.setItem("profileImage", imageData)
      }
      reader.readAsDataURL(file)
    }
  }

  const handleSaveProfile = () => {
    setUserProfile(editForm)
    setIsEditingProfile(false)

    localStorage.setItem("userProfile", JSON.stringify(editForm))
  }

  const handleLogout = () => {
    localStorage.removeItem("authToken")
    router.push("/login")
  }

  return (
    <div className="min-h-screen bg-background pb-24">
      <Header language={language} setLanguage={setLanguage} />

      <main className="container mx-auto max-w-4xl px-4 py-6">
        <Tabs value={activeTab} onValueChange={setActiveTab} className="w-full">
          <TabsList className="grid w-full grid-cols-2 mb-6">
            <TabsTrigger value="user">{language === "en" ? "My Profile" : "میرا پروفائل"}</TabsTrigger>
            <TabsTrigger value="shop">{language === "en" ? "My Shop" : "میری دکان"}</TabsTrigger>
          </TabsList>

          {/* User Profile Tab */}
          <TabsContent value="user" className="space-y-4">
            {!isEditingProfile ? (
              <Card className="p-6 border-l-4 border-l-green-600">
                <div className="flex items-start justify-between mb-6">
                  <div className="flex items-center gap-4">
                    <div className="w-16 h-16 bg-green-600 text-white rounded-full flex items-center justify-center text-2xl font-bold overflow-hidden">
                      {typeof profileImage === "string" && profileImage.startsWith("data:") ? (
                        <img
                          src={profileImage || "/placeholder.svg"}
                          alt="Profile"
                          className="w-full h-full object-cover"
                        />
                      ) : (
                        userProfile.avatar
                      )}
                    </div>
                    <div>
                      <h2 className="text-2xl font-bold">{userProfile.name}</h2>
                      <p className="text-sm text-muted-foreground">
                        {language === "en" ? "Member since" : "رکن بنے ہوئے"} {userProfile.joinDate}
                      </p>
                    </div>
                  </div>
                  <Button
                    onClick={() => setIsEditingProfile(true)}
                    variant="outline"
                    size="sm"
                    className="gap-2 border-green-600 text-green-600 hover:bg-green-50"
                  >
                    <Edit className="w-4 h-4" />
                    {language === "en" ? "Edit" : "ترمیم"}
                  </Button>
                </div>

                <div className="grid grid-cols-1 gap-3 mb-6">
                  <div className="flex items-center gap-2 text-sm">
                    <Mail className="w-4 h-4 text-green-600" />
                    <span>{userProfile.email}</span>
                  </div>
                  <div className="flex items-center gap-2 text-sm">
                    <Phone className="w-4 h-4 text-green-600" />
                    <span>{userProfile.phone}</span>
                  </div>
                  <div className="flex items-center gap-2 text-sm">
                    <MapPin className="w-4 h-4 text-green-600" />
                    <span>{userProfile.city}</span>
                  </div>
                </div>

                <div className="grid grid-cols-2 gap-4 pt-4 border-t">
                  <div className="text-center p-4 bg-green-50 rounded-lg">
                    <p className="text-2xl font-bold text-green-700">{userProfile.complaintsFiled}</p>
                    <p className="text-xs text-muted-foreground">
                      {language === "en" ? "Complaints Filed" : "شکایات درج کی"}
                    </p>
                  </div>
                  <div className="text-center p-4 bg-green-50 rounded-lg">
                    <p className="text-2xl font-bold text-green-700">{userProfile.complaintsResolved}</p>
                    <p className="text-xs text-muted-foreground">{language === "en" ? "Resolved" : "حل شدہ"}</p>
                  </div>
                </div>
              </Card>
            ) : (
              /* Added edit profile form */
              <Card className="p-6 border-l-4 border-l-green-600">
                <div className="flex items-center justify-between mb-6">
                  <h3 className="text-lg font-bold">{language === "en" ? "Edit Profile" : "پروفائل میں ترمیم"}</h3>
                  <Button variant="ghost" size="sm" onClick={() => setIsEditingProfile(false)}>
                    <X className="w-4 h-4" />
                  </Button>
                </div>

                <div className="space-y-4">
                  {/* Profile Image Upload */}
                  <div className="flex flex-col items-center gap-4 mb-6">
                    <div className="w-20 h-20 bg-green-600 text-white rounded-full flex items-center justify-center text-2xl font-bold overflow-hidden">
                      {typeof profileImage === "string" && profileImage.startsWith("data:") ? (
                        <img
                          src={profileImage || "/placeholder.svg"}
                          alt="Profile"
                          className="w-full h-full object-cover"
                        />
                      ) : (
                        editForm.avatar
                      )}
                    </div>
                    <label className="flex items-center gap-2 px-4 py-2 bg-green-50 text-green-600 rounded-lg cursor-pointer hover:bg-green-100 transition">
                      <Upload className="w-4 h-4" />
                      <span className="text-sm">{language === "en" ? "Change Photo" : "تصویر تبدیل کریں"}</span>
                      <input type="file" accept="image/*" onChange={handleProfileImageUpload} className="hidden" />
                    </label>
                  </div>

                  <div>
                    <label className="text-sm font-semibold text-muted-foreground mb-1 block">
                      {language === "en" ? "Full Name" : "مکمل نام"}
                    </label>
                    <Input
                      value={editForm.name}
                      onChange={(e) => setEditForm({ ...editForm, name: e.target.value })}
                      className="border-green-200"
                    />
                  </div>

                  <div>
                    <label className="text-sm font-semibold text-muted-foreground mb-1 block">
                      {language === "en" ? "Email" : "ای میل"}
                    </label>
                    <Input
                      type="email"
                      value={editForm.email}
                      onChange={(e) => setEditForm({ ...editForm, email: e.target.value })}
                      className="border-green-200"
                    />
                  </div>

                  <div>
                    <label className="text-sm font-semibold text-muted-foreground mb-1 block">
                      {language === "en" ? "Phone" : "فون"}
                    </label>
                    <Input
                      value={editForm.phone}
                      onChange={(e) => setEditForm({ ...editForm, phone: e.target.value })}
                      className="border-green-200"
                    />
                  </div>

                  <div>
                    <label className="text-sm font-semibold text-muted-foreground mb-1 block">
                      {language === "en" ? "City" : "شہر"}
                    </label>
                    <Input
                      value={editForm.city}
                      onChange={(e) => setEditForm({ ...editForm, city: e.target.value })}
                      className="border-green-200"
                    />
                  </div>

                  <div className="flex gap-3 mt-6 pt-4 border-t">
                    <Button onClick={handleSaveProfile} className="flex-1 bg-green-600 hover:bg-green-700">
                      {language === "en" ? "Save Changes" : "تبدیلیاں محفوظ کریں"}
                    </Button>
                    <Button onClick={() => setIsEditingProfile(false)} variant="outline" className="flex-1">
                      {language === "en" ? "Cancel" : "منسوخ کریں"}
                    </Button>
                  </div>
                </div>
              </Card>
            )}

            <Button
              onClick={handleLogout}
              className="w-full bg-green-600 hover:bg-green-700 text-white gap-2 font-semibold"
            >
              <LogOut className="w-4 h-4" />
              {language === "en" ? "Logout" : "لاگ آؤٹ"}
            </Button>
          </TabsContent>

          {/* Shop Profile Tab */}
          <TabsContent value="shop" className="space-y-4">
            <Card className="p-6 border-l-4 border-l-green-600">
              <div className="flex items-start justify-between mb-6">
                <div>
                  <h2 className="text-2xl font-bold">{shopProfile.name}</h2>
                  <p className="text-sm text-muted-foreground">
                    {language === "en" ? "Owner:" : "مالک:"} {shopProfile.owner}
                  </p>
                </div>
                <div className="flex items-center gap-1">
                  {shopProfile.status === "Verified" ? (
                    <CheckCircle className="w-5 h-5 text-green-600" />
                  ) : (
                    <AlertCircle className="w-5 h-5 text-yellow-600" />
                  )}
                  <span
                    className={`text-sm font-semibold ${shopProfile.status === "Verified" ? "text-green-600" : "text-yellow-600"}`}
                  >
                    {shopProfile.status}
                  </span>
                </div>
              </div>

              <div className="grid grid-cols-1 gap-3 mb-6">
                <div className="flex items-center gap-2 text-sm">
                  <MapPin className="w-4 h-4 text-green-600" />
                  <span>{shopProfile.address}</span>
                </div>
                <div className="flex items-center gap-2 text-sm">
                  <Phone className="w-4 h-4 text-green-600" />
                  <span>{shopProfile.phone}</span>
                </div>
                <div className="flex items-center gap-2 text-sm">
                  <Mail className="w-4 h-4 text-green-600" />
                  <span>{shopProfile.email}</span>
                </div>
              </div>

              <div className="grid grid-cols-3 gap-3 pt-4 border-t">
                <div className="text-center p-3 bg-green-50 rounded-lg">
                  <div className="flex items-center justify-center gap-1 mb-1">
                    <Star className="w-4 h-4 text-yellow-500" />
                    <p className="text-lg font-bold">{shopProfile.rating}</p>
                  </div>
                  <p className="text-xs text-muted-foreground">
                    {shopProfile.reviews} {language === "en" ? "reviews" : "تبصرے"}
                  </p>
                </div>
                <div className="text-center p-3 bg-green-50 rounded-lg">
                  <p className="text-lg font-bold text-green-700">{shopProfile.violations}</p>
                  <p className="text-xs text-muted-foreground">{language === "en" ? "Violations" : "خلاف ورزیاں"}</p>
                </div>
                <div className="text-center p-3 bg-green-50 rounded-lg">
                  <p className="text-xs font-semibold text-muted-foreground mb-1">
                    {language === "en" ? "Verified" : "تصدیق شدہ"}
                  </p>
                  <p className="text-xs">{shopProfile.verifiedDate}</p>
                </div>
              </div>
            </Card>

            <Button className="w-full bg-green-600 hover:bg-green-700" variant="default">
              {language === "en" ? "Manage Shop" : "دکان کا انتظام"}
            </Button>
          </TabsContent>
        </Tabs>
      </main>

      <BottomNav language={language} />
    </div>
  )
}
