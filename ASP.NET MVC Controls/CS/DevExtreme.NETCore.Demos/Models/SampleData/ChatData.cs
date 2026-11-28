using DevExtreme.NETCore.Demos.Models.Chat;
using System;
using System.Collections.Generic;

namespace DevExtreme.NETCore.Demos.Models.SampleData {
    public partial class SampleData {
        private static readonly DateTime todayDate = DateTime.Now.Date;
        private static DateTime GetTimestamp(DateTime date, int offsetMinutes = 0) {
            DateTime adjustedDate = date.AddMinutes(offsetMinutes);
            return adjustedDate;
        }

        public static ChatUser CurrentUser = new ChatUser {
            Id = "c94c0e76-fb49-4b9b-8f07-9f93ed93b4f3",
            Name = "John Doe"
        };

        public static ChatUser SupportAgent = new ChatUser {
            Id = "d16d1a4c-5c67-4e20-b70e-2991c22747c3",
            Name = "Support Agent",
            AvatarUrl = "../../images/petersmith.png"
        };

        public static readonly IEnumerable<Message> Messages = new[] {
            new Message {
                Timestamp = GetTimestamp(todayDate, -9),
                Author = SupportAgent,
                Text = "Hello, John!\nHow can I assist you today?",
            },
            new Message {
                Timestamp = GetTimestamp(todayDate, -7),
                Author = CurrentUser,
                Text = "Hi, I'm having trouble accessing my account.",
            },
            new Message {
                Timestamp = GetTimestamp(todayDate, -7),
                Author = CurrentUser,
                Text = "It says my password is incorrect."
            },
            new Message {
                Timestamp = GetTimestamp(todayDate, -7),
                Author = SupportAgent,
                Text = "I can help you with that. Can you please confirm your UserID for security purposes?"
            },
            new Message {
                Timestamp = GetTimestamp(todayDate, 1),
                Author = CurrentUser,
                Text = "john.doe1357"
            },
            new Message {
                Timestamp = GetTimestamp(todayDate, 1),
                Author = SupportAgent,
                Text = "✅ Instructions to restore access have been sent to the email address associated with your account."
            }
        };

        public static readonly IEnumerable<Message> MessagesWithAttachments = new[] {
            new Message {
                Timestamp = GetTimestamp(todayDate, -7),
                Author = CurrentUser,
                Text = "Hi! I'm having trouble accessing my account.\nThe website says my password is incorrect. I'm sending a few screenshots so you can see where I get the error.",
                Attachments = new[] {
                    new MessageAttachment {
                        Name = "Pic1.png",
                        Size = 5842,
                        Url = "../../images/Chat/Pic1.png",
                    },
                    new MessageAttachment {
                        Name = "Pic2.png",
                        Size = 6083,
                        Url = "../../images/Chat/Pic2.png",
                    },
                    new MessageAttachment {
                        Name = "Pic3.png",
                        Size = 6180,
                        Url = "../../images/Chat/Pic3.png",
                    }
                },
            },
            new Message {
                Timestamp = GetTimestamp(todayDate, -7),
                Author = SupportAgent,
                Text = "Hello! Thanks for including screenshots. To restore access, please follow instructions in the attached file.\nLet me know if you need anything else.",
                Attachments = new[] {
                    new MessageAttachment {
                        Name = "Instructions.png",
                        Size = 5499,
                        Url = "../../images/Chat/Instructions.png",
                    }
                },
            }
        };
    }
}
