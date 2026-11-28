<%@ Page Language="vb" %>
<!DOCTYPE html>
<script runat="server">
    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
        If DevExpress.Web.Internal.RenderUtils.Browser.Platform.IsTouchUI Then
            Response.Redirect("~/Apps/Default.aspx")
        End If
    End Sub
</script>
<html>
<head>
    <title>DevExpress Device Simulator</title>
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <link rel="stylesheet" href='<%=ResolveUrl("~/TabletViewer/DemoShell.css")%>' />
    <link rel="stylesheet" href='<%=ResolveUrl("~/TabletViewer/Simulator.css")%>' />
    <script src='<%=ResolveUrl("~/TabletViewer/jquery.min.js")%>'></script>
    <script src='<%=ResolveUrl("~/TabletViewer/Simulator.js")%>'></script>
    <script src='<%=ResolveUrl("~/TabletViewer/switcher.js")%>'></script>
    <script>
        $(function() {
            var switcher = new Site.Switcher();
        });
    </script>
</head>
<body>
    <div class="body">
        <div class="site-content">
            <div class="right-panel">
                <div id="deviceSwitcher">
                </div>
                <div class="rotate">
                    <span>Rotate</span>
                </div>
                <div class="qr-container">
                    <a href="#" target="_blank">
                        <img src="" />
                    </a>
                </div>
            </div>
            <iframe id="deviceFrame" src='<%=ResolveUrl("~/Apps/Default.aspx")%>'></iframe>
        </div>
    </div>
</body>
</html>