<%@ Page Language="vb" Inherits="DevExpress.Web.Demos.FloatingActionButton_FloatingActionButtonForGridViewPage" Codebehind="FloatingActionButtonForGridViewPage.aspx.vb" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta name="viewport" content="width=device-width, user-scalable=no, maximum-scale=1.0, minimum-scale=1.0" />
    <title></title>
    <style type="text/css">
        body, form {
            padding: 0;
            margin: 0;
            overflow: hidden;
            min-height: 200px;
            min-width: 360px;
        }
    </style>
    <%--start highlighted block--%>
    <script type="text/javascript">
        function UpdateGridHeight(){
            grid.SetHeight(0);
            var containerHeight = ASPxClientUtils.GetDocumentClientHeight();
            if(document.body.scrollHeight > containerHeight)
                containerHeight = document.body.scrollHeight;
            grid.SetHeight(containerHeight);
        }
        function OnGridViewInit(s, e) {
            fab.SetActionContext("NewRowContext");
        }
        function OnRowClick(s, e) {
            if(s.IsNewRowEditing() || s.IsEditing())
                e.cancel = true;
            else
                fab.SetActionContext("FocusedRowContext", true);
        }
        function OnActionItemClick(s, e) {
            if(e.actionName === "NewRow") {
                grid.AddNewRow();
            } else if(e.actionName === "EditRow") {
                grid.StartEditRow(grid.GetFocusedRowIndex());
                grid.SetFocusedRowIndex(-1);
            } else if(e.actionName === "DeleteRow") {
                grid.DeleteRow(grid.GetFocusedRowIndex());
                grid.SetFocusedRowIndex(-1);
            } else if(e.actionName === "Save") {
                grid.UpdateEdit();
            } else if(e.actionName === "Cancel") {
                grid.CancelEdit();
            }
        }
        function OnEndCallback(s, e) {
            var isEditing = s.IsNewRowEditing() || s.IsEditing();
            if(isEditing) {
                fab.SetActionContext("CancelContext", true);
                ASPxClientEdit.AttachEditorModificationListener(onEditorsChanged, function (control) {
                    var parent = control.GetParentControl();
                    if(parent && parent instanceof ASPxClientFormLayout)
                        return parent.GetParentControl() === grid;
                    else
                        return false;
                });
            }
            else
                fab.SetActionContext("NewRowContext");
        }
        function onEditorsChanged(s, e) {
            fab.SetActionContext("EditingRowContext", true);
        }
        function OnActionCollapsing(s, e) {
            if (e.contextName === "EditingRowContext")
                s.ExpandActionGroupItems();
            var isRowActionContext = e.contextName === "EditingRowContext" || e.contextName === "FocusedRowContext";
            var isCollapsedByButton = e.collapseReason === ASPxClientFloatingActionButtonCollapseReason.CollapseButton;
            if(isRowActionContext && isCollapsedByButton) {
                setTimeout(function () {
                    grid.CancelEdit();
                    grid.SetFocusedRowIndex(-1);
                    fab.SetActionContext("NewRowContext");
                }, 100);
            }
        }
    </script>
    <%--end highlighted block--%>
</head>
<body>
    <form id="form1" runat="server">
    <dx:ASPxGridView ID="GridView" runat="server" DataSourceID="DemoDataSource1" KeyFieldName="ProductID" Width="100%" EnableRowsCache="false" ClientInstanceName="grid" >
        <ClientSideEvents
            Init="OnGridViewInit"
            RowClick="OnRowClick"
            EndCallback="OnEndCallback"
        />
        <Columns>
            <dx:GridViewDataTextColumn FieldName="ProductName" >
                 <PropertiesTextEdit>
                    <ValidationSettings Display="Dynamic" RequiredField-IsRequired="true" />
                </PropertiesTextEdit>
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataComboBoxColumn FieldName="CategoryID" Caption="Category Name">
                <PropertiesComboBox DataSourceID="CategoriesDataSource" ValueType="System.Int32" ValueField="CategoryID" TextField="CategoryName" />
            </dx:GridViewDataComboBoxColumn>
            <dx:GridViewDataTextColumn FieldName="QuantityPerUnit" />
            <dx:GridViewDataSpinEditColumn FieldName="UnitPrice">
                <PropertiesSpinEdit DisplayFormatString="c" DisplayFormatInEditMode="true" MinValue="0" MaxValue="60000">
                    <ValidationSettings Display="Dynamic" RequiredField-IsRequired="true" />
                </PropertiesSpinEdit>
            </dx:GridViewDataSpinEditColumn>
        </Columns>
        <EditFormLayoutProperties ColumnCount="2">
            <Items>
                <dx:GridViewColumnLayoutItem ColumnName="ProductName" />
                <dx:GridViewColumnLayoutItem ColumnName="CategoryID" />
                <dx:GridViewColumnLayoutItem ColumnName="QuantityPerUnit" />
                <dx:GridViewColumnLayoutItem ColumnName="UnitPrice" />
            </Items>
            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="450" />
        </EditFormLayoutProperties>
        <Settings VerticalScrollableHeight="400" />
        <SettingsPager Mode="EndlessPaging" PageSize="10" />
        <SettingsEditing Mode="EditForm" />
        <SettingsBehavior AllowFocusedRow="true" />
    </dx:ASPxGridView>
    <dx:ASPxFloatingActionButton ID="ASPxFloatingActionButton1" runat="server" ClientInstanceName="fab" HorizontalMargin="35" ContainerElementID="form1">
        <ClientSideEvents 
            ActionItemClick="OnActionItemClick"
            ActionCollapsing="OnActionCollapsing"
        />
        <Items>
            <dx:FABAction ActionName="NewRow" ContextName="NewRowContext" Text="Add new row">
            </dx:FABAction>
            <dx:FABAction ActionName="Cancel" ContextName="CancelContext">
                <Image Url="../Content/FloatingActionButton/Images/Cancel.svg"></Image>
            </dx:FABAction>
            <dx:FABActionGroup ContextName="FocusedRowContext">
                <ExpandImage Url="../Content/FloatingActionButton/Images/EditRowContext.svg"></ExpandImage>
                <Items>
                    <dx:FABActionItem ActionName="DeleteRow" Text="Delete">
                        <Image Url="../Content/FloatingActionButton/Images/Delete.svg"></Image>
                    </dx:FABActionItem>
                    <dx:FABActionItem ActionName="EditRow" Text="Edit">
                        <Image Url="../Content/FloatingActionButton/Images/Edit.svg"></Image>
                    </dx:FABActionItem>
                </Items>
            </dx:FABActionGroup>
            <dx:FABActionGroup ContextName="EditingRowContext">
                <Items>
                    <dx:FABActionItem ActionName="Save" Text="Save">
                        <Image Url="../Content/FloatingActionButton/Images/Save.svg"></Image>
                    </dx:FABActionItem>
                </Items>
            </dx:FABActionGroup>
        </Items>
    </dx:ASPxFloatingActionButton>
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
    <demo:DemoDataSource runat="server" ID="DemoDataSource1" IdentityKey="ProductID" DataSourceID="ProductsDataSource" IsSiteMode="True" />
    <ef:EntityDataSource runat="server" ID="ProductsDataSource"
        ContextTypeName="DevExpress.Web.Demos.NorthwindContext"
        EnableDelete="True" EnableInsert="true" EnableUpdate="true"
        EntitySetName="Products" />
    <ef:EntityDataSource runat="server" ID="CategoriesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Categories" />
    </form>
</body>
</html>