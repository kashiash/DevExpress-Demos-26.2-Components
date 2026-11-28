using System.Collections.Generic;

namespace DevExtreme.NETCore.Demos.Models.SampleData {
    public partial class SampleData {
        public static readonly IEnumerable<Movie> Movies = new[] {
            new Movie {
                ID = 1,
                Text = "His Girl Friday",
                Director = "Howard Hawks",
                Year = 1940,
                Image = "../../images/movies/HisGirlFriday.jpg",
                Duration = 92,
                Color = "#9FD89F"
            },
            new Movie {
                ID = 2,
                Text = "Royal Wedding",
                Director = "Stanley Donen",
                Year = 1951,
                Image = "../../images/movies/RoyalWedding.jpg",
                Duration = 93,
                Color = "#F1BBBC"
            },
            new Movie {
                ID = 3,
                Text = "A Star Is Born",
                Director = "William A. Wellman",
                Year = 1937,
                Image = "../../images/movies/AStarIsBorn.jpg",
                Duration = 111,
                Color = "#F9E2AE"
            },
            new Movie {
                ID = 4,
                Text = "The Screaming Skull",
                Director = "Alex Nicol",
                Year = 1958,
                Image = "../../images/movies/ScreamingSkull.jpg",
                Duration = 68,
                Color = "#EDBBE7"
            },
            new Movie {
                ID = 5,
                Text = "It's a Wonderful Life",
                Director = "Frank Capra",
                Year = 1946,
                Image = "../../images/movies/ItsAWonderfulLife.jpg",
                Duration = 130,
                Color = "#B4D6FA"
            },
            new Movie {
                ID = 6,
                Text = "City Lights",
                Director = "Charlie Chaplin",
                Year = 1931,
                Image = "../../images/movies/CityLights.jpg",
                Duration = 87,
                Color = "#C6B1DE"
            }
        };
    }
}
