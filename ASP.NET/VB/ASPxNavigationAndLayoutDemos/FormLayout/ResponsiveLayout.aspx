<%@ Page Language="vb" MasterPageFile="~/DeviceViewer.master" %>
<script runat="server">
    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
        TryCast(Master, DeviceViewer).Url = "~/FormLayout/ResponsiveLayoutPage.aspx"
    End Sub
</script>