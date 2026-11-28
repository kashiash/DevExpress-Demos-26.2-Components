<%@ Page Language="C#" MasterPageFile="~/DeviceViewer.master" %>
<script runat="server">
    protected void Page_Load(object sender, EventArgs e) {
        var viewer = Master as DeviceViewer;
        viewer.Url = "~/Panel/ResponsiveLayoutPage.aspx";
        viewer.EnableAnimation = false;
    }
</script>
