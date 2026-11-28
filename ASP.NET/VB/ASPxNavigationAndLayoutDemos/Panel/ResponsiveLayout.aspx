<%@ Page Language="vb" MasterPageFile="~/DeviceViewer.master" %>
<script runat="server">
    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
        Dim viewer = TryCast(Master, DeviceViewer)
        viewer.Url = "~/Panel/ResponsiveLayoutPage.aspx"
        viewer.EnableAnimation = False
    End Sub
</script>