/**
 * Tipo genérico para respuestas de API
 */
export interface ApiResponse<T = unknown> {
  /** Código de estado de la respuesta */
  status: number;
  
  /** Mensaje descriptivo del resultado */
  message: string;
  
  /** Datos principales de la respuesta */
  data: T;
  
  /** Metadatos opcionales (paginación, timestamps, etc.) */
  metadata?: {
    timestamp: string;
    requestId?: string;
    pagination?: {
      page: number;
      limit: number;
      total: number;
      totalPages: number;
    };
  };
  
  /** Errores opcionales en caso de fallo */
  errors?: Array<{
    field?: string;
    code: string;
    message: string;
  }>;
}

/**
 * Ejemplo de uso con un tipo específico
 */
export interface UserData {
  id: string;
  email: string;
  name: string;
  createdAt: string;
}

// Tipo de respuesta específica para usuarios
export type UserResponse = ApiResponse<UserData>;
export type UsersListResponse = ApiResponse<UserData[]>;
