import java.io.FileWriter;
import java.io.IOException;
import java.io.PrintWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;

public class ExceptionHandler {
    
    public static void main(String[] args) {
        try {
            // Lançar uma exceção propositalmente
            throw new IllegalArgumentException("Esta é uma exceção de exemplo!");
        } catch (Exception e) {
            System.out.println("Exceção capturada: " + e.getClass().getSimpleName());
            
            // Gerar nome aleatório para o arquivo
            String randomFileName = generateRandomFileName();
            
            // Salvar a exceção no arquivo
            saveExceptionToFile(e, randomFileName);
        }
    }
    
    /**
     * Gera um nome de arquivo aleatório
     */
    private static String generateRandomFileName() {
        String randomString = java.util.UUID.randomUUID().toString();
        return "exception_" + randomString + ".txt";
    }
    
    /**
     * Salva as informações da exceção em um arquivo
     */
    private static void saveExceptionToFile(Exception e, String fileName) {
        Path filePath = Paths.get(fileName);
        
        try (PrintWriter writer = new PrintWriter(new FileWriter(filePath.toFile()))) {
            writer.println("=== Relatório de Exceção ===");
            writer.println("Arquivo gerado: " + fileName);
            writer.println("Data/Hora: " + java.time.LocalDateTime.now());
            writer.println();
            writer.println("Tipo da Exceção: " + e.getClass().getName());
            writer.println("Mensagem: " + e.getMessage());
            writer.println();
            writer.println("Stack Trace:");
            e.printStackTrace(writer);
            
            System.out.println("Exceção salva no arquivo: " + fileName);
            System.out.println("Caminho completo: " + filePath.toAbsolutePath());
        } catch (IOException ioException) {
            System.err.println("Erro ao salvar exceção no arquivo: " + ioException.getMessage());
            ioException.printStackTrace();
        }
    }
}
