package cn.qingweico.bmqa.service;

import org.apache.pdfbox.Loader;
import org.apache.pdfbox.text.PDFTextStripper;
import org.apache.poi.hslf.usermodel.HSLFSlideShow;
import org.apache.poi.hwpf.HWPFDocument;
import org.apache.poi.hwpf.extractor.WordExtractor;
import org.apache.poi.sl.extractor.SlideShowExtractor;
import org.apache.poi.ss.usermodel.DataFormatter;
import org.apache.poi.ss.usermodel.WorkbookFactory;
import org.apache.poi.xslf.usermodel.XMLSlideShow;
import org.apache.poi.xwpf.extractor.XWPFWordExtractor;
import org.apache.poi.xwpf.usermodel.XWPFDocument;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.server.ResponseStatusException;

import java.io.IOException;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.nio.charset.CharacterCodingException;
import java.nio.charset.Charset;
import java.nio.charset.StandardCharsets;
import java.util.Base64;
import java.util.Locale;
import java.util.UUID;

@Service
public class DocumentService {

    private static final String COLLECTION = "documents";
    private static final int MAX_TEXT = 400_000;
    private final LocalData data;

    public DocumentService(LocalData data) {
        this.data = data;
    }

    public Upload upload(String browser, MultipartFile file) throws IOException {
        String original = file.getOriginalFilename();
        if (file.isEmpty() || original == null || original.isBlank()) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "请上传非空文件");
        }
        String name = original.replace('\\', '/');
        name = name.substring(name.lastIndexOf('/') + 1);
        String suffix = extension(name);
        String imageType = switch (suffix) {
            case "jpg", "jpeg" -> "image/jpeg";
            case "png" -> "image/png";
            default -> null;
        };

        String text = imageType == null ? extract(file, suffix) : "";
        if (imageType == null && text.isBlank()) {
            throw new ResponseStatusException(HttpStatus.UNPROCESSABLE_ENTITY, "未提取到文本，扫描件需要先做 OCR");
        }
        String image = imageType == null ? null : "data:" + imageType + ";base64,"
                + Base64.getEncoder().encodeToString(file.getBytes());
        String id = UUID.randomUUID().toString();
        data.write(data.file(browser, COLLECTION, id), new Document(name, text, image));
        return new Upload(200, name, id, text.substring(0, Math.min(text.length(), 8_000)));
    }

    public Document require(String browser, String id) throws IOException {
        Document document = data.read(data.file(browser, COLLECTION, id), Document.class);
        if (document == null) {
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "附件不存在，请重新上传");
        }
        return document;
    }

    private static String extension(String name) {
        return name == null || !name.contains(".") ? "" : name.substring(name.lastIndexOf('.') + 1)
                .toLowerCase(Locale.ROOT);
    }

    private String extract(MultipartFile file, String extension) {
        try (InputStream input = file.getInputStream()) {
            String text = switch (extension) {
                case "txt", "md", "csv" -> decodeText(input.readAllBytes());
                case "pdf" -> pdf(file.getBytes());
                case "docx" -> {
                    try (var document = new XWPFDocument(input); var extractor = new XWPFWordExtractor(document)) {
                        yield extractor.getText();
                    }
                }
                case "doc" -> {
                    try (var document = new HWPFDocument(input); var extractor = new WordExtractor(document)) {
                        yield extractor.getText();
                    }
                }
                case "pptx" -> {
                    try (var slides = new XMLSlideShow(input); var extractor = new SlideShowExtractor<>(slides)) {
                        yield extractor.getText();
                    }
                }
                case "ppt" -> {
                    try (var slides = new HSLFSlideShow(input); var extractor = new SlideShowExtractor<>(slides)) {
                        yield extractor.getText();
                    }
                }
                case "xls", "xlsx" -> spreadsheet(input);
                default -> throw new ResponseStatusException(HttpStatus.UNSUPPORTED_MEDIA_TYPE, "不支持该文件格式");
            };
            String normalized = text.replace("\uFEFF", "");
            return normalized.substring(0, Math.min(normalized.length(), MAX_TEXT));
        } catch (ResponseStatusException e) {
            throw e;
        } catch (IOException | RuntimeException e) {
            throw new ResponseStatusException(HttpStatus.UNPROCESSABLE_ENTITY, "文件无法读取或已加密", e);
        }
    }

    private static String decodeText(byte[] bytes) throws CharacterCodingException {
        if (bytes.length >= 2 && ((bytes[0] == (byte) 0xff && bytes[1] == (byte) 0xfe)
                || (bytes[0] == (byte) 0xfe && bytes[1] == (byte) 0xff))) {
            return StandardCharsets.UTF_16.decode(ByteBuffer.wrap(bytes)).toString();
        }
        try {
            return StandardCharsets.UTF_8.newDecoder().decode(ByteBuffer.wrap(bytes)).toString();
        } catch (CharacterCodingException e) {
            return Charset.forName("GB18030").newDecoder().decode(ByteBuffer.wrap(bytes)).toString();
        }
    }

    private static String pdf(byte[] bytes) throws IOException {
        try (var document = Loader.loadPDF(bytes)) {
            return new PDFTextStripper().getText(document);
        }
    }

    private static String spreadsheet(InputStream input) throws IOException {
        try (var book = WorkbookFactory.create(input)) {
            var formatter = new DataFormatter();
            StringBuilder text = new StringBuilder();
            for (var sheet : book) {
                text.append(sheet.getSheetName()).append('\n');
                for (var row : sheet) {
                    for (var cell : row) {
                        text.append(formatter.formatCellValue(cell)).append('\t');
                    }
                    text.append('\n');
                    if (text.length() >= MAX_TEXT) {
                        return text.toString();
                    }
                }
            }
            return text.toString();
        }
    }

    public record Document(String name, String text, String image) {
    }

    public record Upload(int code, String fileName, String fileOSSID, String content) {
    }
}
