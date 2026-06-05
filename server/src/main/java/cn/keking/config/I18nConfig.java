package cn.keking.config;

import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.springframework.context.MessageSource;
import org.springframework.context.i18n.LocaleContextHolder;
import org.springframework.context.i18n.SimpleLocaleContext;
import org.springframework.web.servlet.HandlerInterceptor;
import org.springframework.web.servlet.config.annotation.InterceptorRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.time.Duration;
import java.util.ArrayList;
import java.util.Enumeration;
import java.util.List;
import java.util.Locale;

/**
 * Basic application i18n support for server-rendered pages.
 */
@org.springframework.context.annotation.Configuration
public class I18nConfig implements WebMvcConfigurer {

    private final MessageSource messageSource;

    public I18nConfig(MessageSource messageSource) {
        this.messageSource = messageSource;
    }

    @Override
    public void addInterceptors(InterceptorRegistry registry) {
        registry.addInterceptor(new RequestLocaleInterceptor(messageSource));
    }

    private static class RequestLocaleInterceptor implements HandlerInterceptor {

        private static final String LANG_PARAM = "lang";
        private static final String LANG_COOKIE = "kk_lang";
        private static final Locale DEFAULT_LOCALE = Locale.SIMPLIFIED_CHINESE;
        private static final Duration COOKIE_MAX_AGE = Duration.ofDays(365);

        private final MessageSource messageSource;

        private RequestLocaleInterceptor(MessageSource messageSource) {
            this.messageSource = messageSource;
        }

        @Override
        public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) {
            Locale locale = resolveLocale(request);
            LocaleContextHolder.setLocaleContext(new SimpleLocaleContext(locale), false);

            String lang = toLanguageParam(locale);
            request.setAttribute("currentLang", lang);
            request.setAttribute("currentLangTag", locale.toLanguageTag());
            request.setAttribute("i18n", new I18nTemplateHelper(messageSource, locale, request));

            String langParam = request.getParameter(LANG_PARAM);
            if (langParam != null && toSupportedLocale(langParam) != null) {
                Cookie cookie = new Cookie(LANG_COOKIE, lang);
                cookie.setMaxAge((int) COOKIE_MAX_AGE.toSeconds());
                cookie.setPath(cookiePath(request));
                response.addCookie(cookie);
            }
            return true;
        }

        @Override
        public void afterCompletion(HttpServletRequest request, HttpServletResponse response, Object handler, Exception ex) {
            LocaleContextHolder.resetLocaleContext();
        }

        private Locale resolveLocale(HttpServletRequest request) {
            Locale locale = toSupportedLocale(request.getParameter(LANG_PARAM));
            if (locale != null) {
                return locale;
            }

            locale = toSupportedLocale(readCookie(request, LANG_COOKIE));
            if (locale != null) {
                return locale;
            }

            Enumeration<Locale> requestLocales = request.getLocales();
            while (requestLocales.hasMoreElements()) {
                locale = toSupportedLocale(requestLocales.nextElement().toLanguageTag());
                if (locale != null) {
                    return locale;
                }
            }
            return DEFAULT_LOCALE;
        }

        private static String readCookie(HttpServletRequest request, String name) {
            Cookie[] cookies = request.getCookies();
            if (cookies == null) {
                return null;
            }
            for (Cookie cookie : cookies) {
                if (name.equals(cookie.getName())) {
                    return cookie.getValue();
                }
            }
            return null;
        }

        private static Locale toSupportedLocale(String value) {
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

        private static String toLanguageParam(Locale locale) {
            return "en".equals(locale.getLanguage()) ? "en" : "zh";
        }

        private static String cookiePath(HttpServletRequest request) {
            String contextPath = request.getContextPath();
            return contextPath == null || contextPath.isBlank() ? "/" : contextPath;
        }
    }

    public static class I18nTemplateHelper {

        private final MessageSource messageSource;
        private final Locale locale;
        private final HttpServletRequest request;

        public I18nTemplateHelper(MessageSource messageSource, Locale locale, HttpServletRequest request) {
            this.messageSource = messageSource;
            this.locale = locale;
            this.request = request;
        }

        public String msg(String code) {
            return messageSource.getMessage(code, null, code, locale);
        }

        public String msg(String code, String defaultMessage) {
            return messageSource.getMessage(code, null, defaultMessage, locale);
        }

        public String url(String language) {
            String normalizedLanguage = normalizeLanguage(language);
            String queryString = request.getQueryString();
            List<String> params = new ArrayList<>();
            if (queryString != null && !queryString.isBlank()) {
                String[] pairs = queryString.split("&");
                for (String pair : pairs) {
                    if (!pair.isBlank() && !pair.regionMatches(true, 0, "lang=", 0, 5)) {
                        params.add(pair);
                    }
                }
            }
            params.add("lang=" + URLEncoder.encode(normalizedLanguage, StandardCharsets.UTF_8));
            return request.getRequestURI() + "?" + String.join("&", params);
        }

        public String lang() {
            return normalizeLanguage(locale.toLanguageTag());
        }

        private String normalizeLanguage(String language) {
            Locale supportedLocale = RequestLocaleInterceptor.toSupportedLocale(language);
            return RequestLocaleInterceptor.toLanguageParam(supportedLocale == null ? Locale.SIMPLIFIED_CHINESE : supportedLocale);
        }
    }
}
