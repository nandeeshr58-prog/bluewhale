package com.quiz;

import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.StandardCopyOption;
import javax.servlet.ServletContext;

import org.json.JSONArray;
import org.json.JSONObject;

public class JsonUtil {

    private static File getFile(ServletContext context, String name) {
        if (!"users.json".equals(name) && !"questions.json".equals(name)) {
            throw new IllegalArgumentException("Unsupported data file");
        }

        String path = context.getRealPath("/WEB-INF/data/" + name);
        if (path != null) {
            return new File(path);
        }

        String base = System.getProperty("catalina.base");
        if (base == null || base.trim().isEmpty()) {
            base = System.getProperty("java.io.tmpdir");
        }
        return new File(new File(base, "quizzy-data"), name);
    }

    public static synchronized JSONArray readJSON(
            ServletContext context, String name) throws Exception {

        File file = getFile(context, name);

        if (!file.exists()) {
            file.getParentFile().mkdirs();
            try (InputStream bundled = context.getResourceAsStream(
                    "/WEB-INF/data/" + name)) {
                if (bundled != null) {
                    Files.copy(bundled, file.toPath());
                } else {
                    try (Writer writer = new OutputStreamWriter(
                            new FileOutputStream(file), StandardCharsets.UTF_8)) {
                        writer.write("[]");
                    }
                }
            }
        }

        StringBuilder content = new StringBuilder();

        try (BufferedReader reader = new BufferedReader(
                new InputStreamReader(
                    new FileInputStream(file),
                    StandardCharsets.UTF_8))) {

            String line;

            while ((line = reader.readLine()) != null) {
                content.append(line);
            }
        }

        String json = content.toString().trim();
        return new JSONArray(json.isEmpty() ? "[]" : json);
    }

    public static synchronized void writeJSON(
            ServletContext context,
            String name,
            JSONArray data) throws Exception {

        File file = getFile(context, name);

        file.getParentFile().mkdirs();

        File temporary = File.createTempFile(name, ".tmp", file.getParentFile());
        try {
            try (Writer writer = new OutputStreamWriter(
                    new FileOutputStream(temporary), StandardCharsets.UTF_8)) {
                writer.write(data.toString(4));
            }
            try {
                Files.move(temporary.toPath(), file.toPath(),
                        StandardCopyOption.REPLACE_EXISTING,
                        StandardCopyOption.ATOMIC_MOVE);
            } catch (IOException e) {
                Files.move(temporary.toPath(), file.toPath(),
                        StandardCopyOption.REPLACE_EXISTING);
            }
        } finally {
            if (temporary.exists()) {
                temporary.delete();
            }
        }
    }

    public static JSONArray getQuestions(ServletContext context)
            throws Exception {

        return readJSON(context, "questions.json");
    }

    public static String escapeHtml(String value) {
        if (value == null) {
            return "";
        }
        return value.replace("&", "&amp;")
                .replace("<", "&lt;")
                .replace(">", "&gt;")
                .replace("\"", "&quot;")
                .replace("'", "&#39;");
    }
}