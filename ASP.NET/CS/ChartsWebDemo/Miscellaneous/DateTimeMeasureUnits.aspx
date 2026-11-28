<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.DateTimeMeasureUnits" Codebehind="DateTimeMeasureUnits.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="400px" Width="700px" RenderFormat="Svg"
            ClientInstanceName="chart" CrosshairEnabled="True" OnCustomCallback="WebChartControl1_CustomCallback">
        <SeriesSerializable>
            <dx:Series Name="Orders" ArgumentScaleType="DateTime" LabelsVisibility="False">
                <ViewSerializable>
                    <dx:SideBySideBarSeriesView></dx:SideBySideBarSeriesView>
                </ViewSerializable>
            </dx:Series>
        </SeriesSerializable>
        <Legend Visibility="False"></Legend>
        <BorderOptions Visibility="False" />
        <Titles>
            <dx:ChartTitle Text="Orders"></dx:ChartTitle>
        </Titles>
        <DiagramSerializable>
            <dx:XYDiagram>
                <AxisX Title-Text="Date" VisibleInPanesSerializable="-1" MinorCount="3">                                 
                    <GridLines Visible="True"></GridLines>
                    <DateTimeScaleOptions ScaleMode="Automatic" AutoGrid="False" AggregateFunction="Sum"></DateTimeScaleOptions>
                </AxisX>
                <AxisY Title-Text="Thousands of Dollars" Title-Visibility="True" VisibleInPanesSerializable="-1">
                    <GridLines MinorVisible="True"></GridLines>
                </AxisY>
            </dx:XYDiagram>
        </DiagramSerializable>
    </dx:WebChartControl>
    <asp:AccessDataSource ID="AccessDataSource1" runat="server" DataFile="~/App_Data/nwind.mdb"
        SelectCommand="SELECT [Freight], [OrderDate] FROM [Orders]">
    </asp:AccessDataSource>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <script type="text/javascript">
        function AddGridAlignmentItems(items, fromIndex) {
            for (var itemIndex = fromIndex; itemIndex < items.length; itemIndex++) {
                var item = items[itemIndex];
                cbGridAlignment.AddItem(item, item);
            }
        }
        function FillGridAlignmentCombo(measureUnit) {
            var availableAlignments = ["Week", "Month", "Quarter", "Year"];
            for (var alignmentIndex = 0; alignmentIndex < availableAlignments.length; alignmentIndex++) {
                if (availableAlignments[alignmentIndex] == measureUnit) {
                    AddGridAlignmentItems(availableAlignments, alignmentIndex);
                    break;
                }
            }
        }
        function UpdateGridAlignment() {
            var scaleMode = cbScaleMode.GetValue();
            var measureUnit = scaleMode == "Manual" ? cbMeasureUnits.GetValue() : "Week";
            cbGridAlignment.ClearItems();
            FillGridAlignmentCombo(measureUnit);
            cbGridAlignment.SetSelectedIndex(0);
            chbAutoGrid.SetChecked(true);
            cbGridAlignment.SetEnabled(false);
        }
    </script>
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Axis Settings">
                <Items>
                     <dx:LayoutItem Caption="Scale Mode">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbScaleMode" runat="server" SelectedIndex="0" ClientInstanceName="cbScaleMode">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) {
                                        UpdateGridAlignment();
                                        chart.PerformCallback(&quot;SelectScaleMode&quot;);
                                        var scaleMode = cbScaleMode.GetValue();
                                        cbMeasureUnits.SetEnabled(scaleMode == 'Manual');
                                        cbAggregateFunction.SetEnabled(scaleMode != 'Continuous');
                                        chbAutoGrid.SetEnabled(scaleMode != 'Automatic');
                                    }" />
                                    <Items>
                                        <dx:ListEditItem Text="Automatic" Value="Automatic" />
                                        <dx:ListEditItem Text="Manual" Value="Manual" />
                                        <dx:ListEditItem Text="Continuous" Value="Continuous" />
                                    </Items>                        
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Measure Unit">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbMeasureUnits" runat="server" SelectedIndex="0" ClientInstanceName="cbMeasureUnits">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) {
                                        UpdateGridAlignment();
                                        chart.PerformCallback(&quot;SelectMeasureUnits&quot;);
                                    }"/>
                                    <Items>
                                        <dx:ListEditItem Text="Week" Value="Week" />
                                        <dx:ListEditItem Text="Month" Value="Month" />
                                        <dx:ListEditItem Text="Quarter" Value="Quarter" />
                                        <dx:ListEditItem Text="Year" Value="Year" />
                                    </Items>                        
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Aggregate Function">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbAggregateFunction" runat="server" SelectedIndex="3" ClientInstanceName="cbAggregateFunction">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) {chart.PerformCallback(&quot;SelectAggregateFunction&quot;);}" />
                                    <Items>
                                        <dx:ListEditItem Text="Average" Value="Average" />
                                        <dx:ListEditItem Text="Minimum" Value="Minimum" />
                                        <dx:ListEditItem Text="Maximum" Value="Maximum" />
                                        <dx:ListEditItem Text="Sum" Value="Sum" />
                                        <dx:ListEditItem Text="Count" Value="Count" />
                                    </Items>                        
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Auto Grid">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chbAutoGrid" runat="server" Checked="True" ClientInstanceName="chbAutoGrid">
                                    <ClientSideEvents CheckedChanged="function(s, e) {
                                        chart.PerformCallback(&quot;SetAutoGrid&quot;);
                                        cbGridAlignment.SetEnabled(!chbAutoGrid.GetChecked());
                                    }" />               
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Grid Alignment">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbGridAlignment" runat="server" ClientInstanceName="cbGridAlignment" EnableSynchronization="True">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;SelectGridAlignment&quot;); }" />               
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
