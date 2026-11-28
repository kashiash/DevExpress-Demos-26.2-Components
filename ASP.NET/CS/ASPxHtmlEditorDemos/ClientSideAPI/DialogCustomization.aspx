<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.ClientSideAPI_DialogCustomization" Codebehind="DialogCustomization.aspx.cs" %>
<asp:Content ID="headContent" ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <link href="<%= Page.ResolveClientUrl("~/Content/Demo/Css/CustomLinks.css") %>" rel="stylesheet" />
    <%--start highlighted block--%>
    <script type="text/javascript">
        function onDialogInitialized(s, e) {
            var dialog = e.dialog;
            switch(e.dialogName) {
                case ASPxClientCommandConsts.INSERTLINK_DIALOG_COMMAND:
                    dialog.GetLinkTypeRadioButtonList().SetVisible(false);
                    var selectedElement = s.GetSelection().GetSelectedElement();
                    if(selectedElement) {
                        if(selectedElement.className.indexOf("external") > -1)
                            dialogLinkType.SetSelectedIndex(1);
                        else if(selectedElement.className.indexOf("button") > -1)
                            dialogLinkType.SetSelectedIndex(2);
                    }
                    break;
            }
        }
        function onDialogClosing(s, e) {
            if(e.dialogName == ASPxClientCommandConsts.INSERTLINK_DIALOG_COMMAND && e.parameter)
                e.parameter.styleSettings.className = dialogLinkType.GetSelectedItem().value;
        }
    </script>
    <%--end highlighted block--%>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxHtmlEditor ID="DemoHtmlEditor" runat="server" Width="100%">
        <CssFiles>
            <dx:HtmlEditorCssFile FilePath="~/Content/Demo/Css/CustomLinks.css" />
        </CssFiles>
        <ClientSideEvents DialogInitialized="onDialogInitialized" DialogClosing="onDialogClosing" DialogClosed="" />
        <SettingsDialogs>
            <InsertLinkDialog>
                <BottomAreaTemplate>
                    <div style="padding: 0px 32px;">
                        <dx:ASPxRadioButtonList ClientInstanceName="dialogLinkType" runat="server" EncodeHtml="false" 
                            Caption="Appearance">
                            <Items>
                                <dx:ListEditItem Text="<a href='javascript:void();'>Simple link</a>" Value="" />
                                <dx:ListEditItem Text="<a href='javascript:void();' class='external'>External link</a>" Value="external" />
                                <dx:ListEditItem Text="<a href='javascript:void();' class='button'>Button link</a>" Value="button" />
                            </Items>
                            <Border BorderStyle="None" />
                        </dx:ASPxRadioButtonList>
                    </div>
                </BottomAreaTemplate>
            </InsertLinkDialog>
        </SettingsDialogs>
        <Toolbars>
            <dx:HtmlEditorToolbar>
                <Items>
                    <dx:ToolbarUndoButton></dx:ToolbarUndoButton>
                    <dx:ToolbarRedoButton></dx:ToolbarRedoButton>
                    <dx:ToolbarBoldButton BeginGroup="true"></dx:ToolbarBoldButton>
                    <dx:ToolbarUnderlineButton></dx:ToolbarUnderlineButton>
                    <dx:ToolbarItalicButton></dx:ToolbarItalicButton>
                    <dx:ToolbarStrikethroughButton></dx:ToolbarStrikethroughButton>
                    <dx:ToolbarInsertLinkDialogButton BeginGroup="true"></dx:ToolbarInsertLinkDialogButton>
                </Items>
            </dx:HtmlEditorToolbar>
        </Toolbars>
    </dx:ASPxHtmlEditor>
</asp:Content>
