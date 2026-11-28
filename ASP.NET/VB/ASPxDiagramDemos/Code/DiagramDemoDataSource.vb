Imports DevExpress.Web.DemoUtils
Imports DevExpress.Web.Internal
Imports Microsoft.AspNet.EntityDataSource
Imports System
Imports System.Collections
Imports System.Data.Entity.Core.Objects
Imports System.Reflection
Imports System.Web

Namespace DevExpress.Web.Demos
    Public Class DiagramDemoDataSource
        Inherits DemoDataSource

        Protected Overrides Function CreateDemoDataSourceView(ByVal viewName As String, ByVal context As HttpContext) As DemoDataSourceView
            Return New DiagramDemoDataSourceView(Me, viewName, context)
        End Function
    End Class
    Public Class DiagramDemoDataSourceView
        Inherits DemoDataSourceView

        Public Sub New(ByVal owner As DemoDataSource, ByVal viewName As String, ByVal context As HttpContext)
            MyBase.New(owner, viewName, context)
        End Sub
        Protected Overrides Function ExecuteInsert(ByVal values As IDictionary) As Integer
            Dim result = MyBase.ExecuteInsert(values)
            Dim underlyingView As EntityDataSourceView = CType(Owner.GetUnderlyingView(), EntityDataSourceView)
            ReflectionUtils.InvokeInstanceMethod(underlyingView, "ConstructContext", New Object(){})
            Dim entityType As Type = CType(ReflectionUtils.GetNonPublicInstancePropertyValue(underlyingView, "EntityClrType"), Type)
            Dim entity = entityType.GetConstructor(BindingFlags.Instance Or BindingFlags.Public Or BindingFlags.NonPublic Or BindingFlags.CreateInstance, Nothing, Type.EmptyTypes, Nothing).Invoke(New Object(){})
            Dim args = GetType(EntityDataSourceChangedEventArgs).GetConstructor(BindingFlags.Instance Or BindingFlags.NonPublic Or BindingFlags.CreateInstance, Nothing, New Type() { GetType(ObjectContext), GetType(Object) }, Nothing).Invoke(New Object() { Nothing, entity })
            ReflectionUtils.SetPropertyValue(entity, Owner.IdentityKey, LastGeneratedIdentity)
            ReflectionUtils.InvokeInstanceMethod(underlyingView, "OnInserted", args)
            Return result
        End Function
    End Class
End Namespace
