export interface User {
  id: string
  email: string
  name: string
  avatarUrl?: string
}

export interface LoginRequest {
  email: string
  password: string
}

export interface LoginResponse {
  token: string
  user: User
}

export interface UpdateProfileRequest {
  name: string
  avatarUrl?: string
}
