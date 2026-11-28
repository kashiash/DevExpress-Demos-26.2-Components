<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.NewsControl_Features" Codebehind="Features.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxNewsControl Width="100%" DataSourceID="XmlDataSource1" ID="newsControl" EnableViewState="False"
        runat="server" NavigateUrlFormatString="javascript:void('{0}');">
        <ItemSettings ShowImageAsLink="True" MaxLength="120" TailText="Details" />
        <PagerSettings CurrentPageNumberFormat="{0}" NumericButtonCount="5">
            <NextPageButton Visible="True" />
            <PrevPageButton Visible="True" />
        </PagerSettings>
    </dx:ASPxNewsControl>
    <asp:XmlDataSource ID="XmlDataSource1" runat="server" DataFile="~/App_Data/NewsControl/DevExpressBlogs.xml"
        TransformFile="~/App_Data/NewsControl/RSS.xslt" XPath="//item" />
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Pager settings" ColCount="2">
                <Items>
                    <dx:LayoutItem Caption="EllipsisMode">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox SelectedIndex="1" ID="ddlEllipsisMode" runat="server" AutoPostBack="True" Width="120px">
                                    <Items>
                                        <dx:ListEditItem Value="None" Text="None" />
                                        <dx:ListEditItem Value="InsideNumeric" Text="InsideNumeric" />
                                        <dx:ListEditItem Value="OutsideNumeric" Text="OutsideNumeric" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Position">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox SelectedIndex="0" ID="ddlPosition" runat="server" AutoPostBack="True" Width="120px">
                                    <Items>
                                        <dx:ListEditItem Value="Bottom" Text="Bottom" />
                                        <dx:ListEditItem Value="Top" Text="Top" />
                                        <dx:ListEditItem Value="TopAndBottom" Text="TopAndBottom" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="ShowDisabledButtons">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbShowDisabledButtons" runat="server" Checked="True" AutoPostBack="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="ShowNumericButtons">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbShowNumericButtons" runat="server" Checked="True" AutoPostBack="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="ShowSeparators">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbShowSeparators" runat="server" AutoPostBack="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="ShowPageSizeItem">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbShowPageSizeItem" runat="server" Checked="True" AutoPostBack="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="PageSizeItem position">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox SelectedIndex="1" ID="ddlPageSizeItemPosition" runat="server" AutoPostBack="True" Width="120px">
                                    <Items>
                                        <dx:ListEditItem Value="Left" Text="Left" />
                                        <dx:ListEditItem Value="Right" Text="Right" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="EndlessPagingMode">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox SelectedIndex="0" ID="cbEndlessPagerMode" runat="server" AutoPostBack="True" Width="120px">
                                    <Items>
                                        <dx:ListEditItem Text="Disabled" Value="Disabled" />
                                        <dx:ListEditItem Text="OnClick" Value="OnClick"/>
                                        <dx:ListEditItem Text="OnScroll" Value="OnScroll" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutGroup Caption="Behavior" ColCount="2">
                <Items>
                    <dx:LayoutItem Caption="ShowBackToTop">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbShowBackToTop" runat="server" AutoPostBack="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="ShowContentAsLink">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbShowContentAsLink" runat="server" AutoPostBack="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="ShowContentInToolTip">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbShowContentInToolTip" runat="server" AutoPostBack="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="ShowHeaderAsLink">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbShowHeaderAsLink" runat="server" AutoPostBack="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="ShowImageAsLink">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox Checked="True" ID="cbShowImageAsLink" runat="server" AutoPostBack="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutGroup Caption="Layout" ColCount="2">
                <Items>
                    <dx:LayoutItem Caption="DateHorizontalPosition">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox SelectedIndex="0" ID="ddlDateHorizontalPosition" runat="server" AutoPostBack="True" Width="140px">
                                    <Items>
                                        <dx:ListEditItem Value="Left" Text="Left" />
                                        <dx:ListEditItem Value="Right" Text="Right" />
                                        <dx:ListEditItem Value="OutsideLeft" Text="OutsideLeft" />
                                        <dx:ListEditItem Value="OutsideRight" Text="OutsideRight" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="DateVerticalPosition">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox SelectedIndex="2" ID="ddlDateVerticalPosition" runat="server" AutoPostBack="True" Width="140px">
                                    <Items>
                                        <dx:ListEditItem Value="Top" Text="Top" />
                                        <dx:ListEditItem Value="Header" Text="Header" />
                                        <dx:ListEditItem Value="BelowHeader" Text="BelowHeader" />
                                        <dx:ListEditItem Value="Bottom" Text="Bottom" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="ImagePosition">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox SelectedIndex="0" ID="ddlImagePosition" runat="server" AutoPostBack="True" Width="140px">
                                    <Items>
                                        <dx:ListEditItem Text="Left" Value="Left" />
                                        <dx:ListEditItem Text="Right" Value="Right" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="TailImagePosition">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox SelectedIndex="1" ID="ddlTailImagePosition" runat="server" AutoPostBack="True" Width="140px">
                                    <Items>
                                        <dx:ListEditItem Value="BeforeTailText" Text="BeforeTailText" />
                                        <dx:ListEditItem Value="AfterTailText" Text="AfterTailText" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="TailPosition">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox SelectedIndex="2" ID="ddlTailPosition" runat="server" AutoPostBack="True" Width="140px">
                                    <Items>
                                        <dx:ListEditItem Value="Inline" Text="Inline" />
                                        <dx:ListEditItem Value="NewLine" Text="NewLine" />
                                        <dx:ListEditItem Value="KeepWithLastWord" Text="KeepWithLastWord" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="MaxLength">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <table><tr><td>
                                <dx:ASPxTextBox ID="tbMaxLength" runat="server" CssClass="DemoEdit" Width="68px" Height="24px" Text="120" />
                                </td><td>
                                <dx:ASPxButton ID="Button1" runat="server" Text="Apply" OnClick="Button1_Click" Height="24px" Width="60px">
                                    <Paddings PaddingBottom="0px" PaddingTop="0px" />
                                </dx:ASPxButton>
                                </td></tr></table>
                                <dx:ASPxLabel EnableViewState="False" ID="lblMaxLengthError" runat="server" Font-Size="9px"
                                    ForeColor="Red" Text="MaxLength value isn't valid" Visible="False" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
