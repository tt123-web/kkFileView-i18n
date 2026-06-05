<!DOCTYPE html>
<html lang="${currentLangTag!'zh-CN'}">
	<head>
		<meta charset="UTF-8">
		<title>${i18n.msg("preview.title.name.player")?replace("{0}", file.name)}</title>
		<link type="text/css" rel="stylesheet" href="ckplayer/css/ckplayer.css" />
		<#if "${file.suffix?lower_case}" == "m3u8" >
		<script type="text/javascript" src="ckplayer/hls.js/hls.min.js"></script>
	 <#elseif "${file.suffix?lower_case}" == "flv">
		<script type="text/javascript" src="ckplayer/flv.js/flv.min.js"></script>
			<#elseif "${file.suffix?lower_case}" == "ts">
			<script type="text/javascript" src="ckplayer/mpegts.js/mpegts.js"></script>
            <#elseif "${file.suffix?lower_case}" == "mpd">
			<script type="text/javascript" src="ckplayer/js/dash.all.min.js"></script>
		</#if>
	<script type="text/javascript" src="ckplayer/language/${((currentLang!'zh') == 'en')?string('en','zh.cn')}.js" charset="UTF-8"></script>
	<script type="text/javascript" src="ckplayer/js/ckplayer.min.js" charset="UTF-8"></script>
		<#include "*/commonHeader.ftl">
		<style>
			html,
			body {
				width: 100%;
				height: 100%;
				margin: 0;
				overflow: hidden;
				background: #000;
			}

			.adpause{
				width: 90%;
				height: 90%;
				max-width: 580px;
				max-height: 360px;
				color: #FFF;
				position: absolute;
				background: #07141E;
				top:0;
				bottom: 0;
				left: 0;
				right: 0;
				margin: auto;
				font-size: 30px;
				line-height: 38px;
				box-sizing:border-box;
				-moz-box-sizing:border-box; /* Firefox */
				-webkit-box-sizing:border-box; /* Safari */	
				padding: 50px;
				display: none;
			}
     .video{
		width: 100%;
		height: 100%;
		min-height: 240px;
		margin: 0;
		position: fixed;
		inset: 0;
		background-color: #000;
			}
			.video video,
			.video canvas,
			.video embed,
			.video object,
			.video iframe,
			.ckplayer,
			.ckplayer video {
				width: 100% !important;
				height: 100% !important;
			}
		</style>
	</head>
	<body>
	<div class="video">${i18n.msg("media.player.container")}</div>
				<script>
                var mediaMessages = {
                    playPause: '${i18n.msg("media.playPause")?js_string}',
                    aboutVideo: '${i18n.msg("media.aboutVideo")?js_string}',
                    loadTime: '${i18n.msg("media.info.loadTime")?js_string}',
                    duration: '${i18n.msg("media.info.duration")?js_string}',
                    videoSize: '${i18n.msg("media.info.videoSize")?js_string}',
                    volume: '${i18n.msg("media.info.volume")?js_string}',
                    audioDecoded: '${i18n.msg("media.info.audioDecoded")?js_string}',
                    videoDecoded: '${i18n.msg("media.info.videoDecoded")?js_string}',
                    second: '${i18n.msg("media.info.second")?js_string}'
                };
                var mediaInformation = {};
                mediaInformation[mediaMessages.loadTime] = '{loadTime}' + mediaMessages.second;
                mediaInformation[mediaMessages.duration] = '{duration}' + mediaMessages.second;
                mediaInformation[mediaMessages.videoSize] = '{videoWidth}x{videoHeight}';
                mediaInformation[mediaMessages.volume] = '{volume}%';
                mediaInformation['FPS:'] = '{fps}';
                mediaInformation[mediaMessages.audioDecoded] = '{audioDecodedByteCount} Byte';
                mediaInformation[mediaMessages.videoDecoded] = '{videoDecodedByteCount} Byte';
                <#if "${file.suffix?lower_case}" == "mpd" >
                function dashPlayer(video,fileUrl){
				video.attr('data-dashjs-player',' ');
				video.attr('src',fileUrl);
			} 
            </#if>
	var videoObject = {
				container: '.video', //视频容器
				//autoplay:true,//自动播放
               // live:true,//指定为直播
               //  crossOrigin:'Anonymous',//发送跨域信息，示例：Anonymous
			    plug:<#if "${file.suffix?lower_case}" == "m3u8" >'hls.js'<#elseif "${file.suffix?lower_case}" == "ts" >'mpegts.js'<#elseif "${file.suffix?lower_case}" == "flv" >'flv.js'<#elseif "${file.suffix?lower_case}" == "mpd" >dashPlayer<#else>''</#if>,//设置使用插件
                loop: false,//是否需要循环播放
                rightBar:true,
                screenshot:true,//截图功能是否开启
                webFull:true,//是否启用页面全屏按钮，默认不启用
                language: window.ckplayerLanguage,
				//poster:'ckplayer/poster.png',//封面图片
				menu:[
			{
				title:'kkFileView',
				link:'https://www.kkview.cn',
				underline:true
			},
			{
				title: mediaMessages.playPause,
				click:'player.playOrPause',
			},
			{
				title: mediaMessages.aboutVideo,
				click:'aboutShow'
			}
		],
                information: mediaInformation,
		video:'${mediaUrl}'//视频地址
			};
			var player=new ckplayer(videoObject)//调用播放器并赋值给变量player
			  		 /*初始化水印*/
 if (!!window.ActiveXObject || "ActiveXObject" in window)
{
}else{
 initWaterMark();
}
		</script>
			

	</body>
</html>
