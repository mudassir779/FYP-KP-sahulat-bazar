export const googleAuthConfig = {
  clientId: process.env.NEXT_PUBLIC_GOOGLE_CLIENT_ID || "",
  redirectUri: process.env.NEXT_PUBLIC_AUTH_REDIRECT_URI || "http://localhost:3000/auth/callback",
}

export const initiateGoogleAuth = (state?: string) => {
  const scope = ["openid", "profile", "email"]
  const params = new URLSearchParams({
    client_id: googleAuthConfig.clientId,
    redirect_uri: googleAuthConfig.redirectUri,
    response_type: "code",
    scope: scope.join(" "),
    ...(state && { state }),
  })

  return `https://accounts.google.com/o/oauth2/v2/auth?${params.toString()}`
}
