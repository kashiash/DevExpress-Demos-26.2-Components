Imports System
Imports System.Collections.Generic
Imports System.Linq
Imports System.Web
Imports System.Web.SessionState

Namespace DevExpress.Web.Demos
    Public NotInheritable Class RequirementsDataProvider

        Private Sub New()
        End Sub
        Private Const RequirementsTasksSessionName As String = "DX_Requirements_Tasks", RequirementsDependenciesSessionName As String = "DX_Requirements_Dependencies", RequirementsResourcesSessionName As String = "DX_Requirements_Resources", RequirementsResourceAssignmentsSessionName As String = "DX_Requirements_ResourceAssignments"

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
        Public Shared Function GetResources() As Object
            Return Resources
        End Function
        Public Shared Function GetResourceAssignments() As Object
            Return ResourceAssignments
        End Function


        Public Shared ReadOnly Property Tasks() As List(Of Task)
            Get
                If Session(RequirementsTasksSessionName) Is Nothing Then
                    Session(RequirementsTasksSessionName) = CreateTasks()
                End If
                Return DirectCast(Session(RequirementsTasksSessionName), List(Of Task))
            End Get
        End Property
        Public Shared ReadOnly Property Dependencies() As List(Of Dependency)
            Get
                If Session(RequirementsDependenciesSessionName) Is Nothing Then
                    Session(RequirementsDependenciesSessionName) = CreateDependencies()
                End If
                Return DirectCast(Session(RequirementsDependenciesSessionName), List(Of Dependency))
            End Get
        End Property
        Public Shared ReadOnly Property Resources() As List(Of Resource)
            Get
                If Session(RequirementsResourcesSessionName) Is Nothing Then
                    Session(RequirementsResourcesSessionName) = CreateResources()
                End If
                Return DirectCast(Session(RequirementsResourcesSessionName), List(Of Resource))
            End Get
        End Property
        Public Shared ReadOnly Property ResourceAssignments() As List(Of ResourceAssignment)
            Get
                If Session(RequirementsResourceAssignmentsSessionName) Is Nothing Then
                    Session(RequirementsResourceAssignmentsSessionName) = CreateResourceAssignments()
                End If
                Return DirectCast(Session(RequirementsResourceAssignmentsSessionName), List(Of ResourceAssignment))
            End Get
        End Property

        Private Shared Function CreateTasks() As List(Of Task)
            Dim result = New List(Of Task)()
            Dim currentYear = Date.Now.Year
            Dim currentMonth = Date.Now.Month

            result.Add(CreateTask("1", "", "Analysis/Software Requirements", New Date(currentYear, currentMonth, 1), New Date(currentYear, currentMonth, 28), 31))

            result.Add(CreateTask("2", "1", "Conduct needs analysis", New Date(currentYear, currentMonth, 1), New Date(currentYear, currentMonth, 3), 15))
            result.Add(CreateTask("3", "1", "Draft preliminary software specifications", New Date(currentYear, currentMonth, 3), New Date(currentYear, currentMonth, 5), 30))
            result.Add(CreateTask("4", "1", "Review software specifications/budget with team", New Date(currentYear, currentMonth, 4), New Date(currentYear, currentMonth, 6), 60))
            result.Add(CreateTask("5", "1", "Incorporate feedback on software specifications", New Date(currentYear, currentMonth, 6), New Date(currentYear, currentMonth, 8), 45))

            result.Add(CreateTask("6", "1", "Develop delivery timeline", New Date(currentYear, currentMonth, 8), New Date(currentYear, currentMonth, 14), 0))
            result.Add(CreateTask("7", "1", "Obtain approvals to proceed (concept, timeline, budget)", New Date(currentYear, currentMonth, 14), New Date(currentYear, currentMonth, 20), 0))
            result.Add(CreateTask("8", "1", "Draft preliminary software specifications", New Date(currentYear, currentMonth, 20), New Date(currentYear, currentMonth, 25), 0))
            result.Add(CreateTask("9", "1", "Secure required resources", New Date(currentYear, currentMonth, 25), New Date(currentYear, currentMonth, 28), 0))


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
            result.Add(New Dependency() With {.ID = "1", .Type = 0, .ParentID = "2", .DependentID = "3"})
            result.Add(New Dependency() With {.ID = "2", .Type = 0, .ParentID = "3", .DependentID = "4"})
            result.Add(New Dependency() With {.ID = "3", .Type = 0, .ParentID = "4", .DependentID = "5"})
            result.Add(New Dependency() With {.ID = "4", .Type = 0, .ParentID = "5", .DependentID = "6"})
            result.Add(New Dependency() With {.ID = "5", .Type = 0, .ParentID = "6", .DependentID = "7"})
            result.Add(New Dependency() With {.ID = "6", .Type = 0, .ParentID = "7", .DependentID = "8"})
            result.Add(New Dependency() With {.ID = "7", .Type = 0, .ParentID = "8", .DependentID = "9"})
            Return result
        End Function

        Private Shared Function CreateResources() As List(Of Resource)
            Dim result = New List(Of Resource)()
            result.Add(New Resource() With {.ID = "1", .Name = "John Heart"})
            result.Add(New Resource() With {.ID = "2", .Name = "Paul Peyton"})
            result.Add(New Resource() With {.ID = "3", .Name = "Robert Reagan"})
            result.Add(New Resource() With {.ID = "4", .Name = "Greta Sims"})
            result.Add(New Resource() With {.ID = "5", .Name = "Brett Wade"})
            result.Add(New Resource() With {.ID = "6", .Name = "Sandra Johnson"})
            result.Add(New Resource() With {.ID = "7", .Name = "Kevin Carter"})
            result.Add(New Resource() With {.ID = "8", .Name = "Cynthia Stanwick"})
            result.Add(New Resource() With {.ID = "9", .Name = "Olivia Samuelson"})

            Return result
        End Function

        Private Shared Function CreateResourceAssignments() As List(Of ResourceAssignment)
            Dim result = New List(Of ResourceAssignment)()
            result.Add(New ResourceAssignment() With {.ID = "1", .TaskID = "1", .ResourceID = "1"})
            result.Add(New ResourceAssignment() With {.ID = "2", .TaskID = "2", .ResourceID = "2"})
            result.Add(New ResourceAssignment() With {.ID = "3", .TaskID = "3", .ResourceID = "3"})
            result.Add(New ResourceAssignment() With {.ID = "4", .TaskID = "4", .ResourceID = "4"})
            result.Add(New ResourceAssignment() With {.ID = "5", .TaskID = "5", .ResourceID = "5"})
            result.Add(New ResourceAssignment() With {.ID = "6", .TaskID = "6", .ResourceID = "6"})
            result.Add(New ResourceAssignment() With {.ID = "7", .TaskID = "7", .ResourceID = "7"})
            result.Add(New ResourceAssignment() With {.ID = "8", .TaskID = "8", .ResourceID = "8"})
            result.Add(New ResourceAssignment() With {.ID = "9", .TaskID = "9", .ResourceID = "9"})

            Return result

        End Function
    End Class
End Namespace
