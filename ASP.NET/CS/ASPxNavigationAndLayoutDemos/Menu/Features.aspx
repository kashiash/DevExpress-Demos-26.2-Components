<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Menu_Features" Codebehind="Features.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxMenu ID="mMain" runat="server" AllowSelectItem="True" ShowPopOutImages="True">
        <Items>
            <dx:MenuItem Text="Home">
                <Items>
                    <dx:MenuItem Text="News">
                        <Items>
                            <dx:MenuItem Text="For Developers">
                            </dx:MenuItem>
                            <dx:MenuItem Text="Website news">
                            </dx:MenuItem>
                        </Items>
                    </dx:MenuItem>
                    <dx:MenuItem Text="Our Mission">
                    </dx:MenuItem>
                    <dx:MenuItem Text="Our Customers">
                    </dx:MenuItem>
                </Items>
            </dx:MenuItem>
            <dx:MenuItem Text="Products">
                <Items>
                    <dx:MenuItem Text="Subscriptions / Packs">
                    </dx:MenuItem>
                    <dx:MenuItem Text=".NET Windows Forms Components">
                    </dx:MenuItem>
                    <dx:MenuItem Text="Reporting / Printing Suites">
                    </dx:MenuItem>
                    <dx:MenuItem Text="VCL Components and Tools">
                    </dx:MenuItem>
                    <dx:MenuItem Text="ASP.NET Components">
                    </dx:MenuItem>
                </Items>
            </dx:MenuItem>
            <dx:MenuItem Text="Support">
                <Items>
                    <dx:MenuItem Text="Knowledge Base">
                    </dx:MenuItem>
                    <dx:MenuItem Text="Documentation">
                    </dx:MenuItem>
                    <dx:MenuItem Text="Support Center">
                    </dx:MenuItem>
                    <dx:MenuItem Text="Newsgroups">
                    </dx:MenuItem>
                    <dx:MenuItem Text="Best Practicies">
                    </dx:MenuItem>
                </Items>
            </dx:MenuItem>
        </Items>
    </dx:ASPxMenu>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Options">
                <Items>
                    <dx:LayoutItem Caption="AllowSelectItem">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbAllowSelectItem" runat="server" AutoPostBack="True" Checked="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="AutoPostBack">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbAutoPostBack" runat="server" AutoPostBack="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="EnableAnimation">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbEnableAnimation" runat="server" AutoPostBack="True" Checked="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="EnableHotTrack">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbEnableHotTrack" runat="server" AutoPostBack="True" Checked="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="AppearAfter (ms):">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxTextBox ID="tbAppearAfter" runat="server" Width="50px" Text="300">
                                    <MaskSettings Mask="<0..1000>" />
                                </dx:ASPxTextBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="DisappearAfter (ms):">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxTextBox ID="tbDisappearAfter" runat="server" Width="50px" Text="500">
                                    <MaskSettings Mask="<0..1000>" />
                                </dx:ASPxTextBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="MaximumDisplayLevels:">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxTextBox ID="tbMaximumDisplayLevels" runat="server" Width="50px" Text="0">
                                    <MaskSettings Mask="<0..1000>" />
                                </dx:ASPxTextBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Opacity (%):">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxTextBox ID="tbOpacity" runat="server" Width="50px" Text="100">
                                    <MaskSettings Mask="<0..100>" />
                                </dx:ASPxTextBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="AutoSeparators">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer runat="server">
                                <dx:ASPxComboBox SelectedIndex="2" ID="ddlAutoSeparators" runat="server" AutoPostBack="True" Width="100">
                                    <Items>
                                        <dx:ListEditItem Text="All" Value="All" />
                                        <dx:ListEditItem Text="RootOnly" Value="RootOnly" />
                                        <dx:ListEditItem Text="None" Value="None" />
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
        <dx:ASPxButton runat="server" ID="btnApply" Text="Apply Changes" AutoPostBack="true" Width="200"></dx:ASPxButton>
    </div>
</asp:Content>
