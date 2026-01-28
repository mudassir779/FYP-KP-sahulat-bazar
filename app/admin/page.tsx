"use client"

import { useState } from "react"
import { Card } from "@/components/ui/card"
import { Button } from "@/components/ui/button"
import {
  LineChart,
  Line,
  PieChart,
  Pie,
  Cell,
  XAxis,
  YAxis,
  CartesianGrid,
  Tooltip,
  Legend,
  ResponsiveContainer,
} from "recharts"
import { AlertCircle, CheckCircle2, Clock, Store } from "lucide-react"

const COMPLAINT_DATA = [
  { date: "Mon", complaints: 42, resolved: 38 },
  { date: "Tue", complaints: 55, resolved: 48 },
  { date: "Wed", complaints: 48, resolved: 42 },
  { date: "Thu", complaints: 61, resolved: 55 },
  { date: "Fri", complaints: 73, resolved: 65 },
  { date: "Sat", complaints: 68, resolved: 58 },
  { date: "Sun", complaints: 52, resolved: 45 },
]

const CATEGORY_DATA = [
  { name: "Overpricing", value: 180, fill: "#D32F2F" },
  { name: "Quality", value: 95, fill: "#FFC107" },
  { name: "Fraud", value: 65, fill: "#FF9800" },
  { name: "Weights", value: 42, fill: "#4CAF50" },
]

const RECENT_COMPLAINTS = [
  { id: "CMPLT001", shop: "Ali Grocery", type: "Overpricing", status: "pending", date: "2 hours ago" },
  { id: "CMPLT002", shop: "Fresh Market", type: "Quality", status: "resolved", date: "4 hours ago" },
  { id: "CMPLT003", shop: "Bazaar Store", type: "Fraud", status: "investigating", date: "6 hours ago" },
]

export default function AdminDashboard() {
  const [language] = useState<"en" | "ur">("en")

  const getStatusColor = (status: string) => {
    if (status === "resolved") return "bg-green-50 text-green-700"
    if (status === "investigating") return "bg-amber-50 text-amber-700"
    return "bg-blue-50 text-blue-700"
  }

  return (
    <div className="min-h-screen bg-muted p-6">
      <div className="container mx-auto max-w-7xl">
        <h1 className="text-3xl font-bold mb-8">Admin Dashboard</h1>

        {/* KPIs */}
        <div className="grid grid-cols-1 md:grid-cols-4 gap-4 mb-8">
          <Card className="p-4">
            <div className="flex items-start justify-between">
              <div>
                <p className="text-muted-foreground text-sm">Total Complaints</p>
                <p className="text-3xl font-bold">2,543</p>
              </div>
              <AlertCircle className="w-8 h-8 text-primary opacity-20" />
            </div>
          </Card>
          <Card className="p-4">
            <div className="flex items-start justify-between">
              <div>
                <p className="text-muted-foreground text-sm">Pending</p>
                <p className="text-3xl font-bold">142</p>
              </div>
              <Clock className="w-8 h-8 text-amber-500 opacity-20" />
            </div>
          </Card>
          <Card className="p-4">
            <div className="flex items-start justify-between">
              <div>
                <p className="text-muted-foreground text-sm">Resolved</p>
                <p className="text-3xl font-bold">2,345</p>
              </div>
              <CheckCircle2 className="w-8 h-8 text-green-600 opacity-20" />
            </div>
          </Card>
          <Card className="p-4">
            <div className="flex items-start justify-between">
              <div>
                <p className="text-muted-foreground text-sm">Verified Shops</p>
                <p className="text-3xl font-bold">856</p>
              </div>
              <Store className="w-8 h-8 text-primary opacity-20" />
            </div>
          </Card>
        </div>

        {/* Charts */}
        <div className="grid grid-cols-1 lg:grid-cols-2 gap-6 mb-8">
          {/* Complaints Timeline */}
          <Card className="p-6">
            <h2 className="font-bold mb-4">Complaints Timeline</h2>
            <ResponsiveContainer width="100%" height={300}>
              <LineChart data={COMPLAINT_DATA}>
                <CartesianGrid strokeDasharray="3 3" />
                <XAxis dataKey="date" />
                <YAxis />
                <Tooltip />
                <Legend />
                <Line type="monotone" dataKey="complaints" stroke="#1B5E20" strokeWidth={2} />
                <Line type="monotone" dataKey="resolved" stroke="#4CAF50" strokeWidth={2} />
              </LineChart>
            </ResponsiveContainer>
          </Card>

          {/* Complaints by Category */}
          <Card className="p-6">
            <h2 className="font-bold mb-4">Complaints by Category</h2>
            <ResponsiveContainer width="100%" height={300}>
              <PieChart>
                <Pie
                  data={CATEGORY_DATA}
                  cx="50%"
                  cy="50%"
                  labelLine={false}
                  label={({ name, value }) => `${name}: ${value}`}
                  outerRadius={80}
                  fill="#8884d8"
                  dataKey="value"
                >
                  {CATEGORY_DATA.map((entry, index) => (
                    <Cell key={`cell-${index}`} fill={entry.fill} />
                  ))}
                </Pie>
                <Tooltip />
              </PieChart>
            </ResponsiveContainer>
          </Card>
        </div>

        {/* Recent Complaints Table */}
        <Card className="p-6">
          <h2 className="font-bold mb-4">Recent Complaints</h2>
          <div className="overflow-x-auto">
            <table className="w-full text-sm">
              <thead className="border-b">
                <tr>
                  <th className="text-left py-2">ID</th>
                  <th className="text-left py-2">Shop</th>
                  <th className="text-left py-2">Type</th>
                  <th className="text-left py-2">Status</th>
                  <th className="text-left py-2">Date</th>
                  <th className="text-left py-2">Action</th>
                </tr>
              </thead>
              <tbody>
                {RECENT_COMPLAINTS.map((complaint) => (
                  <tr key={complaint.id} className="border-b hover:bg-muted">
                    <td className="py-3 font-mono text-xs">{complaint.id}</td>
                    <td className="py-3">{complaint.shop}</td>
                    <td className="py-3">{complaint.type}</td>
                    <td className="py-3">
                      <span className={`px-3 py-1 rounded text-xs font-semibold ${getStatusColor(complaint.status)}`}>
                        {complaint.status}
                      </span>
                    </td>
                    <td className="py-3 text-muted-foreground">{complaint.date}</td>
                    <td className="py-3">
                      <Button variant="outline" size="sm">
                        View
                      </Button>
                    </td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        </Card>
      </div>
    </div>
  )
}
