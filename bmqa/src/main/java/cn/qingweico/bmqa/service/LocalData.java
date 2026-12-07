package cn.qingweico.bmqa.service;

import com.fasterxml.jackson.databind.ObjectMapper;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Component;
import org.springframework.web.server.ResponseStatusException;

import java.io.IOException;
import java.nio.file.AtomicMoveNotSupportedException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;

@Component
public class LocalData {

    private final ObjectMapper mapper;
    private final Path root;

    public LocalData(ObjectMapper mapper, @Value("${bmqa.data-dir}") String directory) {
        this.mapper = mapper;
        this.root = Path.of(directory).toAbsolutePath().normalize();
    }

    public Path directory(String browserId, String collection) {
        return root.resolve(browserId).resolve(collection);
    }

    public Path file(String browserId, String collection, String id) {
        if (id == null || !id.matches("[a-zA-Z0-9_-]{1,100}")) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "无效的记录 ID");
        }
        return directory(browserId, collection).resolve(id + ".json");
    }

    public <T> T read(Path path, Class<T> type) throws IOException {
        return Files.exists(path) ? mapper.readValue(path.toFile(), type) : null;
    }

    public void write(Path path, Object value) throws IOException {
        Files.createDirectories(path.getParent());
        Path temporary = Files.createTempFile(path.getParent(), "bmqa-", ".tmp");
        try {
            mapper.writeValue(temporary.toFile(), value);
            try {
                Files.move(temporary, path, StandardCopyOption.REPLACE_EXISTING, StandardCopyOption.ATOMIC_MOVE);
            } catch (AtomicMoveNotSupportedException e) {
                Files.move(temporary, path, StandardCopyOption.REPLACE_EXISTING);
            }
        } finally {
            Files.deleteIfExists(temporary);
        }
    }
}
