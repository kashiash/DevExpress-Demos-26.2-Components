<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.HintControl_ChoosingSeat" Codebehind="ChoosingSeat.aspx.cs" %>
<%@ Register Src="~/HintControl/CinemaLayout.ascx" TagPrefix="dx" TagName="CinemaLayout" %>
<asp:Content ID="Content2" runat="Server" ContentPlaceHolderID="CustomHeadHolder">
    <link href="choosingSeat.css" rel="stylesheet" />
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxHint ID="ASPxHint1" runat="server" TargetSelector=".seat[title]" />
    <dx:CinemaLayout runat="server" />
</asp:Content>
