package cn.keking.utils;

import jakarta.servlet.ServletRequest;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.context.MessageSource;
import org.springframework.context.i18n.LocaleContextHolder;
import org.springframework.stereotype.Component;

import java.text.MessageFormat;
import java.util.Enumeration;
import java.util.Locale;

/**
 * Shared i18n helper for Java code paths that do not render Freemarker directly.
 */
@Component
public class I18nUtils {

    private static final String LANG_PARAM = "lang";
    private static final String LANG_COOKIE = "kk_lang";
    private static final Locale DEFAULT_LOCALE = Locale.SIMPLIFIED_CHINESE;

    private static volatile MessageSource messageSource;

    public I18nUtils(MessageSource messageSource) {
        I18nUtils.messageSource = messageSource;
    }

    public static Locale currentLocale() {
        return normalize(LocaleContextHolder.getLocale());
    }

    public static Locale resolveLocale(ServletRequest request) {
        if (!(request instanceof HttpServletRequest httpRequest)) {
            return currentLocale();
        }

        Locale locale = toSupportedLocale(httpRequest.getParameter(LANG_PARAM));
        if (locale != null) {
            return locale;
        }

        Cookie[] cookies = httpRequest.getCookies();
        if (cookies != null) {
            for (Cookie cookie : cookies) {
                if (LANG_COOKIE.equals(cookie.getName())) {
                    locale = toSupportedLocale(cookie.getValue());
                    if (locale != null) {
                        return locale;
                    }
                }
            }
        }

        Enumeration<Locale> requestLocales = httpRequest.getLocales();
        while (requestLocales.hasMoreElements()) {
            locale = toSupportedLocale(requestLocales.nextElement().toLanguageTag());
            if (locale != null) {
                return locale;
            }
        }
        return DEFAULT_LOCALE;
    }

    public static String message(String code, String defaultMessage, Object... args) {
        return message(currentLocale(), code, defaultMessage, args);
    }

    public static String message(Locale locale, String code, String defaultMessage, Object... args) {
        Locale supportedLocale = normalize(locale);
        MessageSource source = messageSource;
        if (source == null) {
            return formatDefault(defaultMessage, args);
        }
        return source.getMessage(code, args, defaultMessage, supportedLocale);
    }

    public static String localizeKnownMessage(String text) {
        return localizeKnownMessage(text, currentLocale());
    }

    public static String localizeKnownMessage(String text, Locale locale) {
        if (text == null || text.isBlank()) {
            return text;
        }

        String exact = switch (text) {
            case "未知" -> message(locale, "common.unknown", text);
            case "系统还不支持该格式文件的在线预览" -> message(locale, "error.unsupported.format", text);
            case "非法路径,不允许访问" -> message(locale, "error.path.illegalAccess", text);
            case "访问不合法：访问密码不正确", "访问不合法：访问密码不正确!" -> message(locale, "error.access.password", text);
            case "接口关闭，禁止访问!" -> message(locale, "error.interface.closed", text);
            case "接口已关闭" -> message(locale, "error.interface.closed.short", text);
            case "访问密码不正确" -> message(locale, "error.password.incorrect", text);
            case "URL 解析失败", "Url解析错误" -> message(locale, "error.url.parse", text);
            case "不支持的协议" -> message(locale, "error.protocol.unsupported", text);
            case "文件不存在或无法访问" -> message(locale, "error.file.notFoundOrInaccessible", text);
            case "下载文件时发生错误" -> message(locale, "error.download.io", text);
            case "FTP 文件不存在" -> message(locale, "error.ftp.notFound", text);
            case "FTP 读取失败" -> message(locale, "error.ftp.readFailed", text);
            case "FTP 服务异常" -> message(locale, "error.ftp.service", text);
            case "文件正在转换中，请稍候...", "文件正在转换中，请稍候" -> message(locale, "conversion.waiting.file", text);
            case "视频文件正在转换中，请稍候...", "视频文件正在转换中，请稍候" -> message(locale, "conversion.waiting.media", text);
            case "CAD转换异常，请联系管理员" -> message(locale, "error.convert.cad.start", text);
            case "视频转换异常，请联系管理员" -> message(locale, "error.convert.media.start", text);
            case "文件转换异常，请联系管理员" -> message(locale, "error.convert.file.start", text);
            case "PDF转换异常，请联系管理员" -> message(locale, "error.convert.pdf.start", text);
            case "Office转换缓存异常，请联系管理员" -> message(locale, "error.convert.office.cache", text);
            case "PDF转换缓存异常，请联系管理员" -> message(locale, "error.convert.pdf.cache", text);
            case "TIF转换异常，请联系系统管理员!" -> message(locale, "error.convert.tif.start", text);
            case "TIF转换缓存异常，请联系系统管理员!" -> message(locale, "error.convert.tif.cache", text);
            case "渲染预览页面异常，请联系管理员" -> message(locale, "error.render.preview", text);
            case "抱歉，该文件版本不兼容，文件版本错误。" -> message(locale, "error.office.version", text);
            case "文件转换已超时，无法继续转换" -> message(locale, "error.convert.timeout.unavailable", text);
            case "文件转换失败，无法继续转换" -> message(locale, "error.convert.failed.unavailable", text);
            case "不能使用该文件名，请更换其他文件名在进行转换" -> message(locale, "error.pdf.reservedName", text);
            case "该压缩包文件无法处理!" -> message(locale, "error.compress.process", text);
            case "文件上传失败" -> message(locale, "error.upload.failed", text);
            case "文件上传接口已禁用" -> message(locale, "error.upload.disabled", text);
            case "文件夹名称不能为空" -> message(locale, "error.folder.empty", text);
            case "非法文件夹名称" -> message(locale, "error.folder.illegal", text);
            case "文件夹已存在" -> message(locale, "error.folder.exists", text);
            case "创建文件夹失败，请检查目录权限", "创建文件夹失败，请检查目录权限！" -> message(locale, "error.folder.create.permission", text);
            case "文件或文件夹不存在" -> message(locale, "error.fileOrFolder.notFound", text);
            case "不允许上传的类型" -> message(locale, "error.upload.typeMissing", text);
            case "存在同名文件，请先删除原有文件再次上传" -> message(locale, "error.upload.duplicate", text);
            case "文件名为空，删除失败！" -> message(locale, "error.delete.emptyName", text);
            case "非法文件名，删除失败！" -> message(locale, "error.delete.illegalName", text);
            case "密码 or 验证码为空，删除失败！" -> message(locale, "error.delete.passwordEmpty", text);
            case "删除文件失败，密码错误！" -> message(locale, "error.delete.passwordWrong", text);
            case "不允许访问的路径:" -> message(locale, "error.path.denied", text);
            case "KK提醒您：文件不存在或者已经被删除了!" -> message(locale, "error.file.deleted", text);
            case "等待转换" -> message(locale, "convert.status.waiting", text);
            case "转换超时，请重试" -> message(locale, "convert.status.timeout.retry", text);
            case "转换失败" -> message(locale, "convert.status.failed", text);
            case "正在启动转换任务" -> message(locale, "convert.progress.startingTask", text);
            case "正在启动Office转换" -> message(locale, "convert.progress.office.starting", text);
            case "正在转换Office到jpg" -> message(locale, "convert.progress.office.toJpg", text);
            case "处理HTML编码" -> message(locale, "convert.progress.html.encoding", text);
            case "正在转换PDF为图片" -> message(locale, "convert.progress.pdf.toImage", text);
            case "正在启动PDF转换" -> message(locale, "convert.progress.pdf.starting", text);
            case "正在启动TIF转换" -> message(locale, "convert.progress.tif.starting", text);
            case "正在转换TIF为PDF" -> message(locale, "convert.progress.tif.toPdf", text);
            case "转换完成" -> message(locale, "convert.progress.completed", text);
            case "文件密码错误，请重新输入" -> message(locale, "convert.error.password", text);
            case "PDF转换失败，未生成图片" -> message(locale, "convert.error.pdf.noImage", text);
            case "文件参数验证失败" -> message(locale, "cad.error.invalidParams", text);
            case "系统繁忙，请稍后重试" -> message(locale, "cad.error.busy", text);
            case "获取转换资源超时" -> message(locale, "cad.error.acquireTimeout", text);
            case "不支持的选项类型" -> message(locale, "cad.error.unsupportedOption", text);
            case "转换已取消" -> message(locale, "convert.error.cancelled", text);
            default -> null;
        };
        if (exact != null) {
            return exact;
        }

        if (text.startsWith("Base64解码失败，请检查你的 ")) {
            boolean deleteFailed = text.endsWith("删除失败！");
            String suffix = deleteFailed ? " 是否采用 Base64 + urlEncode 双重编码了！删除失败！" : " 是否采用 Base64 + urlEncode 双重编码了！";
            if (text.endsWith(suffix)) {
                String value = text.substring("Base64解码失败，请检查你的 ".length(), text.length() - suffix.length());
                return message(locale, deleteFailed ? "error.base64.delete" : "error.base64", text, value);
            }
        }
        if (text.startsWith("下载失败:文件名不合法!")) {
            return message(locale, "error.download.illegalFileName", text, text.substring("下载失败:文件名不合法!".length()));
        }
        if (text.startsWith("下载失败:不支持的类型!")) {
            return message(locale, "error.download.unsupportedType", text, text.substring("下载失败:不支持的类型!".length()));
        }
        if (text.startsWith("url不能识别url")) {
            return message(locale, "error.url.unrecognized", text, text.substring("url不能识别url".length()));
        }
        if (text.startsWith("文件不存在或无法访问 (HTTP ") && text.endsWith(")")) {
            return message(locale, "error.file.notFoundOrInaccessible.http", text,
                    text.substring("文件不存在或无法访问 (HTTP ".length(), text.length() - 1));
        }
        if (text.startsWith("下载失败: ")) {
            return message(locale, "error.download.failed.detail", text, text.substring("下载失败: ".length()));
        }
        if (text.startsWith("读取文件失败: ")) {
            return message(locale, "error.file.read.detail", text, text.substring("读取文件失败: ".length()));
        }
        if (text.startsWith("期望二进制文件但接收到文本类型，Content-Type: ")) {
            return message(locale, "error.mime.expectedBinary", text, text.substring("期望二进制文件但接收到文本类型，Content-Type: ".length()));
        }
        if (text.startsWith("创建文件夹失败：")) {
            return message(locale, "error.folder.create.detail", text, text.substring("创建文件夹失败：".length()));
        }
        if (text.startsWith("删除文件夹【") && text.endsWith("】失败，请检查目录权限！")) {
            return message(locale, "error.delete.folder.permission", text,
                    text.substring("删除文件夹【".length(), text.length() - "】失败，请检查目录权限！".length()));
        }
        if (text.startsWith("删除文件【") && text.endsWith("】失败，请检查目录权限！")) {
            return message(locale, "error.delete.file.permission", text,
                    text.substring("删除文件【".length(), text.length() - "】失败，请检查目录权限！".length()));
        }
        if (text.startsWith("不允许上传的文件类型: ")) {
            return message(locale, "error.upload.fileType", text, text.substring("不允许上传的文件类型: ".length()));
        }
        if (text.startsWith("不允许上传的文件名: ")) {
            return message(locale, "error.upload.fileName", text, text.substring("不允许上传的文件名: ".length()));
        }
        if (text.startsWith("该文件格式还不支持预览，请联系管理员，添加该格式: ")) {
            return message(locale, "error.upload.previewUnsupported", text, text.substring("该文件格式还不支持预览，请联系管理员，添加该格式: ".length()));
        }
        if (text.startsWith("文件数量过多（匹配 ") && text.endsWith(" 个文件（按名称排序）。请使用搜索功能缩小范围。")) {
            String middle = text.substring("文件数量过多（匹配 ".length(), text.length() - " 个文件（按名称排序）。请使用搜索功能缩小范围。".length());
            String[] parts = middle.split(" 个文件），仅显示前 ", 2);
            if (parts.length == 2) {
                return message(locale, "error.fileList.truncated", text, parts[0], parts[1]);
            }
        }
        if (text.startsWith("获取文件列表失败: ")) {
            return message(locale, "error.fileList.failed", text, text.substring("获取文件列表失败: ".length()));
        }
        if (text.startsWith("视频文件大小超过") && text.endsWith("MB限制，禁止转换")) {
            return message(locale, "error.media.sizeExceeded", text,
                    text.substring("视频文件大小超过".length(), text.length() - "MB限制，禁止转换".length()));
        }
        if (text.startsWith("转换过程异常: ")) {
            return message(locale, "convert.error.process", text, text.substring("转换过程异常: ".length()));
        }
        if (text.startsWith("转换任务异常: ")) {
            return message(locale, "convert.error.task", text, text.substring("转换任务异常: ".length()));
        }
        if (text.startsWith("Office转换失败: ")) {
            return message(locale, "convert.error.office", text, text.substring("Office转换失败: ".length()));
        }
        if (text.startsWith("PDF转换失败: ")) {
            return message(locale, "convert.error.pdf", text, text.substring("PDF转换失败: ".length()));
        }
        if (text.startsWith("转换失败: ")) {
            return message(locale, "convert.error.failed", text, text.substring("转换失败: ".length()));
        }
        if (text.startsWith("不支持的预览类型: ")) {
            return message(locale, "cad.error.unsupportedPreviewType", text, text.substring("不支持的预览类型: ".length()));
        }
        if (text.startsWith("外部转换失败: ")) {
            return message(locale, "cad.error.externalFailed", text, text.substring("外部转换失败: ".length()));
        }
        if (text.startsWith("无法创建输出目录: ")) {
            return message(locale, "cad.error.createOutputDir", text, text.substring("无法创建输出目录: ".length()));
        }
        if (text.startsWith("源文件不存在: ")) {
            return message(locale, "convert.error.sourceNotFound", text, text.substring("源文件不存在: ".length()));
        }
        if (text.startsWith("本地文件不存在: ")) {
            return message(locale, "error.localFile.notFound", text, text.substring("本地文件不存在: ".length()));
        }
        if (text.startsWith("路径不是文件: ")) {
            return message(locale, "error.localFile.notFile", text, text.substring("路径不是文件: ".length()));
        }
        return text;
    }

    public static Locale normalize(Locale locale) {
        Locale supportedLocale = toSupportedLocale(locale == null ? null : locale.toLanguageTag());
        return supportedLocale == null ? DEFAULT_LOCALE : supportedLocale;
    }

    public static Locale toSupportedLocale(String value) {
        if (value == null || value.isBlank()) {
            return null;
        }
        String lang = value.trim().replace('_', '-').toLowerCase(Locale.ROOT);
        if ("zh".equals(lang) || lang.startsWith("zh-")) {
            return Locale.SIMPLIFIED_CHINESE;
        }
        if ("en".equals(lang) || lang.startsWith("en-")) {
            return Locale.US;
        }
        return null;
    }

    private static String formatDefault(String defaultMessage, Object... args) {
        if (args == null || args.length == 0) {
            return defaultMessage;
        }
        return MessageFormat.format(defaultMessage, args);
    }
}
