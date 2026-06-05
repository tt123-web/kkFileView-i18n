<#setting classic_compatible=true>
<link rel="icon" href="./favicon.ico" type="image/x-icon">
<link rel="stylesheet" href="bootstrap/css/bootstrap.min.css"/>
<script src="js/jquery-3.6.1.min.js" type="text/javascript"></script>
<script src="bootstrap/js/bootstrap.min.js" type="text/javascript"></script>
<script src="js/bootbox.min.js" type="text/javascript"></script>
<script>
    var currentBootboxLocale = '${currentLang!"zh"}'.replace('-', '_');
    var passwordLocale = {
        OK: '${i18n.msg("password.bootbox.ok")?js_string}',
        CONFIRM: '${i18n.msg("password.bootbox.confirm")?js_string}',
        CANCEL: '${i18n.msg("password.bootbox.cancel")?js_string}'
    };
    bootbox.addLocale(currentBootboxLocale, passwordLocale);

    /**
     * 需要文件密码
     */
    function needFilePassword() {
        if ('${needFilePassword}' == 'true') {
            let promptTitle = '${i18n.msg("password.prompt")?js_string}';
            if ('${filePasswordError}' == 'true') {
                promptTitle = '${i18n.msg("password.error")?js_string}';
            }
            bootbox.prompt({
                title: promptTitle,
                inputType: 'password',
                centerVertical: true,
                locale: currentBootboxLocale,
                callback: function (filePassword) {
                    if (filePassword != null) {
                        const locationHref = window.location.href;
                        const isInclude = locationHref.includes("filePassword=");
                        let redirectUrl = null;
                        if (isInclude) {
                            const url = new URL(locationHref);
                            url.searchParams.set("filePassword", filePassword);
                            redirectUrl = url.href;
                        } else {
                            redirectUrl = locationHref + '&filePassword=' + filePassword;
                        }
                        window.location.replace(redirectUrl);
                    } else {
                        location.reload();
                    }
                }
            });
        }
    }
</script>

<style>
    * {
        margin: 0;
        padding: 0;
    }

    html, body {
        height: 100%;
        width: 100%;
    }
</style>

