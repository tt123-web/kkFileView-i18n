<!DOCTYPE html>
<html lang="${currentLangTag!'zh-CN'}">
<head>
    <meta charset="utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>${i18n.msg("home.title")}</title>
    <link rel="icon" href="./favicon.ico" type="image/x-icon">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=IBM+Plex+Sans:wght@400;500;600;700&family=JetBrains+Mono:wght@400;600&family=Space+Grotesk:wght@500;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/loading.css"/>
    <link rel="stylesheet" href="bootstrap/css/bootstrap.min.css"/>
    <link rel="stylesheet" href="bootstrap-table/bootstrap-table.min.css"/>
    <link rel="stylesheet" href="css/theme.css"/>
    <link rel="stylesheet" href="css/main-pages.css?v=v1-polish-20260411-5"/>
    <script type="text/javascript" src="js/jquery-3.6.1.min.js"></script>
    <script type="text/javascript" src="js/jquery.form.min.js"></script>
    <script type="text/javascript" src="bootstrap/js/bootstrap.min.js"></script>
    <script type="text/javascript" src="bootstrap-table/bootstrap-table.min.js"></script>
    <script type="text/javascript" src="js/base64.min.js"></script>
    <script type="text/javascript" src="js/crypto-js.js"></script>
    <script type="text/javascript" src="js/aes.js"></script>
    <style>
        .file-icon {
            margin-right: 8px;
            font-size: 14px;
        }

        #table a:not(.btn) {
            color: var(--text) !important;
        }

        #table a:not(.btn):hover {
            color: var(--brand) !important;
        }

        .language-switch {
            float: right;
            margin-top: 8px;
        }

        .language-switch a {
            color: rgba(255, 255, 255, 0.82);
            padding: 7px 8px;
            display: inline-block;
            text-decoration: none;
        }

        .language-switch a.active {
            color: #fff;
            font-weight: 600;
        }
    </style>
</head>

<body class="app-shell app-home">

<#-- 删除文件验证码弹窗  -->
<#if deleteCaptcha >
<div id="deleteCaptchaModal" class="modal fade" tabindex="-1" role="dialog">
    <div class="modal-dialog modal-sm" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                <h4 class="modal-title">${i18n.msg("home.delete.title")}</h4>
            </div>
            <br>
            <input type="text" id="deleteCaptchaFileName" style="display: none">
            <div class="modal-body input-group">
                <span style="display: table-cell; vertical-align: middle;">
                    <img id="deleteCaptchaImg" alt="deleteCaptchaImg" src="">
                    &nbsp;&nbsp;&nbsp;&nbsp;
                </span>
                <input type="text" id="deleteCaptchaText" class="form-control" placeholder="${i18n.msg("home.delete.captcha.placeholder")}">
            </div>
            <div class="modal-footer" style="text-align: center">
                <button type="button" id="deleteCaptchaConfirmBtn" class="btn btn-danger">${i18n.msg("home.delete.confirm")}</button>
                <button type="button" class="btn btn-default" data-dismiss="modal">${i18n.msg("home.action.cancel")}</button>
            </div>
        </div>
    </div>
</div>
</#if>

<nav class="site-nav navbar navbar-inverse navbar-fixed-top">
    <div class="container">
        <div class="navbar-header">
            <a class="navbar-brand" href="https://kkview.cn" target='_blank'>kkFileView</a>
        </div>
        <ul class="nav navbar-nav">
            <li class="active"><a href="./index">${i18n.msg("nav.home")}</a></li>
            <li><a href="./integrated">${i18n.msg("nav.integrated")}</a></li>
            <li><a href="./record">${i18n.msg("nav.record")}</a></li>
            <li><a href="./sponsor">${i18n.msg("nav.sponsor")}</a></li>
            <li><a href="./contact">${i18n.msg("nav.contact")}</a></li>
        </ul>
        <div class="language-switch" aria-label="${i18n.msg("app.language.switch")}">
            <a href="${i18n.url('zh')?html}" class="<#if currentLang == 'zh'>active</#if>">${i18n.msg("app.lang.zh")}</a>
            <a href="${i18n.url('en')?html}" class="<#if currentLang == 'en'>active</#if>">${i18n.msg("app.lang.en")}</a>
        </div>
    </div>
</nav>

<div class="page-shell">
    <div class="container" role="main">
        <section class="hero-section">
            <div class="hero-grid single">
                <div class="hero-copy">
                    <div class="home-hero-layout">
                        <div class="home-hero-copy">
                    <span class="eyebrow">${i18n.msg("home.hero.eyebrow")}</span>
                <h1 class="hero-title">${i18n.msg("home.hero.title")}</h1>
                    <p class="hero-subtitle">
                        ${i18n.msg("home.hero.subtitle")}
                    </p>
                    <div class="hero-actions">
                        <a class="hero-link primary" href="#demo-lab">${i18n.msg("home.hero.start")}</a>
                        <a class="hero-link secondary" href="./integrated">${i18n.msg("home.hero.integration")}</a>
                        <a class="hero-link secondary" href="./record">${i18n.msg("nav.record")}</a>
                        <a class="hero-link secondary" href="./sponsor">${i18n.msg("nav.sponsor")}</a>
                    </div>
                        </div>
                        <div class="home-hero-side">
                    <div class="doc-stack" aria-hidden="true">
                        <div class="doc-sheet sheet-word">
                            <img src="images/hero-icons/word.svg" alt="Word">
                            <span>DOCX</span>
                        </div>
                        <div class="doc-sheet sheet-excel">
                            <img src="images/hero-icons/excel.svg" alt="Excel">
                            <span>XLSX</span>
                        </div>
                        <div class="doc-sheet sheet-powerpoint">
                            <img src="images/hero-icons/powerpoint.svg" alt="PowerPoint">
                            <span>PPTX</span>
                        </div>
                        <div class="doc-sheet sheet-pdf">
                            <img src="images/hero-icons/pdf.svg" alt="PDF">
                            <span>PDF</span>
                        </div>
                    </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <section class="feature-section">
            <div class="section-heading">
                <div>
                    <span class="eyebrow">${i18n.msg("home.feature.eyebrow")}</span>
                    <h2>${i18n.msg("home.feature.title")}</h2>
                </div>
                <p>
                    ${i18n.msg("home.feature.desc")}
                </p>
            </div>
            <div class="feature-grid">
                <article class="feature-card">
                    <span class="tag brand">Office</span>
                    <h3>${i18n.msg("home.feature.office.title")}</h3>
                    <p>${i18n.msg("home.feature.office.desc")}</p>
                    <ul>
                        <li>doc / docx / xls / xlsx / ppt / pptx / csv / tsv</li>
                        <li>wps / dps / et / ett / wpt</li>
                        <li>odt / ods / odp / ott / fodt / fods</li>
                    </ul>
                </article>
                <article class="feature-card">
                    <span class="tag highlight">Engineering</span>
                    <h3>${i18n.msg("home.feature.engineering.title")}</h3>
                    <p>${i18n.msg("home.feature.engineering.desc")}</p>
                    <ul>
                        <li>dwg / dxf / dwf / dwt / plt / cf2</li>
                        <li>obj / 3ds / stl / gltf / glb / fbx / dae</li>
                        <li>ifc / step / iges / fcstd / bim / brep</li>
                    </ul>
                </article>
                <article class="feature-card">
                    <span class="tag">Image</span>
                    <h3>${i18n.msg("home.feature.image.title")}</h3>
                    <p>${i18n.msg("home.feature.image.desc")}</p>
                    <ul>
                        <li>jpg / png / gif / bmp / webp / heic</li>
                        <li>tif / tiff / tga / svg / wmf / emf</li>
                        <li>${i18n.msg("home.feature.image.item.interaction")}</li>
                    </ul>
                </article>
                <article class="feature-card">
                    <span class="tag brand">Archive</span>
                    <h3>${i18n.msg("home.feature.archive.title")}</h3>
                    <p>${i18n.msg("home.feature.archive.desc")}</p>
                    <ul>
                        <li>zip / rar / jar / tar / gzip / 7z</li>
                        <li>txt / md / xml / java / js / css / py / php</li>
                        <li>${i18n.msg("home.feature.archive.item.browse")}</li>
                    </ul>
                </article>
                <article class="feature-card">
                    <span class="tag warn">Media</span>
                    <h3>${i18n.msg("home.feature.media.title")}</h3>
                    <p>${i18n.msg("home.feature.media.desc")}</p>
                    <ul>
                        <li>mp3 / wav / mp4 / flv / avi / mov / mkv</li>
                        <li>eml / msg 邮件文件</li>
                        <li>epub / ofd / xmind / bpmn / drawio / dcm</li>
                    </ul>
                </article>
                <article class="feature-card">
                    <span class="tag">Security</span>
                    <h3>${i18n.msg("home.feature.access.title")}</h3>
                    <p>${i18n.msg("home.feature.access.desc")}</p>
                    <ul>
                        <li>${i18n.msg("home.feature.access.item.protocol")}</li>
                        <li>${i18n.msg("home.feature.access.item.options")}</li>
                        <li>${i18n.msg("home.feature.access.item.local")}</li>
                    </ul>
                </article>
            </div>
        </section>

        <section class="workspace-section" id="demo-lab">
            <div class="workspace-card">
                <div class="workspace-header">
                    <div>
                        <span class="eyebrow">${i18n.msg("home.workspace.eyebrow")}</span>
                        <h3>${i18n.msg("home.workspace.title")}</h3>
                        <p>${i18n.msg("home.workspace.desc")}</p>
                    </div>
                    <div class="note-row">
                        <span class="note-pill">${i18n.msg("home.note.url")}</span>
                        <span class="note-pill">${i18n.msg("home.note.directory")}</span>
                        <span class="note-pill">${i18n.msg("home.note.pagination")}</span>
                        <span class="note-pill">${i18n.msg("home.note.search")}</span>
                    </div>
                </div>

                <div class="source-grid">
                    <div class="source-card">
                        <h4>${i18n.msg("home.url.title")}</h4>
                        <p>${i18n.msg("home.url.desc")}</p>
                        <#if "${kkkey}" != "false" >
                            <p>
                                ${i18n.msg("home.key.enabled")}
                                <#if isshowkey>
                                    ${i18n.msg("home.key.current")} <span class="text-highlight">${kkkey}</span>
                                <#else>
                                    ${i18n.msg("home.key.contact")}
                                </#if>
                            </p>
                        </#if>
                        <div class="preview-panel">
                            <form action="${baseUrl}onlinePreview" target="_blank" id="previewByUrl">
                                <input type="hidden" name="url"/>
                                <div class="preview-options">
                                    <div class="preview-switches">
                                        <label><input type="checkbox" name="forceUpdatedCache" value="true"/> ${i18n.msg("home.option.forceCache")}</label>
                                        <label><input type="checkbox" name="kkagent" value="true"/> ${i18n.msg("home.option.proxy")}</label>
                                        <label><input type="checkbox" id="encryption" name="encryption" value="aes"/> ${i18n.msg("home.option.aes")}</label>
                                    </div>
                                    <div class="preview-grid">
                                        <input type="text" id="filePassword" name="filePassword" class="form-control" placeholder="${i18n.msg("home.placeholder.password")}"/>
                                        <input type="text" id="page" name="page" class="form-control" placeholder="${i18n.msg("home.placeholder.page")}"/>
                                        <input type="text" id="highlightall" name="highlightall" class="form-control" placeholder="${i18n.msg("home.placeholder.highlight")}"/>
                                        <input type="text" id="watermarkTxt" name="watermarkTxt" class="form-control" placeholder="${i18n.msg("home.placeholder.watermark")}"/>
                                        <#if isshowkey>
                                            <input type="text" id="kkkey" name="key" class="form-control" placeholder="${i18n.msg("home.placeholder.key")}"/>
                                        </#if>
                                    </div>
                                </div>
                                <div class="preview-url">
                                    <input type="text" id="_url" class="form-control" placeholder="${i18n.msg("home.placeholder.url")}"/>
                                    <input type="submit" value="${i18n.msg("home.action.preview")}" class="preview-submit">
                                </div>
                            </form>
                            <div class="alert alert-danger alert-dismissable hide" role="alert" id="previewCheckAlert">
                                <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                                    <span aria-hidden="true">&times;</span>
                                </button>
                                <strong>${i18n.msg("home.validation.url")}</strong>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="section-heading">
                    <div>
                        <span class="eyebrow">${i18n.msg("home.local.eyebrow")}</span>
                        <h2>${i18n.msg("home.local.title")}</h2>
                    </div>
                </div>

                <div class="toolbar-grid">
                    <div class="toolbar-card">
                        <h4>${i18n.msg("home.file.operation")}</h4>
                        <#if fileUploadDisable == false>
                            <form enctype="multipart/form-data" id="fileUpload">
                                <div class="toolbar-inline">
                                    <input type="file" id="file" name="file" class="form-control"/>
                                    <input type="button" id="fileUploadBtn" class="btn toolbar-btn" value="${i18n.msg("home.file.upload")}"/>
                                    <input type="button" id="newFolderBtn" class="btn toolbar-btn" value="${i18n.msg("home.folder.new")}"/>
                                </div>
                            </form>
                        <#else>
                            <div class="disabled-upload">
                                <div class="alert alert-warning">
                                    <span class="glyphicon glyphicon-info-sign"></span>
                                    ${i18n.msg("home.upload.disabled")}
                                </div>
                            </div>
                        </#if>
                    </div>
                    <div class="toolbar-card">
                        <h4>${i18n.msg("home.search.title")}</h4>
                        <div class="toolbar-inline">
                            <input type="text" id="searchInput" class="form-control" placeholder="${i18n.msg("home.search.placeholder")}" value="${searchText!''}">
                            <button class="btn toolbar-btn" type="button" onclick="performSearch()">${i18n.msg("home.search.action")}</button>
                            <button class="btn toolbar-btn" type="button" onclick="clearSearch()">${i18n.msg("home.search.clear")}</button>
                        </div>
                    </div>
                </div>

                <ol class="modern-breadcrumb" id="pathBreadcrumb" style="display: none;">
                    <li><a href="javascript:void(0);" onclick="changeDirectory('')">${i18n.msg("home.breadcrumb.root")}</a></li>
                </ol>

                <div class="modal fade" id="newFolderModal" tabindex="-1" role="dialog">
                    <div class="modal-dialog" role="document">
                        <div class="modal-content">
                            <div class="modal-header">
                                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                                    <span aria-hidden="true">&times;</span>
                                </button>
                                <h4 class="modal-title">${i18n.msg("home.folder.new")}</h4>
                            </div>
                            <div class="modal-body">
                                <input type="text" id="newFolderName" class="form-control" placeholder="${i18n.msg("home.folder.name.placeholder")}"/>
                            </div>
                            <div class="modal-footer">
                                <button type="button" class="btn toolbar-btn" onclick="createNewFolder()">${i18n.msg("home.action.create")}</button>
                                <button type="button" class="btn btn-default" data-dismiss="modal">${i18n.msg("home.action.cancel")}</button>
                            </div>
                        </div>
                    </div>
                </div>

                <table id="table" data-pagination="true"></table>
            </div>
        </section>
    </div>
</div>

<div class="loading_container" style="position: fixed;">
    <div class="spinner">
        <div class="spinner-container container1">
            <div class="circle1"></div>
            <div class="circle2"></div>
            <div class="circle3"></div>
            <div class="circle4"></div>
        </div>
        <div class="spinner-container container2">
            <div class="circle1"></div>
            <div class="circle2"></div>
            <div class="circle3"></div>
            <div class="circle4"></div>
        </div>
        <div class="spinner-container container3">
            <div class="circle1"></div>
            <div class="circle2"></div>
            <div class="circle3"></div>
            <div class="circle4"></div>
        </div>
    </div>
</div>
<#if beian?? && beian != "default">
    <div class="site-footer">
        <a target="_blank" href="https://beian.miit.gov.cn/">${beian}</a>
    </div>
</#if>
<script>
    // 全局变量
    var currentPath = '';
    var currentSearchText = '';
    var currentLang = '${currentLang!"zh"}';
    var keyAccessHint = '<#if isshowkey><#if "${kkkey}" != "false" >${kkkey?js_string}</#if><#else>${i18n.msg("home.key.admin")?js_string}</#if>';
    var aesPromptText = '<#if isshowaeskey><#if aeskey?? && aeskey != "false" && aeskey != "">${i18n.msg("home.prompt.aes.current")?js_string}${aeskey?js_string}<#else>${i18n.msg("home.prompt.aes.admin")?js_string}</#if><#else>${i18n.msg("home.prompt.aes.input")?js_string}</#if>';
    var i18nText = {
        deletePasswordError: '${i18n.msg("home.delete.password.error")?js_string}',
        confirmDeleteFolder: '${i18n.msg("home.confirm.delete.folder")?js_string}',
        confirmDeleteFile: '${i18n.msg("home.confirm.delete.file")?js_string}',
        promptPassword: '${i18n.msg("home.prompt.password")?js_string}',
        keyRequired: '${i18n.msg("home.key.required")?js_string}',
        tableName: '${i18n.msg("home.table.name")?js_string}',
        tableType: '${i18n.msg("home.table.type")?js_string}',
        tableModified: '${i18n.msg("home.table.modified")?js_string}',
        tableSize: '${i18n.msg("home.table.size")?js_string}',
        tableAction: '${i18n.msg("home.table.action")?js_string}',
        tableFolder: '${i18n.msg("home.table.folder")?js_string}',
        tableFile: '${i18n.msg("home.table.file")?js_string}',
        tableEnter: '${i18n.msg("home.table.enter")?js_string}',
        tableDelete: '${i18n.msg("home.table.delete")?js_string}',
        tablePreview: '${i18n.msg("home.table.preview")?js_string}',
        breadcrumbRoot: '${i18n.msg("home.breadcrumb.root")?js_string}',
        folderRequired: '${i18n.msg("home.alert.folder.required")?js_string}',
        folderInvalid: '${i18n.msg("home.alert.folder.invalid")?js_string}',
        folderCreateFailed: '${i18n.msg("home.alert.folder.create.failed")?js_string}',
        folderCreateRetry: '${i18n.msg("home.alert.folder.retry")?js_string}',
        fileSelect: '${i18n.msg("home.alert.file.select")?js_string}',
        uploadFailed: '${i18n.msg("home.alert.upload.failed")?js_string}',
        uploadAdmin: '${i18n.msg("home.alert.upload.admin")?js_string}',
        uploadMax: '${i18n.msg("home.alert.upload.max", "上传的文件不能超过{0}喔！！！")?replace("{0}", size)?js_string}',
        uploadUnsupported: '${i18n.msg("home.alert.upload.unsupported", "您的浏览器暂不支持上传，确保上传文件不要超过{0}")?replace("{0}", size)?js_string}',
        uploadWarning: '${i18n.msg("home.alert.upload.warning")?js_string}',
        uploadZero: '${i18n.msg("home.alert.upload.zero")?js_string}',
        uploadRetry: '${i18n.msg("home.alert.upload.retry")?js_string}'
    };
    
    <#if deleteCaptcha >
        $("#deleteCaptchaImg").click(function() {
            $("#deleteCaptchaImg").attr("src","${baseUrl}deleteFile/captcha?timestamp=" + new Date().getTime());
        });
        $("#deleteCaptchaConfirmBtn").click(function() {
            var fileName = $("#deleteCaptchaFileName").val();
            var deleteCaptchaText = $("#deleteCaptchaText").val();
            $.get('${baseUrl}deleteFile?fileName=' + fileName +'&password=' + deleteCaptchaText, function(data){
                if ("删除文件失败，密码错误！" === data.msg) {
                    alert(i18nText.deletePasswordError);
                } else {
                    $('#table').bootstrapTable("refresh", {});
                    $("#deleteCaptchaText").val("");
                    $("#deleteCaptchaModal").modal("hide");
                }
            });
        });
        function deleteFile(fileName, isFolder) {
            var message = isFolder ? i18nText.confirmDeleteFolder : i18nText.confirmDeleteFile;
            if (window.confirm(message)) {
                $("#deleteCaptchaImg").click();
                $("#deleteCaptchaFileName").val(fileName);
                $("#deleteCaptchaText").val("");
                $("#deleteCaptchaModal").modal("show");
            }
        }
    <#else>
        function deleteFile(fileName, isFolder) {
            var message = isFolder ? i18nText.confirmDeleteFolder : i18nText.confirmDeleteFile;
            if (window.confirm(message)) {
                password = prompt(i18nText.promptPassword);
                $.ajax({
                    url: '${baseUrl}deleteFile?fileName=' + fileName +'&password='+password,
                    success: function (data) {
                        if ("删除文件失败，密码错误！" === data.msg) {
                            alert(i18nText.deletePasswordError);
                        } else {
                            $("#table").bootstrapTable("refresh", {});
                        }
                    }
                });
            } else {
                return false;
            }
        }
    </#if>

    function showLoadingDiv() {
        var height = window.document.documentElement.clientHeight - 1;
        $(".loading_container").css("height", height).show();
    }

    function checkUrl(url) {
        <#if "${kkkey}" != "false" >
            var kkkey = document.getElementById("kkkey");
            if (!kkkey || kkkey.value == "") {
                alert(i18nText.keyRequired + keyAccessHint);
                return false;
            }
        </#if>
        //url= 协议://(ftp的登录信息)[IP|域名](:端口号)(/或?请求参数)
        var strRegex = '^((https|http|ftp|file)://)'//(https或http或ftp或file)
        var re = new RegExp(strRegex, 'i');//i不区分大小写
        //将url做uri转码后再匹配，解除请求参数中的中文和空字符影响
        return re.test(encodeURI(url));
    }

    $(function () {
        // 初始化面包屑导航
        updateBreadcrumb('');
        
        // 初始化表格
        initTable();
        
        // 新建文件夹按钮事件
        $('#newFolderBtn').click(function() {
            $('#newFolderName').val('');
            $('#newFolderModal').modal('show');
        });
        
        // 上传文件按钮事件
        $("#fileUploadBtn").click(function () {
            uploadFile();
        });
        
        // 预览表单提交处理
        $('#previewByUrl').submit(function(e) {
            e.preventDefault(); // 阻止默认提交行为
            handlePreview();
            return false;
        });
        
        // 搜索框回车键事件
        $('#searchInput').keypress(function(e) {
            if (e.which == 13) {
                performSearch();
                return false;
            }
        });
    });
    

    function initTable() {
        $('#table').bootstrapTable({
            url: 'listFiles',
            method: 'POST',
            contentType: "application/x-www-form-urlencoded",
            queryParams: function(params) {
                return {
                    path: currentPath,
                    searchText: currentSearchText,
                    page: params.offset / params.limit,
                    size: params.limit,
                    sort: params.sort,
                    order: params.order
                };
            },
            responseHandler: function(res) {
                return {
                    rows: res.data,
                    total: res.total
                };
            },
            sidePagination: 'server',
            pagination: true,
            pageSize: ${homePageSize},
            pageNumber: ${homePageNumber}, // 初始化加载页
            pageList: [5, 10, 20, 30, 50, 100],
            search: false,
            searchOnEnterKey: false,
            showSearchButton: false,
            showRefresh: false,
            showColumns: false,
            clickToSelect: true,
            locale: currentLang,
            columns: [{
                field: 'name',
                title: i18nText.tableName,
                sortable: true,
                width: '40%',
                formatter: function(value, row, index) {
                    var iconClass = row.isDirectory ? 'glyphicon glyphicon-folder-open' : 'glyphicon glyphicon-file';
                    var iconColor = row.isDirectory ? '#f0ad4e' : '#337ab7';
                    
                    // 高亮显示搜索关键词
                    var displayName = value;
                    if (currentSearchText && currentSearchText.trim() !== '') {
                        var regex = new RegExp(currentSearchText, 'gi');
                        displayName = value.replace(regex, function(match) {
                            return '<span class="text-highlight">' + match + '</span>';
                        });
                    }
                    
                    if (row.isDirectory) {
                        return '<span class="' + iconClass + ' file-icon" style="color:' + iconColor + '"></span>' +
                               '<a href="javascript:void(0)" onclick="changeDirectory(\'' + row.fullPath + '\')" style="color: #333;">' + displayName + '</a>';
                    } else {
                        // 构建预览URL
                        var previewUrl = buildFilePreviewUrl(row);
                        return '<span class="' + iconClass + ' file-icon" style="color:' + iconColor + '"></span>' +
                               '<a target="_blank" href="' + previewUrl + '" style="color: #333;">' + displayName + '</a>';
                    }
                }
            }, {
                field: 'isDirectory',
                title: i18nText.tableType,
                sortable: true,
                width: '10%',
                align: 'center',
                formatter: function(value) {
                    return value ? '<span class="label label-warning">' + i18nText.tableFolder + '</span>' : '<span class="label label-primary">' + i18nText.tableFile + '</span>';
                }
            }, {
                field: 'lastModified',
                title: i18nText.tableModified,
                sortable: true,
                width: '20%',
                formatter: function(value) {
                    if (value) {
                        return new Date(value).toLocaleString();
                    }
                    return '';
                }
            }, {
                field: 'size',
                title: i18nText.tableSize,
                sortable: true,
                width: '10%',
                align: 'right',
                formatter: function(value, row) {
                    if (row.isDirectory) {
                        return '<span class="text-muted">-</span>';
                    }
                    if (value) {
                        if (value < 1024) {
                            return value + ' B';
                        } else if (value < 1024 * 1024) {
                            return (value / 1024).toFixed(2) + ' KB';
                        } else {
                            return (value / (1024 * 1024)).toFixed(2) + ' MB';
                        }
                    }
                    return '';
                }
            }, {
                field: 'action',
                title: i18nText.tableAction,
                align: 'center',
                width: '20%',
                events: {
                    'click .btn-info': function(e, value, row, index) {
                        if (row.isDirectory) {
                            changeDirectory(row.fullPath);
                        }
                    },
                    'click .btn-success': function(e, value, row, index) {
                        // 预览链接会自动在新窗口打开，这里不需要额外处理
                    },
                    'click .btn-danger': function(e, value, row, index) {
                        if (row.isDirectory) {
                            deleteFile(encodeURIComponent(Base64.encode("http://"+row.fullPath)), true);
                        } else {
                            deleteFile(encodeURIComponent(Base64.encode("http://"+row.relativePath)), false);
                        }
                    }
                },
                formatter: function(value, row, index) {
                    if (row.isDirectory) {
                        return '<button class="btn btn-info btn-sm">' + i18nText.tableEnter + '</button>' +
                               '<button class="btn btn-danger btn-sm" style="margin-left:5px;">' + i18nText.tableDelete + '</button>';
                    } else {
                        var previewUrl = buildFilePreviewUrl(row);
                        return '<a class="btn btn-success btn-sm" target="_blank" href="' + previewUrl + '">' + i18nText.tablePreview + '</a>' +
                               '<button class="btn btn-danger btn-sm" style="margin-left:5px;">' + i18nText.tableDelete + '</button>';
                    }
                }
            }],
            rowStyle: function(row, index) {
                return {
                    classes: row.isDirectory ? 'folder-row' : 'file-row'
                };
            },
            onPostBody: function() {
                // 表格渲染完成后，调整表头对齐方式
                $('.fixed-table-header th').css('vertical-align', 'middle');
            }
        }).on('load-success.bs.table', function (e, data) {
            console.log('表格数据加载成功');
        }).on('load-error.bs.table', function (e, status) {
            console.error('表格数据加载失败:', status);
        });
    }
    
    // 构建文件预览URL
    function buildFilePreviewUrl(row) {
        // 构建预览URL
        var previewUrl = '${baseUrl}onlinePreview?url=' + encodeURIComponent(Base64.encode('${baseUrl}' + row.relativePath));
        <#if "${kkkey}" != "false">
            <#if isshowkey>
                previewUrl += '&key=${kkkey}';
            </#if>
        </#if>
        previewUrl += '&lang=' + encodeURIComponent(currentLang);
        return previewUrl;
    }
    
    // 切换目录
    function changeDirectory(path) {
        currentPath = path;
        currentSearchText = ''; // 切换目录时清空搜索
        $('#searchInput').val('');
        updateBreadcrumb(path);
        $('#table').bootstrapTable('refresh', {
            silent: true
        });
    }
    
    // 更新面包屑导航
    function updateBreadcrumb(path) {
        var breadcrumb = $('#pathBreadcrumb');
        breadcrumb.empty();
        
        if (path) {
            breadcrumb.show();
            breadcrumb.append('<li><a href="javascript:void(0);" onclick="changeDirectory(\'\')">' + i18nText.breadcrumbRoot + '</a></li>');
            var parts = path.split('/').filter(Boolean);
            var currentPath = '';
            
            parts.forEach(function(part, index) {
                currentPath += (currentPath ? '/' : '') + part;
                if (index < parts.length - 1) {
                    breadcrumb.append('<li><a href="javascript:void(0);" onclick="changeDirectory(\'' + currentPath + '\')">' + part + '</a></li>');
                } else {
                    breadcrumb.append('<li class="active">' + part + '</li>');
                }
            });
        } else {
            breadcrumb.hide();
        }
    }
    
    // 执行搜索
    function performSearch() {
        currentSearchText = $('#searchInput').val().trim();
        $('#table').bootstrapTable('refresh', {
            silent: true
        });
    }
    
    // 清除搜索
    function clearSearch() {
        currentSearchText = '';
        $('#searchInput').val('');
        $('#table').bootstrapTable('refresh', {
            silent: true
        });
    }
    
    // 创建新文件夹
    function createNewFolder() {
        var folderName = $('#newFolderName').val();
        if (!folderName) {
            alert(i18nText.folderRequired);
            return;
        }
        
        // 验证文件夹名称合法性
        if (/[<>:"/\\|?*]/.test(folderName)) {
            alert(i18nText.folderInvalid);
            return;
        }
        
        $.ajax({
            url: 'createFolder',
            type: 'POST',
            data: {
                path: currentPath,
                folderName: folderName
            },
            success: function(response) {
                if (response.code === 0) {
                    $('#newFolderModal').modal('hide');
                    $('#table').bootstrapTable('refresh');
                } else {
                    alert(i18nText.folderCreateFailed + ' ' + response.msg);
                }
            },
            error: function() {
                alert(i18nText.folderCreateRetry);
            }
        });
    }
    
    // 上传文件
    function uploadFile() {
        var filepath = $("#file").val();
        if(!checkFileSize(filepath)) {
            return false;
        }
        
        // 检查是否选择了文件
        if (!filepath) {
            alert(i18nText.fileSelect);
            return false;
        }
        
        showLoadingDiv();
        
        // 创建FormData对象
        var formData = new FormData();
        var file = $('#file')[0].files[0];
        formData.append('file', file);
        formData.append('path', currentPath);
        
        $.ajax({
            url: 'fileUpload',
            type: 'POST',
            data: formData,
            processData: false,
            contentType: false,
            success: function (data) {
                if (data.code === 0) {
                    $('#table').bootstrapTable('refresh');
                    $("#file").val(''); // 清空文件选择
                } else {
                    alert(i18nText.uploadFailed + ' ' + data.msg);
                }
                $(".loading_container").hide();
            },
            error: function () {
                alert(i18nText.uploadAdmin);
                $(".loading_container").hide();
            }
        });
    }
    
    // 处理预览
    function handlePreview() {
        var _url = $("#_url").val();
        if (!checkUrl(_url)) {
            $("#previewCheckAlert").addClass("show");
            window.setTimeout(function () {
                $("#previewCheckAlert").removeClass("show");
            }, 3000);
            return false;
        }
        
        var checkbox = document.getElementById('encryption');
        var isChecked = checkbox.checked;
        var urlaes;
        
        if(isChecked){
            password = prompt(aesPromptText);
            if (password === null || password === undefined) {
                return false;
            }
            urlaes = aesEncrypt(_url, password);        
        }else{
            urlaes = Base64.encode(_url);
        }
        
        // 构建预览URL
        var previewUrl = buildPreviewUrl(urlaes, isChecked);
        
        // 在新窗口打开
        window.open(previewUrl, '_blank');
    }
    
    // 构建预览URL
    function buildPreviewUrl(encodedUrl, isEncrypted) {
        var baseUrl = '${baseUrl}onlinePreview?';
        var params = [];
        
        // 添加编码后的URL
        params.push('url=' + encodeURIComponent(encodedUrl));
        
        // 添加复选框参数
        if ($('#previewByUrl [name=forceUpdatedCache]').is(':checked')) {
            params.push('forceUpdatedCache=true');
        }
        if ($('#previewByUrl [name=pdfAutoFetch]').is(':checked')) {
            params.push('pdfAutoFetch=true');
        }
        if ($('#previewByUrl [name=kkagent]').is(':checked')) {
            params.push('kkagent=true');
        }
        if (isEncrypted) {
            params.push('encryption=aes');
        }
        
        // 添加文本输入框参数（只添加有值的）
        var filePassword = $('#filePassword').val();
        if (filePassword) {
            params.push('filePassword=' + encodeURIComponent(filePassword));
        }
        
        var page = $('#page').val();
        if (page) {
            params.push('page=' + encodeURIComponent(page));
        }
        
        var highlightall = $('#highlightall').val();
        if (highlightall) {
            params.push('highlightall=' + encodeURIComponent(highlightall));
        }
        
        var watermarkTxt = $('#watermarkTxt').val();
        if (watermarkTxt) {
            params.push('watermarkTxt=' + encodeURIComponent(watermarkTxt));
        }
        
        // 添加KK秘钥参数
        var key = $('#kkkey').val();
        if (key) {
            params.push('key=' + encodeURIComponent(key));
        }
        params.push('lang=' + encodeURIComponent(currentLang));
        
        // 返回完整的URL
        return baseUrl + params.join('&');
    }
    
    function checkFileSize(filepath) {
        var daxiao = "${size}";
        daxiao = daxiao.replace("MB", "");
        var maxsize = daxiao * 1024 * 1024;
        var errMsg = i18nText.uploadMax;
        var tipMsg = i18nText.uploadUnsupported;
        var warning = i18nText.uploadWarning;
        
        try {
            var filesize = 0;
            var ua = window.navigator.userAgent;
            if (ua.indexOf("MSIE") >= 1) {
                // IE
                var img = new Image();
                img.src = filepath;
                filesize = img.fileSize;
            } else {
                var result = confirm(warning);
                if (!result) {
                    return false;
                }
                filesize = $("#file")[0].files[0].size; //byte
            }
            if (filesize > 0 && filesize > maxsize) {
                alert(errMsg);
                return false;
            } else if (filesize === 0) {
                alert(i18nText.uploadZero);
                return false;
            } else if (filesize === -1) {
                alert(tipMsg);
                return false;
            }
        } catch (e) {
            alert(i18nText.uploadRetry);
            return false;
        }
        return true;
    }
    
    function aesEncrypt(encryptString, key) {
        var key = CryptoJS.enc.Utf8.parse(key);
        var srcs = CryptoJS.enc.Utf8.parse(encryptString);
        var encrypted = CryptoJS.AES.encrypt(srcs, key, { mode: CryptoJS.mode.ECB, padding: CryptoJS.pad.Pkcs7 });
        return encrypted.toString();
    }
</script>
</body>
</html>
