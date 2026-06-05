# 多语言改动整理

这份文档用于把当前机器上的多语言改动迁移到另一台有 Java 21 的电脑。

## 编译要求

当前项目要求 Java 21。

根目录 `pom.xml` 中有：

```xml
<java.version>21</java.version>
<maven.compiler.release>${java.version}</maven.compiler.release>
```

代码中也已经使用 Java 21 API，例如：

```java
imageUrls.getFirst()
imgCache.getFirst()
```

所以不建议用 JDK 18 编译。JDK 18 会遇到 `--release` 或 API 不兼容问题。

## 编译命令

在项目根目录执行：

```powershell
mvn -B package -Dmaven.test.skip=true --file pom.xml
```

也可以只打 server 模块：

```powershell
mvn -q -pl server -DskipTests package
```

## 新增文件

新增 Java 配置：

```text
server/src/main/java/cn/keking/config/I18nConfig.java
```

作用：

- 读取 `lang` 参数。
- 支持 `zh`、`zh-CN`、`en`、`en-US`。
- 优先级：URL 参数 `lang` > Cookie `kk_lang` > 浏览器 `Accept-Language` > 默认中文。
- 给 Freemarker 暴露：
  - `currentLang`：`zh` 或 `en`
  - `currentLangTag`：`zh-CN` 或 `en-US`
  - `i18n`：模板里调用 `${i18n.msg("key")}`
- 切换语言时写入 `kk_lang` Cookie。

新增多语言资源：

```text
server/src/main/resources/messages.properties
server/src/main/resources/messages_zh_CN.properties
server/src/main/resources/messages_en_US.properties
```

作用：

- `messages_zh_CN.properties`：中文文案。
- `messages_en_US.properties`：英文文案。
- `messages.properties`：默认兜底文案。

## 配置文件改动

修改：

```text
server/src/main/config/application.properties
server/src/main/config/test.properties
```

新增配置：

```properties
spring.messages.basename = messages
spring.messages.encoding = UTF-8
spring.messages.fallback-to-system-locale = false
```

这两个文件里原本已经有：

```properties
spring.freemarker.expose-request-attributes = true
spring.freemarker.request-context-attribute = request
```

这保证 `I18nConfig` 设置到 request 上的 `currentLang`、`currentLangTag`、`i18n` 能被 Freemarker 直接读取。

## 主要模板改动

这些模板统一把 HTML 语言改成动态值：

```ftl
<html lang="${currentLangTag!'zh-CN'}">
```

并把页面标题、按钮、提示文案替换成：

```ftl
${i18n.msg("xxx")}
```

涉及文件：

```text
server/src/main/resources/web/bpmn.ftl
server/src/main/resources/web/cadviewer.ftl
server/src/main/resources/web/code.ftl
server/src/main/resources/web/compress.ftl
server/src/main/resources/web/csv.ftl
server/src/main/resources/web/dcm.ftl
server/src/main/resources/web/drawio.ftl
server/src/main/resources/web/eml.ftl
server/src/main/resources/web/epub.ftl
server/src/main/resources/web/fileNotSupported.ftl
server/src/main/resources/web/heic.ftl
server/src/main/resources/web/html.ftl
server/src/main/resources/web/json.ftl
server/src/main/resources/web/markdown.ftl
server/src/main/resources/web/media.ftl
server/src/main/resources/web/msg.ftl
server/src/main/resources/web/needFilePasswordHeader.ftl
server/src/main/resources/web/ofd.ftl
server/src/main/resources/web/officePicture.ftl
server/src/main/resources/web/officeweb.ftl
server/src/main/resources/web/online3D.ftl
server/src/main/resources/web/pdf.ftl
server/src/main/resources/web/picture.ftl
server/src/main/resources/web/ppt.ftl
server/src/main/resources/web/svg.ftl
server/src/main/resources/web/tiff.ftl
server/src/main/resources/web/txt.ftl
server/src/main/resources/web/waiting.ftl
server/src/main/resources/web/xmind.ftl
server/src/main/resources/web/xml.ftl
```

主页相关模板：

```text
server/src/main/resources/web/main/index.ftl
server/src/main/resources/web/main/contact.ftl
server/src/main/resources/web/main/integrated.ftl
server/src/main/resources/web/main/record.ftl
server/src/main/resources/web/main/sponsor.ftl
```

主页新增语言切换入口：

```ftl
<a href="${i18n.url('zh')?html}">中文</a>
<a href="${i18n.url('en')?html}">English</a>
```

主页构造预览 URL 时会追加：

```javascript
lang=currentLang
```

## PDF/PPTX 预览改动

PPTX 默认 Office 转 PDF 后会走：

```text
server/src/main/resources/web/pdf.ftl
```

`pdf.ftl` 现在会把语言传给 PDF.js：

```javascript
viewerUrl += "&lang=" + encodeURIComponent('${currentLangTag!"zh-CN"}');
viewerUrl += "#page=${page}";
viewerUrl += "&pagemode=thumbs"; // 或 none
```

最终 iframe URL 形态应类似：

```text
pdfjs/web/viewer.html?file=...&lang=en-US#page=1&pagemode=thumbs
```

PDF.js 内层文件修改：

```text
server/src/main/resources/static/pdfjs/web/viewer.mjs
server/src/main/resources/static/pdfjs/web/viewer.html
```

`viewer.mjs` 增加语言规范化：

```javascript
function normalizeKkLocale(lang) {
  const value = (lang || "").trim().toLowerCase();
  if (value === "en" || value.startsWith("en-")) {
    return "en-US";
  }
  if (value === "zh" || value.startsWith("zh-")) {
    return "zh-CN";
  }
  return lang || "en-US";
}
```

并从 query/hash 读取：

```javascript
lang
locale
```

`viewer.html` 修改为带版本号，避免浏览器缓存老的 `viewer.mjs`：

```html
<script src="viewer.mjs?v=kk-i18n-20260604" type="module"></script>
```

## 第三方内嵌预览改动

### xlsx

文件：

```text
server/src/main/resources/web/officeweb.ftl
```

Luckysheet 语言改为：

```javascript
const officewebLang = '${((currentLang!"zh") == "en")?string("en","zh")}';
```

并传入：

```javascript
luckysheet.create({
  lang: officewebLang
});
```

### csv

文件：

```text
server/src/main/resources/web/csv.ftl
```

改为：

```javascript
x_spreadsheet.locale('${((currentLang!"zh") == "en")?string("en","zh-cn")}');
```

### CAD

文件：

```text
server/src/main/resources/web/cadviewer.ftl
```

改为：

```javascript
var cadviewerLanguage = '${((currentLang!"zh") == "en")?string("English","Chinese-Simplified")}';
cvjs_loadCADViewerLanguage(cadviewerLanguage);
```

### drawio

文件：

```text
server/src/main/resources/web/drawio.ftl
```

iframe URL 中追加：

```text
lang=en
```

或：

```text
lang=zh
```

### ofd

文件：

```text
server/src/main/resources/web/ofd.ftl
server/src/main/resources/static/ofd/index.html
```

外层 iframe 追加：

```text
&lang=${currentLang!'zh'}
```

静态 `ofd/index.html` 根据 `lang=en` 替换常见工具栏标题、提示、alert 文案。

### eml

文件：

```text
server/src/main/resources/web/eml.ftl
server/src/main/resources/static/eml/index.html
```

外层 iframe 追加：

```text
&lang=${currentLang!'zh'}
```

静态 `eml/index.html` 根据 `lang=en` 替换 Headers、Body、Attachments 等标签。

### msg

文件：

```text
server/src/main/resources/web/msg.ftl
server/src/main/resources/static/msg/index.html
```

外层 iframe 追加：

```text
&lang=${currentLang!'zh'}
```

静态 `msg/index.html` 根据 `lang=en` 用 MutationObserver 替换 React 页面渲染出的常见中文标签。

## 压缩包内嵌预览

文件：

```text
server/src/main/resources/web/compress.ftl
```

压缩包里点击文件进行内嵌预览时，现在会追加：

```javascript
previewUrl += "&lang=${currentLang!'zh'}";
```

这样压缩包内的 Office、PDF、图片、文本等嵌套预览也能继承当前语言。

## video 和图片 iframe 高度

### 视频

文件：

```text
server/src/main/resources/web/media.ftl
```

调整为页面和播放器容器全高：

```css
html,
body {
  height: 100%;
}

.video {
  position: fixed;
  inset: 0;
}

.video iframe,
.video video,
.video canvas {
  width: 100%;
  height: 100%;
}
```

### 图片

文件：

```text
server/src/main/resources/web/picture.ftl
```

调整为图片预览容器自适应视口，并修正隐藏容器闭合标签。

## 已做的静态检查和编译

当前机器已使用 JDK 21 成功编译 `server` 模块。

编译命令：

```powershell
& "$env:USERPROFILE\.m2\wrapper\dists\apache-maven-3.9.12\17d42861\bin\mvn.cmd" -B -T 1 -pl server "-Dmaven.test.skip=true" package
```

编译结果：

```text
BUILD SUCCESS
server/target/kkFileView-5.0.0.jar
server/target/kkFileView-5.0.0.zip
server/target/kkFileView-5.0.0.tar.gz
```

已经做过这些静态检查：

```text
NO_MISSING_I18N_KEYS
NO_DUPES
git diff --check
```

结果：

- 多语言 key 没有缺失。
- 多语言 key 没有重复。
- `git diff --check` 没有实际 whitespace 错误，只有 Windows 换行提示。

## 部署后验证

### 1. 验证普通预览

访问：

```text
/onlinePreview?url=xxx&lang=en
```

页面 HTML 应该出现：

```html
<html lang="en-US">
```

访问：

```text
/onlinePreview?url=xxx&lang=zh
```

页面 HTML 应该出现：

```html
<html lang="zh-CN">
```

### 2. 验证 PPTX/PDF

PPTX 默认转 PDF 后，浏览器开发者工具里查看 iframe 地址，应包含：

```text
pdfjs/web/viewer.html
&lang=en-US
```

并且 hash 后面还应保留页码和侧栏参数：

```text
#page=1&pagemode=thumbs
```

### 3. 验证 PDF.js 缓存

确认加载的是新版：

```text
viewer.mjs?v=kk-i18n-20260604
```

如果还是老的 `viewer.mjs`，说明静态资源没部署成功或浏览器/CDN 缓存未刷新。

### 4. 验证压缩包内预览

打开压缩包预览页，点击压缩包里的文件，内嵌 iframe 地址应包含：

```text
lang=en
```

### 5. 验证第三方 viewer

重点验证：

```text
xlsx
csv
ofd
eml
msg
drawio
cad
```

这些页面有独立 iframe 或第三方 viewer，最容易漏语言参数。

## 已知边界

- 文件内容本身不会翻译，只翻译预览系统 UI。
- 部分第三方 viewer 没有完整语言包入口，只能翻译外层标题和常见按钮/标签。
- 如果线上启动脚本使用的不是 `application.properties` 或 `test.properties`，需要把 `spring.messages.*` 配置同步到实际使用的配置文件。
- 如果部署后 `lang=en` 仍不生效，优先检查实际部署的静态文件是否包含新版 `viewer.mjs?v=kk-i18n-20260604`。
