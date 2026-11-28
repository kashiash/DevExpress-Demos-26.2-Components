<%@ Page Language="C#" MasterPageFile="~/DeviceViewer.master" CodeBehind="~/Adaptivity/AdaptiveLayout.aspx.cs" Inherits="DevExpress.Web.Demos.Adaptivity_AdaptiveLayout" AutoEventWireup="True" %>
<script runat="server">
    protected void Page_Load(object sender, EventArgs e) {
        (Master as DeviceViewer).Url = "~/Adaptivity/AdaptiveLayoutPage.aspx";
    }
</script>
