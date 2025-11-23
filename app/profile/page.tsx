"use client"

import { useState, useEffect } from "react"
import Header from "@/components/header"
import BottomNav from "@/components/bottom-nav"
import { Card } from "@/components/ui/card"
import { Button } from "@/components/ui/button"
import { Input } from "@/components/ui/input"
import { Label } from "@/components/ui/label"
import { Switch } from "@/components/ui/switch"
import { Tabs, TabsContent, TabsList, TabsTrigger } from "@/components/ui/tabs"
import { Dialog, DialogContent, DialogHeader, DialogTitle, DialogTrigger, DialogFooter } from "@/components/ui/dialog"
import { Package, AlertCircle, Heart, Clock, MapPin, ChevronRight, Pencil, Plus, Trash2 } from "lucide-react"

export default function ProfilePage() {
  const [language, setLanguage] = useState<"en" | "ur">("en")

  // User Profile State
  const [profile, setProfile] = useState({
    name: "John Doe",
    phone: "+92 300 1234567",
    city: "Peshawar, KP"
  })
  const [isEditingProfile, setIsEditingProfile] = useState(false)
  const [editForm, setEditForm] = useState(profile)

  // Addresses State
  const [addresses, setAddresses] = useState([
    { id: 1, label: "Home", address: "House 123, Street 4, Hayatabad, Peshawar" },
    { id: 2, label: "Office", address: "Office 404, Deans Trade Center, Peshawar" }
  ])
  const [showAddressModal, setShowAddressModal] = useState(false)
  const [newAddress, setNewAddress] = useState({ label: "", address: "" })

  // Notifications State
  const [notifications, setNotifications] = useState({
    orders: true,
    promotions: false,
    updates: true
  })
  const [showNotifModal, setShowNotifModal] = useState(false)

  // Load data from LocalStorage on mount
  useEffect(() => {
    const savedProfile = localStorage.getItem("userProfile")
    if (savedProfile) setProfile(JSON.parse(savedProfile))

    const savedAddresses = localStorage.getItem("userAddresses")
    if (savedAddresses) setAddresses(JSON.parse(savedAddresses))

    const savedNotifs = localStorage.getItem("userNotifications")
    if (savedNotifs) setNotifications(JSON.parse(savedNotifs))
  }, [])

  // Mock Data
  const orders = [
    { id: "ORD-001", date: "2024-02-20", status: "Delivered", total: 1250, items: 5 },
    { id: "ORD-002", date: "2024-02-15", status: "Cancelled", total: 850, items: 3 },
  ]

  const complaints = [
    { id: "CMP-101", date: "2024-02-18", status: "In Progress", subject: "Overpricing in Saddar" },
    { id: "CMP-102", date: "2024-01-10", status: "Resolved", subject: "Expired items" },
  ]

  const savedItems = [
    { name: "Tomatoes", price: 80, unit: "kg" },
    { name: "Sugar", price: 85, unit: "kg" },
    { name: "Chicken", price: 280, unit: "kg" },
  ]

  const handleSaveProfile = () => {
    setProfile(editForm)
    localStorage.setItem("userProfile", JSON.stringify(editForm))
    setIsEditingProfile(false)
  }

  const handleAddAddress = () => {
    if (newAddress.label && newAddress.address) {
      const updatedAddresses = [...addresses, { id: Date.now(), ...newAddress }]
      setAddresses(updatedAddresses)
      localStorage.setItem("userAddresses", JSON.stringify(updatedAddresses))
      setNewAddress({ label: "", address: "" })
      setShowAddressModal(false)
    }
  }

  const handleDeleteAddress = (id: number) => {
    const updatedAddresses = addresses.filter(a => a.id !== id)
    setAddresses(updatedAddresses)
    localStorage.setItem("userAddresses", JSON.stringify(updatedAddresses))
  }

  const handleToggleNotification = (key: keyof typeof notifications, value: boolean) => {
    const updatedNotifs = { ...notifications, [key]: value }
    setNotifications(updatedNotifs)
    localStorage.setItem("userNotifications", JSON.stringify(updatedNotifs))
  }

  return (
    <div className="min-h-screen bg-background pb-24">
      <Header language={language} setLanguage={setLanguage} />

      <main className="container mx-auto max-w-4xl px-4 py-6">
        {/* User Info Card */}
        <Card className="p-6 mb-6 bg-gradient-to-r from-green-600 to-green-700 text-white border-none relative overflow-hidden">
          <div className="flex items-center gap-4 relative z-10">
            <div className="w-16 h-16 rounded-full bg-white/20 flex items-center justify-center text-2xl font-bold border-2 border-white/30">
              {profile.name.split(' ').map(n => n[0]).join('').substring(0, 2)}
            </div>
            <div className="flex-1">
              <h2 className="text-xl font-bold">{profile.name}</h2>
              <p className="text-white/80 text-sm">{profile.phone}</p>
              <p className="text-white/80 text-sm">{profile.city}</p>
            </div>
            <Button
              size="icon"
              variant="ghost"
              className="text-white hover:bg-white/20 rounded-full"
              onClick={() => {
                setEditForm(profile)
                setIsEditingProfile(true)
              }}
            >
              <Pencil className="w-5 h-5" />
            </Button>
          </div>

          {/* Decorative circles */}
          <div className="absolute top-0 right-0 w-32 h-32 bg-white/10 rounded-full -translate-y-1/2 translate-x-1/2 blur-2xl"></div>
          <div className="absolute bottom-0 left-0 w-24 h-24 bg-black/10 rounded-full translate-y-1/2 -translate-x-1/2 blur-xl"></div>
        </Card>

        {/* Dashboard Tabs */}
        <Tabs defaultValue="orders" className="w-full">
          <TabsList className="grid w-full grid-cols-3 mb-4">
            <TabsTrigger value="orders">{language === "en" ? "Orders" : "آرڈرز"}</TabsTrigger>
            <TabsTrigger value="complaints">{language === "en" ? "Complaints" : "شکایات"}</TabsTrigger>
            <TabsTrigger value="saved">{language === "en" ? "Saved" : "محفوظ"}</TabsTrigger>
          </TabsList>

          {/* Orders Tab */}
          <TabsContent value="orders" className="space-y-4">
            {orders.map((order) => (
              <Card key={order.id} className="p-4 hover:shadow-md transition-shadow border-l-4 border-l-green-600">
                <div className="flex justify-between items-start mb-2">
                  <div>
                    <h3 className="font-bold text-green-700">{order.id}</h3>
                    <p className="text-xs text-muted-foreground">{order.date}</p>
                  </div>
                  <span className={`px-2 py-1 rounded-full text-xs font-semibold ${order.status === "Delivered" ? "bg-green-100 text-green-700" : "bg-red-100 text-red-700"
                    }`}>
                    {order.status}
                  </span>
                </div>
                <div className="flex justify-between items-center text-sm">
                  <div className="flex items-center gap-1 text-muted-foreground">
                    <Package className="w-4 h-4" />
                    <span>{order.items} Items</span>
                  </div>
                  <span className="font-bold text-lg">Rs {order.total}</span>
                </div>
              </Card>
            ))}
          </TabsContent>

          {/* Complaints Tab */}
          <TabsContent value="complaints" className="space-y-4">
            {complaints.map((complaint) => (
              <Card key={complaint.id} className="p-4 hover:shadow-md transition-shadow">
                <div className="flex justify-between items-start mb-2">
                  <div className="flex items-center gap-2">
                    <AlertCircle className="w-4 h-4 text-orange-500" />
                    <h3 className="font-bold">{complaint.id}</h3>
                  </div>
                  <span className={`px-2 py-1 rounded-full text-xs font-semibold ${complaint.status === "Resolved" ? "bg-green-100 text-green-700" : "bg-yellow-100 text-yellow-700"
                    }`}>
                    {complaint.status}
                  </span>
                </div>
                <p className="text-sm font-medium mb-1">{complaint.subject}</p>
                <p className="text-xs text-muted-foreground">{complaint.date}</p>
              </Card>
            ))}
          </TabsContent>

          {/* Saved Items Tab */}
          <TabsContent value="saved" className="space-y-4">
            {savedItems.map((item, idx) => (
              <Card key={idx} className="p-4 flex justify-between items-center hover:shadow-md transition-shadow">
                <div className="flex items-center gap-3">
                  <div className="p-2 bg-green-50 rounded-lg">
                    <Heart className="w-5 h-5 text-green-600 fill-green-600" />
                  </div>
                  <div>
                    <h3 className="font-bold">{item.name}</h3>
                    <p className="text-xs text-muted-foreground">per {item.unit}</p>
                  </div>
                </div>
                <p className="font-bold text-green-700">Rs {item.price}</p>
              </Card>
            ))}
          </TabsContent>
        </Tabs>

        {/* Quick Actions */}
        <div className="mt-8 space-y-2">
          <h3 className="font-bold text-lg mb-4">{language === "en" ? "Settings" : "ترتیبات"}</h3>

          <Button
            variant="outline"
            className="w-full justify-between h-12 hover:bg-green-50 hover:text-green-700 hover:border-green-200"
            onClick={() => setShowAddressModal(true)}
          >
            <span className="flex items-center gap-2">
              <MapPin className="w-4 h-4" /> {language === "en" ? "Manage Addresses" : "پتے کا انتظام"}
            </span>
            <ChevronRight className="w-4 h-4 text-muted-foreground" />
          </Button>

          <Button
            variant="outline"
            className="w-full justify-between h-12 hover:bg-green-50 hover:text-green-700 hover:border-green-200"
            onClick={() => setShowNotifModal(true)}
          >
            <span className="flex items-center gap-2">
              <Clock className="w-4 h-4" /> {language === "en" ? "Notification Preferences" : "اطلاعات کی ترجیحات"}
            </span>
            <ChevronRight className="w-4 h-4 text-muted-foreground" />
          </Button>
        </div>
      </main>

      {/* Edit Profile Modal */}
      <Dialog open={isEditingProfile} onOpenChange={setIsEditingProfile}>
        <DialogContent>
          <DialogHeader>
            <DialogTitle>{language === "en" ? "Edit Profile" : "پروفائل میں ترمیم کریں"}</DialogTitle>
          </DialogHeader>
          <div className="space-y-4 py-4">
            <div className="space-y-2">
              <Label>Full Name</Label>
              <Input
                value={editForm.name}
                onChange={(e) => setEditForm({ ...editForm, name: e.target.value })}
              />
            </div>
            <div className="space-y-2">
              <Label>Phone Number</Label>
              <Input
                value={editForm.phone}
                onChange={(e) => setEditForm({ ...editForm, phone: e.target.value })}
              />
            </div>
            <div className="space-y-2">
              <Label>City</Label>
              <Input
                value={editForm.city}
                onChange={(e) => setEditForm({ ...editForm, city: e.target.value })}
              />
            </div>
          </div>
          <DialogFooter>
            <Button variant="outline" onClick={() => setIsEditingProfile(false)}>Cancel</Button>
            <Button className="bg-green-600 hover:bg-green-700" onClick={handleSaveProfile}>Save Changes</Button>
          </DialogFooter>
        </DialogContent>
      </Dialog>

      {/* Manage Addresses Modal */}
      <Dialog open={showAddressModal} onOpenChange={setShowAddressModal}>
        <DialogContent className="max-w-md">
          <DialogHeader>
            <DialogTitle>{language === "en" ? "Manage Addresses" : "پتے کا انتظام"}</DialogTitle>
          </DialogHeader>
          <div className="space-y-4 py-4">
            {addresses.map((addr) => (
              <div key={addr.id} className="flex justify-between items-center p-3 border rounded-lg bg-muted/20">
                <div>
                  <p className="font-bold text-sm">{addr.label}</p>
                  <p className="text-xs text-muted-foreground">{addr.address}</p>
                </div>
                <Button size="icon" variant="ghost" className="text-red-500 hover:text-red-600 hover:bg-red-50" onClick={() => handleDeleteAddress(addr.id)}>
                  <Trash2 className="w-4 h-4" />
                </Button>
              </div>
            ))}

            <div className="pt-4 border-t space-y-3">
              <p className="text-sm font-semibold">Add New Address</p>
              <Input
                placeholder="Label (e.g. Home, Office)"
                value={newAddress.label}
                onChange={(e) => setNewAddress({ ...newAddress, label: e.target.value })}
              />
              <Input
                placeholder="Full Address"
                value={newAddress.address}
                onChange={(e) => setNewAddress({ ...newAddress, address: e.target.value })}
              />
              <Button className="w-full bg-green-600 hover:bg-green-700" onClick={handleAddAddress}>
                <Plus className="w-4 h-4 mr-2" /> Add Address
              </Button>
            </div>
          </div>
        </DialogContent>
      </Dialog>

      {/* Notification Preferences Modal */}
      <Dialog open={showNotifModal} onOpenChange={setShowNotifModal}>
        <DialogContent>
          <DialogHeader>
            <DialogTitle>{language === "en" ? "Notification Preferences" : "اطلاعات کی ترجیحات"}</DialogTitle>
          </DialogHeader>
          <div className="space-y-6 py-4">
            <div className="flex items-center justify-between">
              <div className="space-y-0.5">
                <Label className="text-base">Order Updates</Label>
                <p className="text-xs text-muted-foreground">Receive updates about your order status</p>
              </div>
              <Switch
                checked={notifications.orders}
                onCheckedChange={(checked) => handleToggleNotification('orders', checked)}
              />
            </div>
            <div className="flex items-center justify-between">
              <div className="space-y-0.5">
                <Label className="text-base">Promotions</Label>
                <p className="text-xs text-muted-foreground">Receive emails about new sales</p>
              </div>
              <Switch
                checked={notifications.promotions}
                onCheckedChange={(checked) => handleToggleNotification('promotions', checked)}
              />
            </div>
            <div className="flex items-center justify-between">
              <div className="space-y-0.5">
                <Label className="text-base">Price Alerts</Label>
                <p className="text-xs text-muted-foreground">Get notified when prices change</p>
              </div>
              <Switch
                checked={notifications.updates}
                onCheckedChange={(checked) => handleToggleNotification('updates', checked)}
              />
            </div>
          </div>
          <DialogFooter>
            <Button className="w-full bg-green-600 hover:bg-green-700" onClick={() => setShowNotifModal(false)}>Done</Button>
          </DialogFooter>
        </DialogContent>
      </Dialog>

      <BottomNav language={language} />
    </div>
  )
}
