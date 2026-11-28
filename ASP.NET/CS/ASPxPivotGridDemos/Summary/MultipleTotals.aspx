<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.MultipleTotalsDemo" Codebehind="MultipleTotals.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxPivotGrid ID="pivotGrid" runat="server" DataSourceID="SalesPersonDataSource" OptionsData-DataProcessingEngine="Optimized" OptionsFilter-FilterPanelMode="Filter"
        Width="100%" ClientIDMode="AutoID">
        <Fields>
            <dx:PivotGridField Area="RowArea" AreaIndex="0" Caption="Category Name"
                ID="fieldCategoryName" TotalsVisibility="CustomTotals">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="CategoryName" />
                </DataBindingSerializable>
                <CustomTotals>
                    <dx:PivotGridCustomTotal SummaryType="Average" />
                    <dx:PivotGridCustomTotal />
                    <dx:PivotGridCustomTotal SummaryType="Max" />
                    <dx:PivotGridCustomTotal SummaryType="Min" />
                    <dx:PivotGridCustomTotal SummaryType="Count" />
                </CustomTotals>
            </dx:PivotGridField>
            <dx:PivotGridField Area="RowArea" AreaIndex="1" Caption="Product Name" ID="fieldProductName" >
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="ProductName" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="DataArea" AreaIndex="0" Caption="Quantity" ID="fieldQuantity" >
                <CellFormat FormatString="#.##" FormatType="Numeric" />
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="Quantity" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="DataArea" AreaIndex="1" Caption="Extended Price" ID="fieldExtended_Price" SummaryType="Max" >
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="Extended_Price" />
                </DataBindingSerializable>
            </dx:PivotGridField>
        </Fields>
        <OptionsView ShowFilterHeaders="False" ShowColumnHeaders="False" ShowDataHeaders="False" HorizontalScrollBarMode="Auto" />
        <OptionsPager RowsPerPage="20" />
    </dx:ASPxPivotGrid>
    <ef:EntityDataSource runat="server" ID="SalesPersonDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="SalesPersons" />
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Select Totals to Show">
                <Items>
                    <dx:LayoutItem Caption="Average">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="average" runat="server" Checked="True" AutoPostBack="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Min">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="min" runat="server" Checked="True" AutoPostBack="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Sum">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="sum" runat="server" Checked="True" AutoPostBack="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Count">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="count" runat="server" Checked="True" AutoPostBack="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>
                    <dx:LayoutItem Caption="StdDev">
                        <layoutitemnestedcontrolcollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="stdev" runat="server" AutoPostBack="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </layoutitemnestedcontrolcollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Var">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="var" runat="server" AutoPostBack="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Max">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="max" runat="server" Checked="True" AutoPostBack="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="StdDevp">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="stdevp" runat="server" AutoPostBack="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Varp">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="varp" runat="server" AutoPostBack="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Count Distinct">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="countdistinct" runat="server" AutoPostBack="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Median">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="median" runat="server" AutoPostBack="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Mode">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="mode" runat="server" AutoPostBack="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
