<%--BeginHide--%>
<%@ Control Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Editors_DateEdit_Adaptivity" Codebehind="DateEdit_Adaptivity.ascx.cs" %>
<div class="container mt-2">
<%--EndHide--%>
    <dx:BootstrapDateEdit ID="DateEditAdaptivity" runat="server" Caption="Check-In" HelpText="Registration will be closed in 5 days">
        <SettingsAdaptivity Mode="OnWindowInnerWidth" SwitchToModalAtWindowInnerWidth="750" />
        <TimeSectionProperties Visible="true"></TimeSectionProperties>
        <CalendarProperties HighlightToday="false" ShowTodayButton="false" ShowClearButton="false" />
    </dx:BootstrapDateEdit>
<%--BeginHide--%>
</div>
<%--EndHide--%>
