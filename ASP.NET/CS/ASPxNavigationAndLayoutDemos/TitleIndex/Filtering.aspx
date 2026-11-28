<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.TitleIndex_Filtering" Codebehind="Filtering.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <style>
        .options-top-container
        {
            padding-left: 0!important;
            padding-right: 0!important;
        }
        .dxflGroupBox_MaterialCompact.dxflHeadingLineGroupBoxSys {
            border-width: 0 0 1px;
        }
    </style>
</asp:Content>
<asp:Content ID="ControlOptionsTopContent" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <dx:ASPxFormLayout ID="OptionsFormLayout" runat="server" ColumnCount="2">
        <Items>
            <dx:LayoutGroup ShowCaption="False">
                <Items>
                    <dx:LayoutItem Caption="HorizontalPosition">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox SelectedIndex="2" ID="ddlHorizontalPosition" runat="server" AutoPostBack="True"
                                    ValueType="System.String">
                                    <Items>
                                        <dx:ListEditItem Value="Left" Text="Left" />
                                        <dx:ListEditItem Value="Right" Text="Right" />
                                        <dx:ListEditItem Value="Center" Text="Center" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="VerticalPosition">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox SelectedIndex="0" ID="ddlVerticalPosition" runat="server" AutoPostBack="True"
                                    ValueType="System.String">
                                    <Items>
                                        <dx:ListEditItem Value="BelowIndexPanel" Text="BelowIndexPanel" />
                                        <dx:ListEditItem Value="AboveIndexPanel" Text="AboveIndexPanel" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Delay (ms):">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxSpinEdit ID="seDelay" MaxValue="100000" runat="server" Height="21px" Width="50px"
                                    Number="0">
                                    <SpinButtons ShowIncrementButtons="False" />
                                </dx:ASPxSpinEdit>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="SoftFiltering">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbSoftFiltering" runat="server" AutoPostBack="True" CssClass="DemoCheckBox"
                                    Checked="False" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem ShowCaption="False">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxButton ID="btnApply" runat="server" Text="Apply" Width="70px" OnClick="btnApply_Click" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
<asp:Content ID="ControlOptionsTopHolder" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxTitleIndex CssClass="InfoPanelIndent" ID="titleIndex" runat="server"
        DataSourceID="CountryLocationsDataSource" Width="500px">
        <Columns>
            <dx:TitleIndexColumn />
        </Columns>
        <GroupContentStyle ItemSpacing="2px">
        </GroupContentStyle>
    </dx:ASPxTitleIndex>
    <ef:EntityDataSource ID="CountryLocationsDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.DataContext" EntitySetName="CountryLocations" />
</asp:Content>
