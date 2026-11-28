<%@ Page Language="vb" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.LegendDemo" Codebehind="Legend.aspx.vb" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="400px"
        Width="700px" ClientInstanceName="chart" ToolTipEnabled="False"
        OnCustomCallback="WebChartControl1_CustomCallback" CrosshairEnabled="False" RenderFormat="Svg">
        <SeriesSerializable>
            <dx:Series Name="Series Name 1" ArgumentScaleType="Numerical">
                <ViewSerializable>
                    <dx:PointSeriesView></dx:PointSeriesView>
                </ViewSerializable>
            </dx:Series>
            <dx:Series Name="Long Series Name 1" ArgumentScaleType="Numerical">
                <ViewSerializable>
                    <dx:PointSeriesView></dx:PointSeriesView>
                </ViewSerializable>
            </dx:Series>
            <dx:Series Name="Very Long Series Name 1" ArgumentScaleType="Numerical">
                <ViewSerializable>
                    <dx:PointSeriesView></dx:PointSeriesView>
                </ViewSerializable>
            </dx:Series>
            <dx:Series Name="Very Long Series Name 2" ArgumentScaleType="Numerical">
                <ViewSerializable>
                    <dx:PointSeriesView></dx:PointSeriesView>
                </ViewSerializable>
            </dx:Series>
            <dx:Series Name="Long Series Name 2" ArgumentScaleType="Numerical">
                <ViewSerializable>
                    <dx:PointSeriesView></dx:PointSeriesView>
                </ViewSerializable>
            </dx:Series>
            <dx:Series Name="Series Name 2" ArgumentScaleType="Numerical">
                <ViewSerializable>
                    <dx:PointSeriesView></dx:PointSeriesView>
                </ViewSerializable>
            </dx:Series>
            <dx:Series Name="Series Name 3" ArgumentScaleType="Numerical">
                <ViewSerializable>
                    <dx:PointSeriesView></dx:PointSeriesView>
                </ViewSerializable>
            </dx:Series>
            <dx:Series Name="Long Series Name 3" ArgumentScaleType="Numerical">
                <ViewSerializable>
                    <dx:PointSeriesView></dx:PointSeriesView>
                </ViewSerializable>
            </dx:Series>
            <dx:Series Name="Very Long Series Name 3" ArgumentScaleType="Numerical">
                <ViewSerializable>
                    <dx:PointSeriesView></dx:PointSeriesView>
                </ViewSerializable>
            </dx:Series>
            <dx:Series Name="Very Long Series Name 4" ArgumentScaleType="Numerical">
                <ViewSerializable>
                    <dx:PointSeriesView></dx:PointSeriesView>
                </ViewSerializable>
            </dx:Series>
            <dx:Series Name="Long Series Name 4" ArgumentScaleType="Numerical">
                <ViewSerializable>
                    <dx:PointSeriesView></dx:PointSeriesView>
                </ViewSerializable>
            </dx:Series>
            <dx:Series Name="Series Name 4" ArgumentScaleType="Numerical">
                <ViewSerializable>
                    <dx:PointSeriesView></dx:PointSeriesView>
                </ViewSerializable>
            </dx:Series>
        </SeriesSerializable>
        <Legend MaxHorizontalPercentage="50" MaxVerticalPercentage="50"></Legend>
        <BorderOptions Visibility="False" />
        <DiagramSerializable>
            <dx:XYDiagram>
                <AxisX Title-Text="" VisibleInPanesSerializable="-1" Interlaced="True">
                    <GridLines Visible="True"></GridLines>
                    <Label/>
                </AxisX>
                <AxisY Title-Text="" Title-Visibility="True" VisibleInPanesSerializable="-1" MinorCount="4">                    
                    <GridLines Visible="False"></GridLines>
                </AxisY>
            </dx:XYDiagram>
        </DiagramSerializable>
    </dx:WebChartControl>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Legend Settings">
                <Items>
                    <dx:LayoutItem Caption="Horizontal Alignment">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbHorAlignment" runat="server" ValueType="System.String">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;HorAligment&quot;); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Vertical Alignment">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbVertAlignment" runat="server" ValueType="System.String">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;VerAligment&quot;); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Direction">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbDirection" runat="server" ValueType="System.String" ClientInstanceName="cmbDirection">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) {
                                        chbEquallySpacedItems.SetEnabled(cmbDirection.GetSelectedIndex() &gt; 1);
                                        chart.PerformCallback(&quot;Direction&quot;);
                                    }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Equally Spaced Items">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chbEquallySpaced" runat="server" ClientInstanceName="chbEquallySpacedItems">
                                    <ClientSideEvents CheckedChanged="function(s, e) { chart.PerformCallback(&quot;EqSpaced&quot;); }" Init="function(s, e) { chbEquallySpacedItems.SetEnabled(cmbDirection.GetSelectedIndex() &gt; 1); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Max Width">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbMaxHorPercentage" runat="server" ValueType="System.String">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;MaxHorPrctg&quot;); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Max Height">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbMaxVertPercentage" runat="server" ValueType="System.String">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;MaxVerPrctg&quot;); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>