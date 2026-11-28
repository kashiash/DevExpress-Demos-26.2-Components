<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.ASPxCaptcha_Features" Codebehind="Features.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <style type="text/css">
        @media(max-width:824px) {
            .control-area {
                max-width:824px !important;
            }                     
        }
    </style>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="server">
    <div style="width: 200px;margin:auto">
        <dx:ASPxCaptcha ID="Captcha" runat="server" TextBox-Position="Bottom">
            <ValidationSettings SetFocusOnError="true" ErrorDisplayMode="Text" />
        </dx:ASPxCaptcha>
        <div class="TopPadding" style="text-align: center">
            <dx:ASPxButton ID="btnSubmit" runat="server" Text="Submit" UseSubmitBehavior="true"
                AutoPostBack="true">
            </dx:ASPxButton>
        </div>
    </div>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Options">
                <Items>
                    <dx:LayoutItem Caption="Character set">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxTextBox ID="tbCharacterSet" runat="server" Width="100%" MaxLength="50">
                                    <ValidationSettings ErrorDisplayMode="ImageWithTooltip" Display="Dynamic" ErrorTextPosition="Bottom">
                                        <RegularExpression ValidationExpression="([^\s])*" ErrorText="A character set cannot contain white spaces" />
                                        <RequiredField IsRequired="True" ErrorText="A character set is required" />
                                    </ValidationSettings>
                                </dx:ASPxTextBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Code length">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxSpinEdit ID="seCodeLength" Width="100%" runat="server" MinValue="3" MaxValue="7" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="SetFocusOnError">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chbSetFocusOnError" runat="server" Checked="true" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutGroup Caption="Challenge image">
                <Items>
                    <dx:LayoutItem Caption="Font family">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbFontFamily" runat="server" Width="100%" ValueType="System.String">
                                    <Items>
                                        <dx:ListEditItem Value="Times New Roman" />
                                        <dx:ListEditItem Value="Courier New" />
                                        <dx:ListEditItem Value="Georgia" />
                                        <dx:ListEditItem Value="Tahoma" />
                                        <dx:ListEditItem Value="Verdana" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Foreground color">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxColorEdit ID="ceForegroundColor" runat="server" Width="100%" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Background color">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxColorEdit ID="ceBackgroundColor" runat="server" Width="100%" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Border color">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxColorEdit ID="ceBorderColor" runat="server" Width="100%" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Border width">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxSpinEdit ID="seBorderWidth" Width="100%" runat="server" MaxValue="10" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
    <div class="apply-button-container">
        <dx:ASPxButton ID="ASPxButtonApply" runat="server" Text="Apply" Width="65" AutoPostBack="true" OnClick="btnApply_Click" />
    </div>
</asp:Content>
