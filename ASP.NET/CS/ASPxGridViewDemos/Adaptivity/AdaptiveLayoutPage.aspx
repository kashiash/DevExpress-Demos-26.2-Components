<%@ Page Language="C#" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta name="viewport" content="width=device-width, user-scalable=no, maximum-scale=1.0, minimum-scale=1.0" />
    <title>Adaptive Layout - ASP.NET GridView Control</title>
    <style>
        body, form
        {
            padding: 0;
            margin: 0;
            overflow: hidden;
            min-height: 200px;
            min-width: 400px;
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
            <SettingsAdaptivity AdaptivityMode="HideDataCellsWindowLimit" HideDataCellsAtWindowInnerWidth="780" AllowOnlyOneAdaptiveDetailExpanded="true" AdaptiveDetailColumnCount="2"></SettingsAdaptivity>
            <EditFormLayoutProperties>
                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="600" />
            </EditFormLayoutProperties>
            <SettingsEditing Mode="EditForm"></SettingsEditing>
            <Columns>
                <dx:GridViewCommandColumn ShowNewButtonInHeader="true" ShowDeleteButton="True" ShowEditButton="true" MinWidth="100" MaxWidth="150" Width="14%" />
                <dx:GridViewDataTextColumn FieldName="ProductName" MinWidth="280" MaxWidth="450" Width="36%" />
                <dx:GridViewDataComboBoxColumn FieldName="CategoryID" Caption="Category Name" AdaptivePriority="1" MinWidth="150" MaxWidth="250" Width="20%">
                    <PropertiesComboBox DataSourceID="CategoriesDataSource" ValueType="System.Int32" ValueField="CategoryID" TextField="CategoryName" />
                </dx:GridViewDataComboBoxColumn>
                <dx:GridViewDataTextColumn FieldName="QuantityPerUnit" AdaptivePriority="1" MinWidth="150" MaxWidth="250" Width="20%" />
                <dx:GridViewDataSpinEditColumn FieldName="UnitPrice" MinWidth="100" MaxWidth="150" Width="12%">
                    <PropertiesSpinEdit DisplayFormatString="c" DisplayFormatInEditMode="true" MinValue="0" MaxValue="60000">
                        <ValidationSettings Display="Dynamic" RequiredField-IsRequired="true" />
                    </PropertiesSpinEdit>
                </dx:GridViewDataSpinEditColumn>
            </Columns>
            <SettingsPager PageSize="30" NumericButtonCount="6" />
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
            ASPxClientControl.GetControlCollection().EndCallback.AddHandler(function(s,e){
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
