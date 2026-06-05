<!DOCTYPE html>
<html lang="${currentLangTag!'zh-CN'}">
<head>
    <meta charset="utf-8"/>
    <meta name="viewport" content="width=device-width, user-scalable=yes, initial-scale=1.0">
    <title>${i18n.msg("preview.title.name.text")?replace("{0}", file.name)}</title>
    <#include "*/commonHeader.ftl">
    <script src="js/jquery-3.6.1.min.js" type="text/javascript"></script>
    <link rel="stylesheet" href="bootstrap/css/bootstrap.min.css"/>
    <script src="bootstrap/js/bootstrap.min.js" type="text/javascript"></script>
    <script src="js/base64.min.js" type="text/javascript"></script>
</head>
<body>
<input hidden id="textData" value="${textData}"/>
<link rel="stylesheet" href="highlight/highlight.css">
<!-- 先加载fenye.js -->
<script src="js/fenye.js" type="text/javascript"></script>
<!-- 改为普通的container，而不是container-fluid -->
<div class="container">
    <div class="panel panel-default">
        <div class="panel-heading">
            <h4 class="panel-title">
                <a data-toggle="collapse" data-parent="#accordion" href="#collapseOne">
                    ${file.name}
                </a>
            </h4>
        </div>
      	<div id="divPagenation" class="black" >
        </div>
        <div id="divContent" class="panel-body">
        </div>
    </div>
</div>
<script type="text/javascript">
    var txtMessages = {
        decodeFailedLog: '${i18n.msg("txt.decodeFailedLog")?js_string}',
        decodeFailed: '${i18n.msg("txt.decodeFailed")?js_string}',
        initLog: '${i18n.msg("txt.initLog")?js_string}',
        pageInitSuccess: '${i18n.msg("txt.pageInitSuccess")?js_string}',
        pageInitFailed: '${i18n.msg("txt.pageInitFailed")?js_string}',
        paginationUndefined: '${i18n.msg("txt.paginationUndefined")?js_string}',
        paginationLoadFailed: '${i18n.msg("txt.paginationLoadFailed")?js_string}'
    };

    // 确保DOM加载完成
    document.addEventListener('DOMContentLoaded', function() {
        // 解码Base64数据
        var base64data = document.getElementById("textData").value;
        var s;
        try {
            s = Base64.decode(base64data);
        } catch(e) {
            console.error(txtMessages.decodeFailedLog, e);
            s = txtMessages.decodeFailed;
        }
        
        // 获取参数
        var kkkeyword = '${highlightall}';
        var Length = 20000;
        var page = '${page}' || 1;
        var txt = "txt";
        
        console.log(txtMessages.initLog, {
            contentLength: s.length, 
            kkkeyword: kkkeyword, 
            Length: Length, 
            page: page, 
            txt: txt 
        });
        
        // 初始化分页
        if (typeof DHTMLpagenation === 'function') {
            try {
                DHTMLpagenation(s, kkkeyword, Length, page, txt);
                console.log(txtMessages.pageInitSuccess);
            } catch(e) {
                console.error(txtMessages.pageInitFailed, e);
                document.getElementById("divContent").innerHTML = txtMessages.pageInitFailed + " " + e.message;
            }
        } else {
            console.error(txtMessages.paginationUndefined);
            document.getElementById("divContent").innerHTML = txtMessages.paginationLoadFailed;
        }
    });
    
    /**
     * 初始化
     */
    window.onload = function () {
        if (typeof initWaterMark === 'function') {
            initWaterMark();
        }
    }
</script>

</body>
</html>
