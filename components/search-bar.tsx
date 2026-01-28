"use client"

import { Search, X } from "lucide-react"
import { useState } from "react"

interface SearchBarProps {
    placeholder?: string
    onSearch: (query: string) => void
    language?: "en" | "ur"
}

export default function SearchBar({ placeholder, onSearch, language = "en" }: SearchBarProps) {
    const [query, setQuery] = useState("")

    const handleSearch = (value: string) => {
        setQuery(value)
        onSearch(value)
    }

    const clearSearch = () => {
        setQuery("")
        onSearch("")
    }

    return (
        <div className="relative w-full max-w-2xl mx-auto">
            <div className="relative">
                <Search className="absolute left-4 top-1/2 -translate-y-1/2 w-5 h-5 text-gray-400" />
                <input
                    type="text"
                    value={query}
                    onChange={(e) => handleSearch(e.target.value)}
                    placeholder={placeholder || (language === "en" ? "Search..." : "تلاش کریں...")}
                    className="w-full pl-12 pr-12 py-3 rounded-xl border-2 border-gray-200 dark:border-gray-700 bg-white dark:bg-gray-800 text-gray-900 dark:text-white focus:border-green-600 dark:focus:border-green-500 focus:outline-none transition-colors"
                    dir={language === "ur" ? "rtl" : "ltr"}
                />
                {query && (
                    <button
                        onClick={clearSearch}
                        className="absolute right-4 top-1/2 -translate-y-1/2 text-gray-400 hover:text-gray-600 dark:hover:text-gray-200 transition-colors"
                    >
                        <X className="w-5 h-5" />
                    </button>
                )}
            </div>
        </div>
    )
}
