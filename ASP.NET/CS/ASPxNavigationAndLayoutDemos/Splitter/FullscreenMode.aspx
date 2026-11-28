<%@ Page Language="C#" MasterPageFile="~/DeviceViewer.master" %>
<script runat="server">
    protected void Page_Load(object sender, EventArgs e) {
        (Master as DeviceViewer).Url = "~/Splitter/SamplePages/FullscreenModePage.aspx";
    }
</script>
