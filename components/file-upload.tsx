"use client"

import { Upload, X, FileImage, FileVideo } from "lucide-react"
import { useState, useRef } from "react"
import { notify } from "@/lib/notifications"

interface FileUploadProps {
    onFilesChange: (files: File[]) => void
    maxFiles?: number
    maxSizeMB?: number
    acceptedTypes?: string[]
    language?: "en" | "ur"
}

export default function FileUpload({
    onFilesChange,
    maxFiles = 5,
    maxSizeMB = 10,
    acceptedTypes = ["image/*", "video/*"],
    language = "en"
}: FileUploadProps) {
    const [files, setFiles] = useState<File[]>([])
    const [previews, setPreviews] = useState<string[]>([])
    const [isDragging, setIsDragging] = useState(false)
    const fileInputRef = useRef<HTMLInputElement>(null)

    const handleFiles = (newFiles: FileList | null) => {
        if (!newFiles) return

        const fileArray = Array.from(newFiles)

        // Check max files
        if (files.length + fileArray.length > maxFiles) {
            notify.error(
                language === "en" ? "Too many files" : "بہت زیادہ فائلیں",
                language === "en"
                    ? `Maximum ${maxFiles} files allowed`
                    : `زیادہ سے زیادہ ${maxFiles} فائلیں`
            )
            return
        }

        // Check file sizes
        const oversizedFiles = fileArray.filter(file => file.size > maxSizeMB * 1024 * 1024)
        if (oversizedFiles.length > 0) {
            notify.error(
                language === "en" ? "File too large" : "فائل بہت بڑی ہے",
                language === "en"
                    ? `Maximum file size is ${maxSizeMB}MB`
                    : `زیادہ سے زیادہ فائل سائز ${maxSizeMB}MB ہے`
            )
            return
        }

        // Create previews
        const newPreviews: string[] = []
        fileArray.forEach(file => {
            if (file.type.startsWith("image/")) {
                const reader = new FileReader()
                reader.onload = (e) => {
                    newPreviews.push(e.target?.result as string)
                    if (newPreviews.length === fileArray.length) {
                        setPreviews([...previews, ...newPreviews])
                    }
                }
                reader.readAsDataURL(file)
            } else {
                newPreviews.push("") // No preview for videos
            }
        })

        const updatedFiles = [...files, ...fileArray]
        setFiles(updatedFiles)
        onFilesChange(updatedFiles)
    }

    const removeFile = (index: number) => {
        const updatedFiles = files.filter((_, i) => i !== index)
        const updatedPreviews = previews.filter((_, i) => i !== index)
        setFiles(updatedFiles)
        setPreviews(updatedPreviews)
        onFilesChange(updatedFiles)
    }

    const handleDragOver = (e: React.DragEvent) => {
        e.preventDefault()
        setIsDragging(true)
    }

    const handleDragLeave = () => {
        setIsDragging(false)
    }

    const handleDrop = (e: React.DragEvent) => {
        e.preventDefault()
        setIsDragging(false)
        handleFiles(e.dataTransfer.files)
    }

    return (
        <div className="space-y-4">
            {/* Upload Area */}
            <div
                onDragOver={handleDragOver}
                onDragLeave={handleDragLeave}
                onDrop={handleDrop}
                onClick={() => fileInputRef.current?.click()}
                className={`border-2 border-dashed rounded-xl p-8 text-center cursor-pointer transition-all ${isDragging
                        ? "border-green-600 bg-green-50 dark:bg-green-900/20"
                        : "border-gray-300 dark:border-gray-600 hover:border-green-500 dark:hover:border-green-500"
                    }`}
            >
                <Upload className="w-12 h-12 mx-auto mb-4 text-gray-400" />
                <h3 className="font-semibold text-gray-900 dark:text-white mb-2">
                    {language === "en" ? "Upload Evidence" : "ثبوت اپ لوڈ کریں"}
                </h3>
                <p className="text-sm text-gray-600 dark:text-gray-400 mb-2">
                    {language === "en"
                        ? "Drag and drop files here, or click to select"
                        : "فائلیں یہاں گھسیٹیں اور چھوڑیں، یا منتخب کرنے کے لیے کلک کریں"}
                </p>
                <p className="text-xs text-gray-500 dark:text-gray-500">
                    {language === "en"
                        ? `Max ${maxFiles} files, ${maxSizeMB}MB each`
                        : `زیادہ سے زیادہ ${maxFiles} فائلیں، ہر ایک ${maxSizeMB}MB`}
                </p>
                <input
                    ref={fileInputRef}
                    type="file"
                    multiple
                    accept={acceptedTypes.join(",")}
                    onChange={(e) => handleFiles(e.target.files)}
                    className="hidden"
                />
            </div>

            {/* File Previews */}
            {files.length > 0 && (
                <div className="grid grid-cols-2 sm:grid-cols-3 gap-4">
                    {files.map((file, index) => (
                        <div
                            key={index}
                            className="relative group bg-gray-100 dark:bg-gray-800 rounded-lg overflow-hidden aspect-square"
                        >
                            {file.type.startsWith("image/") && previews[index] ? (
                                <img
                                    src={previews[index]}
                                    alt={file.name}
                                    className="w-full h-full object-cover"
                                />
                            ) : file.type.startsWith("video/") ? (
                                <div className="w-full h-full flex items-center justify-center">
                                    <FileVideo className="w-12 h-12 text-gray-400" />
                                </div>
                            ) : (
                                <div className="w-full h-full flex items-center justify-center">
                                    <FileImage className="w-12 h-12 text-gray-400" />
                                </div>
                            )}

                            {/* File name */}
                            <div className="absolute bottom-0 left-0 right-0 bg-black/70 text-white p-2 text-xs truncate">
                                {file.name}
                            </div>

                            {/* Remove button */}
                            <button
                                onClick={() => removeFile(index)}
                                className="absolute top-2 right-2 bg-red-500 text-white rounded-full p-1.5 opacity-0 group-hover:opacity-100 transition-opacity hover:bg-red-600"
                            >
                                <X className="w-4 h-4" />
                            </button>
                        </div>
                    ))}
                </div>
            )}
        </div>
    )
}
