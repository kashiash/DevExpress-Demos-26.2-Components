<%@ Page Language="vb" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta name="viewport" content="width=device-width, user-scalable=no, maximum-scale=1.0, minimum-scale=1.0" />
    <title>Responsive Layout - ASP.NET GridView Control</title>
    <style>
        body, form
        {
            padding: 0;
            margin: 0;
            overflow: hidden;
            min-height: 200px;
            min-width: 360px;
        }
        .grid
        {
            margin: 0 auto;
        }
    </style>
    <script type="text/javascript">
        function UpdateGridHeight() {
            sampleGrid.SetHeight(0);
            var containerHeight = ASPxClientUtils.GetDocumentClientHeight();
            if(document.body.scrollHeight > containerHeight)
                containerHeight = document.body.scrollHeight;
            sampleGrid.SetHeight(containerHeight);
        }
        window.addEventListener('resize', function(evt) {
            if(window.ASPxClientUtils && !ASPxClientUtils.androidPlatform)
                return;
            var activeElement = document.activeElement;
            if(activeElement && (activeElement.tagName === "INPUT" || activeElement.tagName === "TEXTAREA") && activeElement.scrollIntoViewIfNeeded)
                window.setTimeout(function() { activeElement.scrollIntoViewIfNeeded(); }, 0);
        });
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <dx:ASPxGridView runat="server" Width="100%" ID="ASPxGridView1" ClientInstanceName="sampleGrid" CssClass="grid"
            AutoGenerateColumns="False" DataSourceID="DemoDataSource1" KeyFieldName="ProductID" EnableRowsCache="false">
            <Settings VerticalScrollBarMode="Visible" VerticalScrollableHeight="500" />
            <SettingsAdaptivity AdaptivityMode="HideDataCells" AllowOnlyOneAdaptiveDetailExpanded="true"
                AllowHideDataCellsByColumnMinWidth="true"></SettingsAdaptivity>
            <SettingsBehavior AllowEllipsisInText="true"/>
            <EditFormLayoutProperties>
                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="600" />
            </EditFormLayoutProperties>
            <SettingsEditing Mode="EditForm"></SettingsEditing>
            <Columns>
                <dx:GridViewCommandColumn ShowNewButtonInHeader="true" ShowEditButton="true" MinWidth="50" MaxWidth="70" Width="9%" AdaptivePriority="3" />
                <dx:GridViewCommandColumn ShowSelectCheckbox="true" AdaptivePriority="0" MinWidth="50" MaxWidth="90" Width="9%" />
                <dx:GridViewDataTextColumn FieldName="ProductName" AllowTextTruncationInAdaptiveMode="true" MinWidth="230" MaxWidth="400" Width="27%" />
                <dx:GridViewDataComboBoxColumn FieldName="CategoryID" Caption="Category Name" AdaptivePriority="1" MinWidth="100" MaxWidth="250" Width="18%">
                    <PropertiesComboBox DataSourceID="CategoriesDataSource" ValueType="System.Int32" ValueField="CategoryID" TextField="CategoryName" />
                </dx:GridViewDataComboBoxColumn>
                <dx:GridViewDataTextColumn FieldName="QuantityPerUnit" AdaptivePriority="1" MinWidth="150" MaxWidth="250" Width="20%" />
                <dx:GridViewDataSpinEditColumn FieldName="UnitPrice" MinWidth="70" MaxWidth="100" Width="9%">
                    <PropertiesSpinEdit DisplayFormatString="c" DisplayFormatInEditMode="true" MinValue="0" MaxValue="60000">
                        <ValidationSettings Display="Dynamic" RequiredField-IsRequired="true" />
                    </PropertiesSpinEdit>
                </dx:GridViewDataSpinEditColumn>
                <dx:GridViewDataSpinEditColumn FieldName="UnitsInStock" MinWidth="50" MaxWidth="90" Width="8%">
                    <PropertiesSpinEdit MinValue="0" MaxValue="10000" />
                </dx:GridViewDataSpinEditColumn>
                <dx:GridViewDataCheckColumn FieldName="Discontinued" Width="100" AdaptivePriority="2">
                    <PropertiesCheckEdit AllowGrayed="true" AllowGrayedByClick="false" />
                </dx:GridViewDataCheckColumn>
            </Columns>
            <SettingsPager PageSize="40" NumericButtonCount="6" />
            <Styles>
                <Cell Wrap="False" />
            </Styles>
        </dx:ASPxGridView>
        <script type="text/javascript">
        // <![CDATA[
            ASPxClientControl.GetControlCollection().ControlsInitialized.AddHandler(function(s,e){
                UpdateGridHeight();
            });
            ASPxClientControl.GetControlCollection().BrowserWindowResized.AddHandler(function(s,e){
                UpdateGridHeight();
            });
        // ]]> 
        </script>
        <demo:DemoDataSource runat="server" ID="DemoDataSource1" IdentityKey="ProductID" DataSourceID="ProductsDataSource" IsSiteMode="True"></demo:DemoDataSource>
        <ef:EntityDataSource runat="server" ID="ProductsDataSource"
            ContextTypeName="DevExpress.Web.Demos.NorthwindContext"
            EnableDelete="True" EnableInsert="True" EnableUpdate="True"
            EntitySetName="Products">
        </ef:EntityDataSource>
        <ef:EntityDataSource runat="server" ID="CategoriesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Categories"></ef:EntityDataSource>
    </form>
</body>
</html>