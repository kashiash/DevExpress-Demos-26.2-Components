<%@ Page Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.DemoViewer" Codebehind="DemoViewer.aspx.cs" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>DevExpress Bootstrap Controls Demo</title>
    <link rel="stylesheet" type="text/css" href="<%: Page.ResolveClientUrl("~/Content/demo-viewer.css") %>" />
</head>
<body class="theme-<%: DevExpress.Web.Demos.Bootstrap.DemoUtils.CurrentTheme.ToLower() %>">
    <form id="form1" runat="server">
        <div class="bg"></div>
        <div class="demoContainer <%: DevExpress.Web.Demos.Bootstrap.DemoUtils.CurrentResolution %>">
            <iframe runat="server" id="DemoFrame" class="demoFrame" name="demoFrame" src="<%# DevExpress.Web.Demos.Bootstrap.DemoUtils.FrameUrl %>"></iframe>
        </div>
    </form>
</body>
</html>
