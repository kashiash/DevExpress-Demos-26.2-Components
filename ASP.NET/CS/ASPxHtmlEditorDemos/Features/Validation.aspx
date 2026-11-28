<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Features_Validation" Codebehind="Validation.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <%--start highlighted block--%>
    <script type="text/javascript">
        function ValidationHandler(s, e) {
            if (chbValidateOnClient.GetChecked() && e.html.length > '<%= MaxLength %>') {
                e.isValid = false;
                e.errorText = "<%= CustomErrorText %>";
            }
        }
        function HtmlChangedHandler(s, e) {
            ContentLength.SetText(s.GetHtml().length);
        }
    </script>
    <%--end highlighted block--%>
</asp:Content>
<asp:Content runat="server" ContentPlaceHolderID="ControlOptionsHolder">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Built-in Validation">
                <Items>
                    <dx:LayoutItem ShowCaption="False">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chbIsRequired" runat="server" AutoPostBack="true" Checked="true" Text="IsRequired" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutGroup Caption="Custom Validation">
                <Items>
                    <dx:LayoutItem ShowCaption="False">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chbValidateOnServer" runat="server" Checked="true" Text="Validate on server side" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem ShowCaption="False">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chbValidateOnClient" ClientInstanceName="chbValidateOnClient" runat="server" Checked="true"
                                    Text="Validate on client side" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxHtmlEditor ID="DemoHtmlEditor" runat="server" Width="100%" Height="250px" OnValidation="DemoHtmlEditor_Validation">
        <ClientSideEvents HtmlChanged="HtmlChangedHandler" Validation="ValidationHandler" />
        <Toolbars>
            <dx:HtmlEditorToolbar Name="StandardToolbar2">
                <Items>
                    <dx:ToolbarFontNameEdit>
                        <Items>
                            <dx:ToolbarListEditItem Text="Times New Roman" Value="Times New Roman" />
                            <dx:ToolbarListEditItem Text="Tahoma" Value="Tahoma" />
                            <dx:ToolbarListEditItem Text="Verdana" Value="Verdana" />
                            <dx:ToolbarListEditItem Text="Arial" Value="Arial" />
                            <dx:ToolbarListEditItem Text="MS Sans Serif" Value="MS Sans Serif" />
                            <dx:ToolbarListEditItem Text="Courier" Value="Courier" />
                        </Items>
                    </dx:ToolbarFontNameEdit>
                    <dx:ToolbarFontSizeEdit>
                        <Items>
                            <dx:ToolbarListEditItem Text="1 (8pt)" Value="1" />
                            <dx:ToolbarListEditItem Text="2 (10pt)" Value="2" />
                            <dx:ToolbarListEditItem Text="3 (12pt)" Value="3" />
                            <dx:ToolbarListEditItem Text="4 (14pt)" Value="4" />
                            <dx:ToolbarListEditItem Text="5 (18pt)" Value="5" />
                            <dx:ToolbarListEditItem Text="6 (24pt)" Value="6" />
                            <dx:ToolbarListEditItem Text="7 (36pt)" Value="7" />
                        </Items>
                    </dx:ToolbarFontSizeEdit>
                    <dx:ToolbarBoldButton BeginGroup="True"></dx:ToolbarBoldButton>
                    <dx:ToolbarItalicButton></dx:ToolbarItalicButton>
                    <dx:ToolbarUnderlineButton></dx:ToolbarUnderlineButton>
                    <dx:ToolbarStrikethroughButton></dx:ToolbarStrikethroughButton>
                    <dx:ToolbarJustifyLeftButton BeginGroup="True"></dx:ToolbarJustifyLeftButton>
                    <dx:ToolbarJustifyCenterButton></dx:ToolbarJustifyCenterButton>
                    <dx:ToolbarJustifyRightButton></dx:ToolbarJustifyRightButton>
                    <dx:ToolbarJustifyFullButton></dx:ToolbarJustifyFullButton>
                </Items>
            </dx:HtmlEditorToolbar>
        </Toolbars>
        <SettingsValidation>
            <RequiredField IsRequired="True" />
        </SettingsValidation>
    </dx:ASPxHtmlEditor>
    <br />
    The current length of HTML code representing the editor's content (in characters):
    <dx:ASPxLabel ID="lblContentLength" runat="server" ClientInstanceName="ContentLength" Text="0" Font-Bold="True"></dx:ASPxLabel>
    <div style="padding-top: 24px;">
        <dx:ASPxButton ID="DemoButton" runat="server" Text="Submit">
        </dx:ASPxButton>
    </div>
</asp:Content>
