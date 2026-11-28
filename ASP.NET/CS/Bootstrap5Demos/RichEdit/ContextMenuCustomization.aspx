<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.RichEdit_ContextMenuCustomization" Codebehind="ContextMenuCustomization.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="ContextMenuCustomization">
        <script>
            function RichEditPopupMenuShowing(s, e) {
                e.menuItems.Clear();
                var insertDateItem = new ASPxClientRichEditPopupMenuItem();
                insertDateItem.name = "addDate";
                insertDateItem.text = "Insert the Current Date";
                e.menuItems.Insert(0, insertDateItem);
                var insertTimeItem = new ASPxClientRichEditPopupMenuItem();
                insertTimeItem.name = "addTime";
                insertTimeItem.text = "Insert the Current Time";
                e.menuItems.Insert(1, insertTimeItem);
                var googleSearchItem = new ASPxClientRichEditPopupMenuItem();
                googleSearchItem.name = "googleSearch";
                googleSearchItem.text = "Google Search...";
                googleSearchItem.imageClassName = "fa fa-search";
                googleSearchItem.beginGroup = true;
                e.menuItems.Insert(2, googleSearchItem);
            }
            function RichEditCustomCommandExecuted(s, e) {
                switch(e.commandName) {
                    case "googleSearch":
                        var selectedInterval = s.selection.intervals[0];
                        var selectedText = s.document.activeSubDocument.text.substr(selectedInterval.start,
                            selectedInterval.length);
                        window.open("https://www.google.com/search?q=" + selectedText, "_blank");
                        break;
                    case "addDate":
                        s.commands.createDateField.execute();
                        break;
                    case "addTime":
                        s.commands.createTimeField.execute();
                        break;
                }
            }
        </script>
        <dx:BootstrapRichEdit ID="RichEditContextMenuCustomization" runat="server" ActiveTabIndex="0"
            ShowConfirmOnLosingChanges="false">
            <ClientSideEvents
                PopupMenuShowing="function(s, e) { RichEditPopupMenuShowing(s, e); }" 
                CustomCommandExecuted="function(s, e) { RichEditCustomCommandExecuted(s, e); }">
            </ClientSideEvents>
        </dx:BootstrapRichEdit>
    </demo:BootstrapDemoItem>
</asp:Content>
