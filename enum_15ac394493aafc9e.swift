enum Mensagem {
    case texto(String)
    case imagem(URL, tamanho: Int)
    case audio(Data, duracao: Double)
    case video(URL, titulo: String, duracao: Double)
    case none
}
