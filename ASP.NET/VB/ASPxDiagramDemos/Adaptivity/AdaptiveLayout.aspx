<%@ Page Language="vb" MasterPageFile="~/DeviceViewer.master"%>
<script runat="server">
    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
        TryCast(Master, DeviceViewer).Url = "~/Adaptivity/AdaptiveLayoutPage.aspx"
        TryCast(Master, DeviceViewer).DefaultMobile = True
        TryCast(Master, DeviceViewer).HideRotate = True
    End Sub
</script>