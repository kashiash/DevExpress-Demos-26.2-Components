Imports System
Imports System.Collections.Generic
Imports System.Linq
Imports System.Web
Imports System.Web.SessionState

Namespace DevExpress.Web.Demos
    Public NotInheritable Class ConstructionProjectDataProvider

        Private Sub New()
        End Sub
        Private Const ProjectTasksSessionName As String = "DX_Project_Tasks", ProjectDependenciesSessionName As String = "DX_Project_Dependencies"

        Private Shared ReadOnly Property Session() As HttpSessionState
            Get
                Return HttpContext.Current.Session
            End Get
        End Property

        Public Shared Function GetTasks() As Object
            Return Tasks
        End Function
        Public Shared Function GetDependencies() As Object
            Return Dependencies
        End Function

        Public Shared ReadOnly Property Tasks() As List(Of Task)
            Get
                If Session(ProjectTasksSessionName) Is Nothing Then
                    Session(ProjectTasksSessionName) = CreateTasks()
                End If
                Return DirectCast(Session(ProjectTasksSessionName), List(Of Task))
            End Get
        End Property
        Public Shared ReadOnly Property Dependencies() As List(Of Dependency)
            Get
                If Session(ProjectDependenciesSessionName) Is Nothing Then
                    Session(ProjectDependenciesSessionName) = CreateDependencies()
                End If
                Return DirectCast(Session(ProjectDependenciesSessionName), List(Of Dependency))
            End Get
        End Property

        Private Shared Function CreateTasks() As List(Of Task)
            Dim result = New List(Of Task)()
            Dim currentYear = Date.Now.Year

            result.Add(CreateTask("1", "", "Johnson Residence Construction Project", New Date(currentYear, 1, 1), New Date(currentYear, 1, 1), 0))

            result.Add(CreateTask("2", "1", "Planning and Pre-Construction Phase", New Date(currentYear, 1, 1), New Date(currentYear, 1, 1), 0))
            result.Add(CreateTask("3", "2", "Architectural Design and Site Planning", New Date(currentYear, 1, 1), New Date(currentYear, 1, 15), 0))
            result.Add(CreateTask("4", "2", "Engineering and Final Blueprint", New Date(currentYear, 1, 8), New Date(currentYear, 1, 15), 0))
            result.Add(CreateTask("5", "2", "City Permits and Contracts", New Date(currentYear, 1, 15), New Date(currentYear, 1, 18), 0))

            result.Add(CreateTask("6", "1", "Construction Phase", New Date(currentYear, 1, 18), New Date(currentYear, 1, 18), 0))
            result.Add(CreateTask("7", "6", "Grading and Excavation", New Date(currentYear, 1, 18), New Date(currentYear, 1, 22), 0))
            result.Add(CreateTask("8", "6", "Demolition and Removal", New Date(currentYear, 1, 19), New Date(currentYear, 1, 23), 0))
            result.Add(CreateTask("9", "6", "Foundation and Concrete", New Date(currentYear, 1, 22), New Date(currentYear, 1, 29), 0))
            result.Add(CreateTask("10", "6", "Rough Framing and Carpentery", New Date(currentYear, 1, 25), New Date(currentYear, 2, 5), 0))
            result.Add(CreateTask("11", "6", "Inspection (Structure)", New Date(currentYear, 2, 5), New Date(currentYear, 2, 5), 0))
            result.Add(CreateTask("12", "6", "Electrical Rough-in", New Date(currentYear, 2, 6), New Date(currentYear, 2, 19), 0))
            result.Add(CreateTask("13", "6", "Plumbing Rough-in", New Date(currentYear, 2, 19), New Date(currentYear, 2, 19), 0))
            result.Add(CreateTask("14", "6", "Heating and A/C", New Date(currentYear, 2, 19), New Date(currentYear, 2, 26), 0))
            result.Add(CreateTask("15", "6", "Drywall", New Date(currentYear, 2, 25), New Date(currentYear, 3, 10), 0))
            result.Add(CreateTask("16", "6", "Painting (Exterior)", New Date(currentYear, 3, 7), New Date(currentYear, 3, 21), 0))
            result.Add(CreateTask("17", "6", "Interior Carpentery (Interior)", New Date(currentYear, 3, 17), New Date(currentYear, 3, 29), 0))
            result.Add(CreateTask("18", "6", "Flooring and Interior Paint", New Date(currentYear, 3, 26), New Date(currentYear, 4, 9), 0))

            result.Add(CreateTask("19", "1", "Final Phase", New Date(currentYear, 4, 9), New Date(currentYear, 4, 9), 0))
            result.Add(CreateTask("20", "19", "Review-Punch List", New Date(currentYear, 4, 9), New Date(currentYear, 4, 23), 0))
            result.Add(CreateTask("21", "19", "Final Inspection", New Date(currentYear, 4, 24), New Date(currentYear, 4, 24), 0))
            result.Add(CreateTask("22", "19", "Final Paperwork and Documents", New Date(currentYear, 4, 24), New Date(currentYear, 4, 30), 0))

            Return result
        End Function
        Public Shared Function CreateTask(ByVal id As String, ByVal parentid As String, ByVal subject As String, ByVal start As Date, ByVal [end] As Date, ByVal progress As Integer) As Task
            Dim task = New Task()
            task.ID = id
            task.ParentID = parentid
            task.Subject = subject
            task.StartDate = start
            task.EndDate = [end]
            task.PercentComplete = progress
            Return task
        End Function
        Private Shared Function CreateDependencies() As List(Of Dependency)
            Dim result = New List(Of Dependency)()
            result.Add(New Dependency() With {.ID = "1", .Type = 0, .ParentID = "4", .DependentID = "5"})
            result.Add(New Dependency() With {.ID = "2", .Type = 0, .ParentID = "5", .DependentID = "7"})
            result.Add(New Dependency() With {.ID = "3", .Type = 0, .ParentID = "12", .DependentID = "13"})
            result.Add(New Dependency() With {.ID = "4", .Type = 0, .ParentID = "13", .DependentID = "14"})
            result.Add(New Dependency() With {.ID = "5", .Type = 0, .ParentID = "18", .DependentID = "20"})
            result.Add(New Dependency() With {.ID = "6", .Type = 0, .ParentID = "21", .DependentID = "22"})
            Return result
        End Function


        Public Shared Sub UpdateTask(ByVal task As Task)
            Dim item As Task = Tasks.FirstOrDefault(Function(c) c.ID.Equals(task.ID))
            item.ParentID = task.ParentID
            item.PercentComplete = task.PercentComplete
            item.StartDate= task.StartDate
            item.EndDate= task.EndDate
            item.Subject = task.Subject
        End Sub

        Public Shared Function InsertTask(ByVal task As Task) As String
            task.ID = CreateUniqueId()
            Tasks.Add(task)
            Return task.ID
        End Function
        Public Shared Sub DeleteTask(ByVal task As Task)
            Dim taskToDelete = Tasks.FirstOrDefault(Function(t) t.ID.Equals(task.ID))
            If taskToDelete IsNot Nothing Then
                Tasks.Remove(taskToDelete)
            End If
        End Sub
        Public Shared Sub DeleteTaskByKey(ByVal key As String)
            Dim taskToDelete = Tasks.FirstOrDefault(Function(t) t.ID.Equals(key))
            If taskToDelete IsNot Nothing Then
                Tasks.Remove(taskToDelete)
            End If
        End Sub

        Public Shared Function InsertDependency(ByVal dependency As Dependency) As String
            dependency.ID = CreateUniqueId()
            Dependencies.Add(dependency)
            Return dependency.ID
        End Function
        Public Shared Sub DeleteDependency(ByVal dependency As Dependency)
            Dim dependencyToDelete = Dependencies.FirstOrDefault(Function(t) t.ID.Equals(dependency.ID))
            If dependencyToDelete IsNot Nothing Then
                Dependencies.Remove(dependencyToDelete)
            End If
        End Sub
        Public Shared Sub DeleteDependencyByKey(ByVal key As String)
            Dim dependencyToDelete = Dependencies.FirstOrDefault(Function(t) t.ID.Equals(key))
            If dependencyToDelete IsNot Nothing Then
                Dependencies.Remove(dependencyToDelete)
            End If
        End Sub
        Private Shared Function CreateUniqueId() As String
            Return Guid.NewGuid().ToString()
        End Function
    End Class
End Namespace
