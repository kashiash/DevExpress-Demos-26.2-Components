<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.OLAP_KPI" Codebehind="KPI.aspx.cs" %>
<asp:Content ID="ControlOptionsTopContent" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxComboBox runat="server" SelectedIndex="0" ValueType="System.String" Caption="Status Graphics" Width="200" AutoPostBack="True"
                ID="ddlStatusGraphics" OnSelectedIndexChanged="ddlStatusGraphics_SelectedIndexChanged" />
        </div>
        <div class="options-item">
            <dx:ASPxComboBox runat="server" SelectedIndex="0" ValueType="System.String" Caption="Trend Graphics" Width="200" AutoPostBack="True"
                ID="ddlTrendGraphics" OnSelectedIndexChanged="ddlTrendGraphics_SelectedIndexChanged" />
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxPivotGrid ID="pivotGrid" runat="server" ClientInstanceName="pivotGrid" CssClass="" Width="100%"
        OLAPConnectionString="<%$ ConnectionStrings:AdventureWorksCubeFileConnection %>" >
        <Groups>
            <dx:PivotGridWebGroup Caption="Date.Fiscal" Hierarchy="[Date].[Fiscal]" />
        </Groups>
        <Fields>
            <dx:PivotGridField ID="fieldInternetRevenue" Area="DataArea" AreaIndex="0" Caption="Internet Revenue"
                CellFormat-FormatString="c2" CellFormat-FormatType="Numeric">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="[Measures].[Internet Sales Amount]" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField ID="fieldGoal" Area="DataArea" AreaIndex="1" Caption="Goal"
                CellFormat-FormatString="c2" CellFormat-FormatType="Numeric">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="[Measures].[Internet Revenue Goal]" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField ID="fieldStatus" Area="DataArea" AreaIndex="2" Caption="Status">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="[Measures].[Internet Revenue Status]" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField ID="fieldTrend" Area="DataArea" AreaIndex="3" Caption="Trend">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="[Measures].[Internet Revenue Trend]" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField ID="fieldFiscalYear" Area="RowArea" AreaIndex="0" Caption="Fiscal Year"
                GroupIndex="0" InnerGroupIndex="0">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="[Date].[Fiscal].[Fiscal Year]" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField ID="fieldFiscalSemester" Area="RowArea" AreaIndex="1" Caption="Fiscal Semester"
                GroupIndex="0" InnerGroupIndex="1">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="[Date].[Fiscal].[Fiscal Semester]" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField ID="fieldFiscalQuarter" Area="RowArea" AreaIndex="2" Caption="Fiscal Quarter"
                GroupIndex="0" InnerGroupIndex="2">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="[Date].[Fiscal].[Fiscal Quarter]" />
                </DataBindingSerializable>
            </dx:PivotGridField>
        </Fields>
        <OptionsView HorizontalScrollBarMode="Auto" />
        <Styles>
            <FieldValueStyle Wrap="False" />
        </Styles>
    </dx:ASPxPivotGrid>
</asp:Content>
