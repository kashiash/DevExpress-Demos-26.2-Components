<%@ Page Language="C#" MasterPageFile="~/DeviceViewer.master" %>
<script runat="server">
    protected void Page_Load(object sender, EventArgs e) {
        (Master as DeviceViewer).Url = "~/Adaptivity/ModalDropDownPage.aspx";
        (Master as DeviceViewer).DefaultMobile = true;
        (Master as DeviceViewer).HideRotate = true;
    }
</script>
