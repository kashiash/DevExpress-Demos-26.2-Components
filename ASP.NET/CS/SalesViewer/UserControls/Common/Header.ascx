<%@ Control Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Header" Codebehind="Header.ascx.cs" %>
<%@ Register Src="~/UserControls/Common/HeaderMenu.ascx" TagPrefix="uc" TagName="HeaderMenu" %>
<div style="float: left;">
    <a href="<%= ResolveClientUrl("~/") %>" class="top-logo"></a>
</div>
<div style="float: right;">
    <uc:HeaderMenu runat="server" ID="HeaderMenu" />
</div>
<div class="clear"></div>
