<%@ Page Language="vb" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Miscellaneous_ChartTitles" Codebehind="ChartTitles.aspx.vb" %>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" ClientInstanceName="chart" runat="server"
        Height="400px" Width="700px"
        OnCustomCallback="WebChartControl1_CustomCallback"
        OnObjectSelected="WebChartControl1_ObjectSelected" SelectionMode="Single"
        OnCustomJSProperties="WebChartControl1_CustomJSProperties"
        AlternateText="The Random Points chart." CrosshairEnabled="False"
        ToolTipEnabled="False" RenderFormat="Svg">
        <SeriesSerializable>
            <dx:Series Name="Series 1" LabelsVisibility="False">
                <ViewSerializable>
                    <dx:AreaSeriesView MarkerVisibility="False"></dx:AreaSeriesView>
                </ViewSerializable>
            </dx:Series>
        </SeriesSerializable>
        <ClientSideEvents ObjectSelected="function(s, e) {
                                            e.processOnServer = false;
                                            if (!textChanged) {
                                                oldSelectedTitleIndex = selectedTitleIndex;
                                                selectedTitleIndex = -1;
                                                if (e.hitInfo.inChartTitle)
                                                    for (var i = 0; i &lt; chart.chart.titles.length; i++)
                                                        if (e.hitObject === chart.chart.titles[i])
                                                            selectedTitleIndex = i;
                                                if(selectedTitleIndex == -1)
                                                    selectedTitleIndex = oldSelectedTitleIndex;
                                                e.processOnServer = selectedTitleIndex != oldSelectedTitleIndex;
                                            }
                                         }"
            EndCallback="function(s, e) { UpdateControls(); }"
            ObjectHotTracked="function(s, e) { s.SetCursor(e.hitInfo.inChartTitle &amp;&amp; !textChanged ? 'pointer' : 'default'); }" />
        <Legend Visibility="False"></Legend>
        <BorderOptions Visibility="False" />
        <Titles>
            <dx:ChartTitle WordWrap="True" Text="With XtraCharts, &lt;b&gt;you&lt;/b&gt; can display an &lt;u&gt;unlimited&lt;/u&gt; number of &lt;color=blue&gt;chart titles&lt;/color&gt;"></dx:ChartTitle>
            <dx:ChartTitle Dock="Bottom" Text="&lt;size=14&gt;Title&lt;/size&gt; &lt;size=+2&gt;with &lt;size=+6&gt;a&lt;/size&gt;&lt;/size&gt; &lt;size=24&gt;variable&lt;/size&gt; &lt;size=14&gt;font &lt;size=+6&gt;size&lt;/size&gt;&lt;/size&gt;"></dx:ChartTitle>
            <dx:ChartTitle Dock="Left" Text="&lt;i&gt;Italicized&lt;/i&gt; title"></dx:ChartTitle>
            <dx:ChartTitle Dock="Right" Text="&lt;color=red&gt;Multi&lt;/color&gt;-&lt;color=green&gt;color&lt;/color&gt; &lt;color=blue&gt;title&lt;/color&gt;"></dx:ChartTitle>
        </Titles>
        <DiagramSerializable>
            <dx:XYDiagram>
                <AxisX Visibility="False" VisibleInPanesSerializable="-1">
                    <WholeRange AutoSideMargins="False" SideMarginsValue="0"></WholeRange>
                </AxisX>
                <AxisY Visibility="False" VisibleInPanesSerializable="-1"></AxisY>
            </dx:XYDiagram>
        </DiagramSerializable>
    </dx:WebChartControl>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <script type="text/javascript">
    <!--
    var selectedTitleIndex = 0;
    var textChanged = false;
    function UpdateControls() {
        textChanged = false;
        for (var i = 0; i < cmbAlignment.GetItemCount() ; i++)
            if (cmbAlignment.GetItem(i).value == chart.chart.titles[selectedTitleIndex].alignment)
                cmbAlignment.SetSelectedIndex(i);
        for (var i = 0; i < cmbDock.GetItemCount() ; i++)
            if (cmbDock.GetItem(i).value == chart.chart.titles[selectedTitleIndex].dock)
                cmbDock.SetSelectedIndex(i);
        var text = "";
        for (var i = 0; i < chart.chart.titles[selectedTitleIndex].lines.length; i++) {
            if (text != "")
                text += "\r\n";
            text += chart.chart.titles[selectedTitleIndex].lines[i];
        }
        mmoText.SetText(text);
        chbWordWrap.SetChecked(chart.cp_wordwrap);
    }
    function UpdateChart() {
        chart.PerformCallback("ChartTitle" + "|" + selectedTitleIndex + "|" + cmbAlignment.GetSelectedIndex() + "|" + cmbDock.GetSelectedIndex() + "|" + mmoText.GetText() + "|" + chbWordWrap.GetChecked());
    }
    //-->
    </script>
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Title Settings">
                <Items>
                    <dx:LayoutItem Caption="Alignment">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cmbAlignment" ClientInstanceName="cmbAlignment" Runat="server" ValueType="System.String" SelectedIndex="0">
                                    <Items>
                                        <dx:ListEditItem Value="Near" Text="Near" />
                                        <dx:ListEditItem Value="Center" Text="Center" />
                                        <dx:ListEditItem Value="Far" Text="Far" />
                                    </Items>
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { UpdateChart(); }" CloseUp="function(s, e) { 
                                        if (textChanged)
                                            UpdateChart();
                                        }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Dock">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cmbDock" ClientInstanceName="cmbDock" Runat="server" ValueType="System.String" SelectedIndex="0">
                                    <Items>
                                        <dx:ListEditItem Value="Top" Text="Top" />
                                        <dx:ListEditItem Value="Bottom" Text="Bottom" />
                                        <dx:ListEditItem Value="Left" Text="Left" />
                                        <dx:ListEditItem Value="Right" Text="Right" />
                                    </Items>
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { UpdateChart(); }" CloseUp="function(s, e) { 
                                        if (textChanged)
                                            UpdateChart();
                                        }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Word Wrap">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chbWordWrap" ClientInstanceName="chbWordWrap" Runat="server">
                                    <ClientSideEvents CheckedChanged="function(s, e) { UpdateChart(); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutGroup Caption="Text">
                <Items>
                    <dx:LayoutItem ShowCaption="False">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxMemo ID="mmoText" ClientInstanceName="mmoText" Runat="server" Width="100%" Height="60px">
                                    <ClientSideEvents KeyDown="function(s, e) { 
                                        textChanged = true;
                                        btnOk.SetEnabled(textChanged); 
                                        btnCancel.SetEnabled(textChanged);
                                    }" />
                                </dx:ASPxMemo>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem ShowCaption="False">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <table style="align-items:center;">
                                    <tr>
                                        <td style="padding-right: 2px;">
                                            <dx:ASPxButton ID="btnOk" ClientInstanceName="btnOk" runat="server" text="OK" AutoPostBack="False" >
                                                <ClientSideEvents Init="function(s, e) { btnOk.SetEnabled(false); }" Click="function(s, e) { 
                                                    UpdateChart(); 
                                                    textChanged = false;
                                                    btnOk.SetEnabled(textChanged);
                                                    btnCancel.SetEnabled(textChanged);
                                                }" />
                                            </dx:ASPxButton>
                                        </td>
                                        <td style="padding-left: 2px;">
                                            <dx:ASPxButton ID="btnCancel" ClientInstanceName="btnCancel" runat="server" text="Cancel" AutoPostBack="False" >
                                                <ClientSideEvents Click="function(s, e) { UpdateControls(); }" Init="function(s, e) { btnCancel.SetEnabled(false); }" />
                                            </dx:ASPxButton>
                                        </td>
                                    </tr>
                                </table>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>