<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.FormLayout_Features" Codebehind="Features.aspx.cs" %>
<asp:Content ID="localCss" ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <style type="text/css">
    </style>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <div style="padding-top:30px">
    <dx:ASPxFormLayout runat="server" ID="exampleFormLayout" RequiredMarkDisplayMode="RequiredOnly" EnableViewState="false" EncodeHtml="false" UseDefaultPaddings="false">
        <Items>
            <dx:LayoutGroup Caption="Group Caption" SettingsItemHelpTexts-Position="Bottom">
                <Items>
                    <dx:LayoutItem Caption="Name" HelpText="Please, enter your login name">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxTextBox runat="server" ID="nameTextBox" Width="100%">
                                    <ValidationSettings RequiredField-IsRequired="true" Display="Dynamic" ErrorDisplayMode="Text" />
                                </dx:ASPxTextBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Email" HelpText="Please, enter your e-mail">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxTextBox runat="server" ID="emailTextBox" Width="100%">
                                    <ValidationSettings RequiredField-IsRequired="true" Display="Dynamic" ErrorDisplayMode="Text" />
                                </dx:ASPxTextBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Description" HelpText="Leave a little bit of information<br/>about yourself">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxMemo runat="server" ID="descriptionMemo" Width="100%" Height="50" HelpText="You can leave this form field unfilled">
                                    <HelpTextSettings DisplayMode="Popup" />
                                </dx:ASPxMemo>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem ShowCaption="false" RequiredMarkDisplayMode="Hidden" HorizontalAlign="Right" Width="100">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxButton runat="server" ID="submitButton" Text="Submit" Width="100" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
        </div>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Group Settings" GroupBoxDecoration="HeadingLine">
                <Items>
                    <dx:LayoutItem Caption="Group Box Decoration">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox runat="server" ID="groupBoxDecorationComboBox" Width="100%" SelectedIndex="0" AutoPostBack="true">
                                    <Items>
                                        <dx:ListEditItem Text="Box" Value="0" />
                                        <dx:ListEditItem Text="HeadingLine" Value="1" />
                                        <dx:ListEditItem Text="None" Value="2" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Show Caption">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox runat="server" ID="showGroupCaptionCheckBox" Checked="true" AutoPostBack="true" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutGroup Caption="Item Caption Settings" GroupBoxDecoration="HeadingLine">
                <Items>
                    <dx:LayoutItem Caption="Show Caption">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox runat="server" ID="showItemsCaptionCheckBox" Checked="true" AutoPostBack="true" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Location">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox runat="server" ID="itemsCaptionLocationComboBox" Width="100%" SelectedIndex="0" AutoPostBack="true">
                                    <Items>
                                        <dx:ListEditItem Text="Left" Value="0" />
                                        <dx:ListEditItem Text="Top" Value="1" />
                                        <dx:ListEditItem Text="Right" Value="2" />
                                        <dx:ListEditItem Text="Bottom" Value="3" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Horizontal Align">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox runat="server" ID="itemsCaptionHAlignComboBox" Width="100%" SelectedIndex="0" AutoPostBack="true">
                                    <Items>
                                        <dx:ListEditItem Text="Left" Value="0" />
                                        <dx:ListEditItem Text="Center" Value="1" />
                                        <dx:ListEditItem Text="Right" Value="2" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Vertical Align">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox runat="server" ID="itemsCaptionVAlignComboBox" Width="100%" SelectedIndex="0" AutoPostBack="true">
                                    <Items>
                                        <dx:ListEditItem Text="Top" Value="0" />
                                        <dx:ListEditItem Text="Middle" Value="1" />
                                        <dx:ListEditItem Text="Bottom" Value="2" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutGroup Caption="Item HelpText Settings" GroupBoxDecoration="HeadingLine">
                <Items>
                    <dx:LayoutItem Caption="Show HelpText">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox runat="server" ID="showItemsHelpTextCheckBox" Checked="true" AutoPostBack="true" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Position">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox runat="server" ID="helpTextsPositionComboBox" Width="100%" SelectedIndex="0" AutoPostBack="true">
                                    <Items>
                                        <dx:ListEditItem Text="Auto" Value="0" />
                                        <dx:ListEditItem Text="Left" Value="1" />
                                        <dx:ListEditItem Text="Top" Value="2" />
                                        <dx:ListEditItem Text="Right" Value="3" />
                                        <dx:ListEditItem Text="Bottom" Value="4" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Horizontal Align">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox runat="server" ID="helpTextsHAlignComboBox" Width="100%" SelectedIndex="0" AutoPostBack="true">
                                    <Items>
                                        <dx:ListEditItem Text="Auto" Value="0" />
                                        <dx:ListEditItem Text="Left" Value="1" />
                                        <dx:ListEditItem Text="Center" Value="2" />
                                        <dx:ListEditItem Text="Right" Value="3" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Vertical Align">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox runat="server" ID="helpTextsVAlignComboBox" Width="100%" SelectedIndex="0" AutoPostBack="true">
                                    <Items>
                                        <dx:ListEditItem Text="Auto" Value="0" />
                                        <dx:ListEditItem Text="Top" Value="1" />
                                        <dx:ListEditItem Text="Middle" Value="2" />
                                        <dx:ListEditItem Text="Bottom" Value="3" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutGroup Caption="Required Mark Settings" GroupBoxDecoration="HeadingLine">
                <Items>
                    <dx:LayoutItem Caption="Required Mark Display Mode">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox runat="server" ID="requiredMarkDisplayModeComboBox" Width="100%" SelectedIndex="3" AutoPostBack="true">
                                    <Items>
                                        <dx:ListEditItem Text="Auto" Value="0" />
                                        <dx:ListEditItem Text="None" Value="1" />
                                        <dx:ListEditItem Text="All" Value="2" />
                                        <dx:ListEditItem Text="RequiredOnly" Value="3" />
                                        <dx:ListEditItem Text="OptionalOnly" Value="4" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Required Mark">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxTextBox runat="server" ID="requiredMarkTextBox" Text="*" AutoPostBack="true" Width="100%" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Optional Mark">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxTextBox runat="server" ID="optionalMarkTextBox" Text="(optional)" AutoPostBack="true" Width="100%" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
