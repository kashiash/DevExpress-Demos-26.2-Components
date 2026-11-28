<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.ErrorBars" Codebehind="ErrorBars.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <asp:ObjectDataSource ID="ObjectDataSource1" runat="server" SelectMethod="GetDataSource" TypeName="DevExpress.Web.Demos.DataSourceItem"></asp:ObjectDataSource>
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="400px" Width="700px" RenderFormat="Svg"
        ClientInstanceName="chart" OnCustomCallback="WebChartControl1_CustomCallback" CrosshairEnabled="True" DataSourceID="ObjectDataSource1" >
        <DiagramSerializable>
            <dx:XYDiagram>
                <AxisX VisibleInPanesSerializable="-1">
                    <tickmarks minorvisible="False" />
                </AxisX>
                <AxisY VisibleInPanesSerializable="-1">
                    <visualrange autosidemargins="False" sidemarginsvalue="0" />
                    <wholerange auto="False" autosidemargins="False" maxvalueserializable="65" minvalueserializable="0" sidemarginsvalue="0" />
                </AxisY>
            </dx:XYDiagram>
        </DiagramSerializable>
        <Legend Name="Default Legend" visibility="False">
        </Legend>
        <SeriesSerializable>
            <dx:Series Name="Series 1" ArgumentDataMember="Argument" ValueDataMembersSerializable="Value">
            </dx:Series>
        </SeriesSerializable>
        <BorderOptions Visibility="False"></BorderOptions>
    </dx:WebChartControl>
</asp:Content>
<asp:Content ID="Content2" runat="server" contentplaceholderid="CustomHeadHolder">
    <style type="text/css">
        .auto-style6 {
            width: 214px;
        }
        .auto-style7 {
            width: 66px;
        }
    </style>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Series Settings">
                <Items>
                     <dx:LayoutItem Caption="Series View">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                               <dx:ASPxComboBox ID="cmbSeriesView" runat="server" ValueType="System.String" >
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) {chart.PerformCallback(&quot;ChangeSeriesView&quot;);}" />
                                    <Items>
                                        <dx:ListEditItem Text="Bar" Value="Bar" Selected="True" />
                                        <dx:ListEditItem Text="Point" Value="Point" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutGroup Caption="Error Bars Settings">
                <Items>
                    <dx:LayoutItem Caption="Error Bars Kind">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cmbKind" runat="server" ValueType="System.String" ClientInstanceName="cmbbKind">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;ChangeErrorBarsKind&quot;);}" />
                                    <Items>
                                        <dx:ListEditItem Text="Fixed Values" Value="Fixed Values" Selected="True" />
                                        <dx:ListEditItem Text="Percentage" Value="Percentage" />
                                        <dx:ListEditItem Text="Standard Deviation" Value="Standard Deviation" />
                                        <dx:ListEditItem Text="Standard Error" Value="Standard Error" />
                                        <dx:ListEditItem Text="Data Source" Value="Data Source" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Direction">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cmbDirection" runat="server" ValueType="System.String" ClientInstanceName="cmbbKind" >
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;ChangeErrorBarsDirection&quot;); }" />
                                    <Items>
                                        <dx:ListEditItem Text="Both" Value="Both" Selected="True" />
                                        <dx:ListEditItem Text="Minus" Value="Minus" />
                                        <dx:ListEditItem Text="Plus" Value="Plus" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="End Style">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cmbEndStyle" runat="server" ValueType="System.String" >
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;ChangeEndStyle&quot;);}" />
                                    <Items>
                                        <dx:ListEditItem Text="Cap" Value="Cap" Selected="True" />
                                        <dx:ListEditItem Text="No Cap" Value="No Cap" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
