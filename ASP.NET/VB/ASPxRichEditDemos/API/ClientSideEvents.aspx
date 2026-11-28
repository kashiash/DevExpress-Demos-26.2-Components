<%@ Page Language="vb" AutoEventWireup="true" MasterPageFile="~/Site.master" Inherits="DevExpress.Web.Demos.API_ClientSideEvents" Codebehind="ClientSideEvents.aspx.vb" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <script type="text/javascript">
        function checkAllEvents(checked) {
            var eventsListContainer = ASPx.GetElementById("EventListContainer");
            var eventsCheckboxes = ASPx.GetNodesByTagName(eventsListContainer, "INPUT");
            for (var i = 0; i < eventsCheckboxes.length; i++)
                eventsCheckboxes[i].checked = checked;
        }
    </script>
</asp:Content>
<asp:Content ID="Content" ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxRichEdit ID="DemoRichEdit" runat="server" ClientInstanceName="DemoRichEdit" Width="100%"
        RibbonMode="OneLineRibbon" ActiveTabIndex="0" ShowConfirmOnLosingChanges="false">
        <ClientSideEvents
            ActiveSubDocumentChanged="function(s, e) { DXEventMonitor.Trace(s, e, 'ActiveSubDocumentChanged') }"
            BeginSynchronization="function(s, e) { DXEventMonitor.Trace(s, e, 'BeginSynchronization') }"
            CharacterPropertiesChanged="function(s, e) { DXEventMonitor.Trace(s, e, 'CharacterPropertiesChanged') }"
            DocumentChanged="function(s, e) { DXEventMonitor.Trace(s, e, 'DocumentChanged') }"
            DocumentLoaded="function(s, e) { DXEventMonitor.Trace(s, e, 'DocumentLoaded') }"
            EndSynchronization="function(s, e) { DXEventMonitor.Trace(s, e, 'EndSynchronization') }"
            HyperlinkClick="function(s, e) { DXEventMonitor.Trace(s, e, 'HyperlinkClick') }"
            Init="function(s, e) { DXEventMonitor.Trace(s, e, 'Init') }"
            KeyDown="function(s, e) { DXEventMonitor.Trace(s, e, 'KeyDown') }"
            KeyUp="function(s, e) { DXEventMonitor.Trace(s, e, 'KeyUp') }"
            PointerDown="function(s, e) { DXEventMonitor.Trace(s, e, 'PointerDown') }"
            PointerUp="function(s, e) { DXEventMonitor.Trace(s, e, 'PointerUp') }"
            LostFocus="function(s, e) { DXEventMonitor.Trace(s, e, 'LostFocus') }"
            GotFocus="function(s, e) { DXEventMonitor.Trace(s, e, 'GotFocus') }"
            ParagraphPropertiesChanged="function(s, e) { DXEventMonitor.Trace(s, e, 'ParagraphPropertiesChanged') }"
            PopupMenuShowing="function(s, e) { DXEventMonitor.Trace(s, e, 'PopupMenuShowing') }"
            SelectionChanged="function(s, e) { DXEventMonitor.Trace(s, e, 'SelectionChanged') }"
            ContentInserted="function(s, e) { DXEventMonitor.Trace(s, e, 'ContentInserted') }"
            DocumentFormatted="function(s, e) { DXEventMonitor.Trace(s, e, 'DocumentFormatted') }"
            ContentRemoved="function(s, e) { DXEventMonitor.Trace(s, e, 'ContentRemoved') }" />
    </dx:ASPxRichEdit>
    <br />
    <dx:EventMonitor runat="server" ID="EventMonitor" EventNames="Init, SelectionChanged, DocumentChanged,
        DocumentLoaded, BeginSynchronization, EndSynchronization, HyperlinkClick, KeyDown, KeyUp, PointerDown, PointerUp,
        ActiveSubDocumentChanged, DocumentFormatted, ContentInserted, ContentRemoved, CharacterPropertiesChanged, ParagraphPropertiesChanged,
        PopupMenuShowing, GotFocus, LostFocus" EventLogWidth="540" EventLogHeight="550" />
    <dx:ASPxButton runat="server" ID="CheckEventsButton" AutoPostBack="false" Text="Check All" ClientSideEvents-Click="function() { checkAllEvents(true) }" />
    <dx:ASPxButton runat="server" ID="UncheckEventsButton" AutoPostBack="false" Text="Uncheck All" ClientSideEvents-Click="function() { checkAllEvents(false) }" />
</asp:Content>