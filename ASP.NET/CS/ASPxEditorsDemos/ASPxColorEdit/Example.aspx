<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.ASPxColorEdit_Example" Codebehind="Example.aspx.cs" %>
<asp:Content ContentPlaceHolderID="CustomHeadHolder" runat="Server">
    <style type="text/css">
        .ActionLabel {
            padding-right: 14px;
            text-align: left;
        }
        .ActionIndent {
            padding-top: 7px;
        }
        .container {
            display: table;
            padding-bottom: 5px;
        }
            .container > * {
                display: table-cell;
                vertical-align: top;
            }
        .caption {
            vertical-align: middle;
            width: 170px;
        }
    </style>
    <%--start highlighted block--%>
    <script type="text/javascript">
        function ColorChangedHandler(s, e) {
            CallbackPanel.PerformCallback();
        }
    </script>
    <%--end highlighted block--%>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxFormLayout runat="server" ID="ColorEditors" UseDefaultPaddings="false" Width="100%">
        <SettingsAdaptivity>
            <GridSettings ChangeCaptionLocationAtWidth="320">
            </GridSettings>
        </SettingsAdaptivity>
        <Items>
            <dx:LayoutItem Caption="Header Background Color">
                <LayoutItemNestedControlCollection>
                    <dx:LayoutItemNestedControlContainer>
                        <dx:ASPxColorEdit runat="server" ID="ColorEditHeaderBackColor" Color="#dedede" Width="100%" ClearButton-DisplayMode="Never">
                            <ClientSideEvents ColorChanged="ColorChangedHandler" />
                        </dx:ASPxColorEdit>
                    </dx:LayoutItemNestedControlContainer>
                </LayoutItemNestedControlCollection>
            </dx:LayoutItem>
            <dx:LayoutItem Caption="Header Font Color">
                <LayoutItemNestedControlCollection>
                    <dx:LayoutItemNestedControlContainer>
                        <dx:ASPxColorEdit runat="server" ID="ColorEditHeaderFontColor" Color="#fafafa" Width="100%" ClearButton-DisplayMode="Never">
                            <ClientSideEvents ColorChanged="ColorChangedHandler" />
                        </dx:ASPxColorEdit>
                    </dx:LayoutItemNestedControlContainer>
                </LayoutItemNestedControlCollection>
            </dx:LayoutItem>
            <dx:LayoutItem Caption="Background Color">
                <LayoutItemNestedControlCollection>
                    <dx:LayoutItemNestedControlContainer>
                        <dx:ASPxColorEdit runat="server" ID="ColorEditBackColor" Color="#f7f7f7" Width="100%" ClearButton-DisplayMode="Never">
                            <ClientSideEvents ColorChanged="ColorChangedHandler" />
                        </dx:ASPxColorEdit>
                    </dx:LayoutItemNestedControlContainer>
                </LayoutItemNestedControlCollection>
            </dx:LayoutItem>
            <dx:LayoutItem Caption="Border Color">
                <LayoutItemNestedControlCollection>
                    <dx:LayoutItemNestedControlContainer>
                        <dx:ASPxColorEdit runat="server" ID="ColorEditBorderColor" Color="#808080" Width="100%" ClearButton-DisplayMode="Never">
                            <ClientSideEvents ColorChanged="ColorChangedHandler" />
                        </dx:ASPxColorEdit>
                    </dx:LayoutItemNestedControlContainer>
                </LayoutItemNestedControlCollection>
            </dx:LayoutItem>
            <dx:LayoutItem Caption="Font Color">
                <LayoutItemNestedControlCollection>
                    <dx:LayoutItemNestedControlContainer>
                        <dx:ASPxColorEdit runat="server" ID="ColorEditForeColor" Color="#000000" Width="100%" ClearButton-DisplayMode="Never">
                            <ClientSideEvents ColorChanged="ColorChangedHandler" />
                        </dx:ASPxColorEdit>
                    </dx:LayoutItemNestedControlContainer>
                </LayoutItemNestedControlCollection>
            </dx:LayoutItem>
        </Items>
    </dx:ASPxFormLayout>
    <div style="margin-top: 40px;">
        <dx:ASPxCallbackPanel runat="server" ID="CallbackPanel" ClientInstanceName="CallbackPanel" Width="100%" Height="119px" OnCallback="OnCallBack">
            <PanelCollection>
                <dx:PanelContent ID="PanelContent1" runat="server">
                    <dx:ASPxRoundPanel runat="server" ID="RoundPanel" EnableTheming="False" Width="100%">
                        <PanelCollection>
                            <dx:PanelContent ID="PanelContent2" runat="server">
                                <div style="width: 100%; height: 60px;">
                                    Content
                                </div>
                            </dx:PanelContent>
                        </PanelCollection>
                        <HeaderStyle>
                            <BorderBottom BorderWidth="0px" />
                        </HeaderStyle>
                        <Border BorderWidth="1" BorderStyle="Solid" />
                    </dx:ASPxRoundPanel>
                </dx:PanelContent>
            </PanelCollection>
        </dx:ASPxCallbackPanel>
    </div>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Options">
                <Items>
                    <dx:LayoutItem Caption="Enable Custom Colors">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="ASPxCheckBoxEnableCustomColors" runat="server" Checked="true" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Column Count">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxSpinEdit ID="ASPxSpinEditColumns" runat="server" Number="8" MinValue="1" MaxValue="30" AllowNull="false">
                                </dx:ASPxSpinEdit>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Palette">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="ASPxComboBoxPalettes" runat="server">
                                    <Items>
                                        <dx:ListEditItem Text="Default" Value="0" Selected="true" />
                                        <dx:ListEditItem Text="Gray" Value="1" />
                                        <dx:ListEditItem Text="Red" Value="2" />
                                        <dx:ListEditItem Text="Green" Value="3" />
                                        <dx:ListEditItem Text="Blue" Value="4" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
    <div class="apply-button-container">
        <dx:ASPxButton ID="ASPxButtonApply" runat="server" Text="Apply" Width="65" AutoPostBack="true"/>
    </div>
</asp:Content>
