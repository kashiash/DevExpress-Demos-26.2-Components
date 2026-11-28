<%@ Page Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Features_BinaryImageAutoUpload" MasterPageFile="~/Site.master" Codebehind="BinaryImageAutoUpload.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="ControlOptionsHolder">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Uploaded Image Settings" GroupBoxDecoration="HeadingLine">
                <Items>
                    <dx:LayoutItem ShowCaption="False">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox runat="server" ID="AllowSaveBinaryImageToServerCb" ClientInstanceName="allowSaveCB" Checked="true"
                                    Text="AllowSaveBinaryImageToServer" AutoPostBack="true">
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Max width">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxSpinEdit ID="MaxWidthSpinEdit" ClientInstanceName="maxWidthSE" runat="server" MaxValue="1000" MinValue="100" Number="480"></dx:ASPxSpinEdit>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Max height">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxSpinEdit ID="MaxHeightSpinEdit" ClientInstanceName="maxHeightSE" runat="server" MaxValue="1000" MinValue="100" Number="320"></dx:ASPxSpinEdit>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxHtmlEditor runat="server" ID="DemoHtmlEditor" OnImageFileSaving="DemoHtmlEditor_ImageFileSaving" Width="100%" Height="600px">
        <Toolbars>
            <dx:HtmlEditorToolbar>
                <Items>
                    <dx:ToolbarUndoButton></dx:ToolbarUndoButton>
                    <dx:ToolbarRedoButton></dx:ToolbarRedoButton>
                    <dx:ToolbarBoldButton BeginGroup="true"></dx:ToolbarBoldButton>
                    <dx:ToolbarItalicButton></dx:ToolbarItalicButton>
                    <dx:ToolbarUnderlineButton></dx:ToolbarUnderlineButton>
                    <dx:ToolbarStrikethroughButton></dx:ToolbarStrikethroughButton>
                    <dx:ToolbarFullscreenButton BeginGroup="true"></dx:ToolbarFullscreenButton>
                </Items>
            </dx:HtmlEditorToolbar>
        </Toolbars>
        <Settings AllowSaveBinaryImageToServer="true"></Settings>
        <SettingsDialogs>
            <InsertImageDialog ShowInsertFromWebSection="false">
                <SettingsImageUpload>
                    <FileSystemSettings UploadFolder="~/UploadFiles/Images/" />
                </SettingsImageUpload>
            </InsertImageDialog>
        </SettingsDialogs>
    </dx:ASPxHtmlEditor>
</asp:Content>
