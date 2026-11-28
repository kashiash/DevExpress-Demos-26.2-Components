<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.PagingAndScrolling_PagingAndScrolling" Codebehind="PagerSettings.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
        <dx:ASPxPivotGrid ID="pivotGrid" ClientInstanceName="pivotGrid" runat="server" DataSourceID="CustomerReportsDataSource"
            Width="100%" Height="300px" ClientIDMode="AutoID" OptionsData-DataProcessingEngine="Optimized">
            <Fields>
                <dx:PivotGridField ID="fieldCompanyName1" Area="RowArea" AreaIndex="0" Caption="Company Name">
                    <DataBindingSerializable>
                        <dx:DataSourceColumnBinding ColumnName="CompanyName" />
                    </DataBindingSerializable>
                </dx:PivotGridField>
                <dx:PivotGridField ID="fieldOrderDate2" Area="ColumnArea" AreaIndex="0" Caption="Year">
                    <DataBindingSerializable>
                        <dx:DataSourceColumnBinding ColumnName="OrderDate" GroupInterval="DateYear" />
                    </DataBindingSerializable>
                </dx:PivotGridField>
                <dx:PivotGridField ID="fieldProductAmount" Area="DataArea" AreaIndex="0" Caption="Product Amount">
                    <DataBindingSerializable>
                        <dx:DataSourceColumnBinding ColumnName="ProductAmount" />
                    </DataBindingSerializable>
                </dx:PivotGridField>
                <dx:PivotGridField ID="fieldOrderDate" AreaIndex="1" Caption="Quarter">
                    <DataBindingSerializable>
                        <dx:DataSourceColumnBinding ColumnName="OrderDate" GroupInterval="DateQuarter" />
                    </DataBindingSerializable>
                </dx:PivotGridField>
                <dx:PivotGridField ID="fieldProductName" AreaIndex="0" Caption="Product">
                    <DataBindingSerializable>
                        <dx:DataSourceColumnBinding ColumnName="ProductName" />
                    </DataBindingSerializable>
                </dx:PivotGridField>
            </Fields>
            <OptionsPager RowsPerPage="10" ColumnsPerPage="15" AlwaysShowPager="True" >
                <Summary Visible="False" />
                <PageSizeItemSettings Visible="True">
                </PageSizeItemSettings>
            </OptionsPager>
        </dx:ASPxPivotGrid>
    <ef:EntityDataSource runat="server" ID="CustomerReportsDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="CustomerReports" />
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Pager Settings">
                <Items>
                    <dx:LayoutItem Caption="Position">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="ddlPosition" runat="server" AutoPostBack="true" ValueType="System.String" OnSelectedIndexChanged="ddlPosition_SelectedIndexChanged" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="PageSizeItemPosition">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="ddlPageSizeItemPosition" runat="server" AutoPostBack="true" ValueType="System.String" OnSelectedIndexChanged="ddlPageSizeItemPosition_SelectedIndexChanged" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="PagerAlign">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="ddlPagerAlign" runat="server" AutoPostBack="true" ValueType="System.String" OnSelectedIndexChanged="ddlPagerAlign_SelectedIndexChanged" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="ShowDisabledButtons">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbShowDisabledButtons" runat="server" AutoPostBack="true" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="ShowNumericButtons">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbShowNumericButtons" runat="server" AutoPostBack="true" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="ShowPageSizeItem">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbShowPageSizeItem" runat="server" AutoPostBack="true" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="ShowSeparators">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbShowSeparators" runat="server" AutoPostBack="true" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="ShowSummary">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbShowSummary" runat="server" AutoPostBack="true" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
