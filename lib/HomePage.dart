import 'package:flutter/material.dart';
import 'post_model.dart';
class UserData {
  final String name;
  final String imagePath;

  UserData({required this.name, required this.imagePath});
}

// Create a list of different users
final List<UserData> users = [
  UserData(name: "Your story", imagePath: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRdPaGYTG76ULo5J0KjD9Vpl2mOVmGxuyShuA&s"),
  UserData(name: "fatima_shah", imagePath: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR-dY2lbLCTjiLUCsxZLADVKMCa5thHuEGQNw&s"),
  UserData(name: "husna_yt", imagePath: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTFOCgMY3ewc10ozPGhjkBOY4jmQ5l9YIyCMQ&s"),
   UserData(name: "ali_hayat", imagePath:"https://cdn.pixabay.com/photo/2019/03/05/05/45/man-4035612_1280.jpg"),
    UserData(name: "travel_bug", imagePath: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS7EL-BcHHxlEGgvsBY_hT60vblwL3mbYDyuA&s"),
     UserData(name: "saim_buksh", imagePath: "https://cdn.pixabay.com/photo/2020/01/29/06/39/boy-4801688_1280.jpg"),
       UserData(name: "anaya_khan", imagePath: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ4hANs-shBOvZtOvyowSqfYWmFQuKT3UIF4g&s"),
        UserData(name: "mariyum", imagePath: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTKCQHkZ2lPJPwcDS6tFNG1qn32LhNUBrn4PA&s"),
         UserData(name: "mahira12", imagePath: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRF6BOCcjnXAuXlULrsigtRAW6W-00PbwLaXw&s"),
         UserData(name: "sanam_23", imagePath: "https://cdn.pixabay.com/photo/2021/09/10/04/24/sunset-6612075_1280.jpg"),
         UserData(name: "gazal", imagePath: "https://cdn.pixabay.com/photo/2025/11/19/14/51/botanical-9965645_1280.jpg"),
         UserData(name: "ahmed_oi", imagePath: "https://cdn.pixabay.com/photo/2020/02/26/20/28/photographer-4882729_1280.jpg"),
         UserData(name: "faryal", imagePath: "https://cdn.pixabay.com/photo/2019/12/04/13/12/hair-4672684_1280.jpg"),
  // Add as many as you want here...
];

class HomePage extends StatelessWidget {
 HomePage({super.key});
 @override
 Widget build(BuildContext ){

  final List<PostModel> posts = [
    PostModel(
      username: 'haleema_haider',
      location: 'Karachi, Pakistan',
      mediaUrl: 'https://cdn.pixabay.com/photo/2018/01/31/09/57/coffee-3120750_1280.jpg',
      isVideo: false,
      profileImage:"https://cdn.pixabay.com/photo/2024/03/28/22/39/ai-generated-8661807_1280.png",
      caption: "Warm cup, quiet thoughts, and a reminder that not everything needs to be rushed",
      Likes: 2777,
    ),
    PostModel(
      username: 'fatima22',
      location: 'Suggested for you',
      mediaUrl: 'https://cdn.pixabay.com/photo/2018/08/01/17/15/city-3577655_1280.jpg',
      isVideo: false,
      profileImage:"data:image/jpeg;base64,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",
      caption: "Sometimes getting lost is the best way to feel found.",
      Likes: 565,
    ),
    PostModel(
      username: 'ghaziyan_gk',
      location: 'Lahore, Pakistan',
      mediaUrl: 'https://cdn.pixabay.com/photo/2021/08/04/13/06/software-developer-6521720_1280.jpg',
      isVideo: false,
      profileImage:"https://cdn.pixabay.com/photo/2022/12/07/02/58/ai-generated-7640108_1280.jpg",
      caption: "Every bug fixed, every late night, every coffee-fueled session is a step toward a bigger vision.",
      Likes: 46,    ),
    PostModel(
      username: 'namal_haider',
      location: 'Karachi, Pakistan',
      mediaUrl: 'https://cdn.pixabay.com/photo/2016/07/11/01/44/apple-keyboard-1508929_1280.jpg',
      isVideo: false,
      profileImage:"data:image/jpeg;base64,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",
      caption: "Long hours, quiet sacrifices, and a vision that refuses to let me rest.",
      Likes: 246767,
    ),
    PostModel(
      username: 'Software_House',
      location: 'Suggested for you',
      mediaUrl: 'https://cdn.pixabay.com/photo/2017/08/04/03/09/we-are-hiring-2578901_1280.jpg',
      isVideo: false,
      profileImage:"data:image/png;base64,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",
      caption: "We’re looking for a Flutter Developer who loves clean code and bold ideas.",
      Likes: 2466,
    ),
    PostModel(
      username: 'fariha_idrees',
      location: 'Lahore, Pakikstan',
      mediaUrl: 'https://cdn.pixabay.com/photo/2019/05/04/15/24/woman-4178302_1280.jpg',
      isVideo: true, 
      profileImage:"data:image/jpeg;base64,/9j/4AAQSkZJRgABAQAAAQABAAD/2wCEAAkGBxMSEhUSEhMVFhUVFRcXFRcVGBUVFxUVFRYXFhUVFRgYHSggGBolHRUVITEhJSkrLi4uFx8zODMtNygtLisBCgoKDg0OFxAQGy0lHyUtKy0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLf/AABEIAQMAwgMBIgACEQEDEQH/xAAbAAACAwEBAQAAAAAAAAAAAAACAwABBAUGB//EAEAQAAEDAQQHBgMHAgYCAwAAAAEAAhEDBBIhMUFRYXGBkbEFEyKhwfAGUtEUMkJicpKiguEHM7LC0vFTkxUjQ//EABkBAAMBAQEAAAAAAAAAAAAAAAABAgMEBf/EACcRAAICAgICAQQCAwAAAAAAAAABAhEDEiExE1FBBCJh8ZHwcYHR/9oADAMBAAIRAxEAPwDngKwEUKwF6p5pQCuEUKwEgKhXCKFcIHYMKwEQaiDUgADUQCMNRBqQCw1FdRhqIBAABqsBHdV3UABCuEd1WGoAC6ruo7qu6ixi7ql1MuKBqBC7ql1NDFRagQu6pdTLiu4gYq6onXFEBRyQEQCKEQaqEBCsBHdVwgAAEYCsNTWUSdBSbGLARAJrbO75TyTPsb4m6UnJD1ZnARJ/2Kp8p5JbqZGYI3pKSYNNAgK1YCIBOxFAIgFYCINSsZQaiDVcK4RYwYVwiAVosAIUhEoixUCrhXCuEWAMKQiURYwYURKIsDktCMBWGogFRBUKXUwBXCLAXCbSqubkYQwrhJ8jTo3UO1HjODvC2s7Z+ZoO4/VcQBXCzeGD+DRZpI7r+3Wkz3eWWMdFmqdptP4OZkLmgK7qlYoIflkw6jgcgBuQwrARALQggCIBQBEAkBQCKFcIgEWMGFITA1XdSsKFQpCbdVXUWAuFEyFIRYC1ITLqkJ2AEKI4VpWByriINTzS9yCqDFdkCoVhqeGKXUWAkMRXE26oAiwFXFdxOuq7qVjSEQja2V1bJ3BADwQdZB9D6Lr0aND8LmHfcd9Cueedx+GbwwqXyeeodnPdkPMI6vZlRmYjiF6KpaWM+4xpP5TB4gEgLiW2uXukYTomVMMk5P8ABU8cIoxCidnMIu4dqPVE+lG/3qW2w2i5+IgahjzBkLWUmlaMopN0zPSsTiMI4rRT7NOZMa5Wmp2o4fdIO8e5QVO1HkQQ3l9FjeRmtY0ZqtnYMqgO6fos8IlS1TrszfJUKoRKk7JKhSFcKk7AkKoRKkrAqFFFEbBRmayRIxGxEWwujR7SDcqVMHj0lJq2kudeIbnMAADcojKfyhyUF0xlm7HrPANyBtMI7Z2aGDGo2dQM8Fds7QfVABgNGTWyBxxxWQBKCydyZU5Y+ooqz2Zz3XWiT9F06HY5c0l91upwc0Y7dBXOhWKc6Fctn06Jg0u1YupSgkYYbj0Q3FpbQccA0ncCVTqRGYI3qtiWmIuqXU26ruosVC7qJhIyMIrqsNSsYKiKFErGCiUhGApbKSBhUQmQqKjYvUXCl1HCoo2DUG6qhEqRsGpUKQoojYNSlFapLcNQAxGGJwYjDVe5lqIDEynSBzdHAnonZ6uQV3d3IdUnMaQVWlSueF0u1Q4DzUoWxzBDQ0YyTAJO+feKEUkwWR/ynyUNxSqT/ktbN2l/AL7XUMi8ROcQ2d92EgMQvtIbF5r2j8RLT4f1DPktJj8Ja/L7pEkQMh7KXlguEV4pvliO7V3U01GzE/xcOoUNZmRIx0FVv6J0fyKuqhjkmHtCkTHeM1YEDZuRdy1wkBpB1CUt2VohJaqLEruKjb10yTkDIHMnLYlOr1KY8VOdrfu7YzhT5CljNV1SEuhVqOypjffZA9VrdS246Y+qh5V0X4muRQClxMFM6lC0qHkRagxRYgLU8oSElkHoJhVdTSELkeQNAIVQmQqLTqPJHkQtGLURXTqKiPIvYaMabRTGZ5uaPREyoDlB3LjV6zKmZjdeyWd9lZPgqGDrlaqvyZuDZ6Ye8RmdGaM08JJAG/6LyT7KW4hwO4geRSwxx08ynrfTDWu0eprVRdMOx/LBI3yuQ3td9J3ibOqXO5rm92da0U3vyDzjni4c0NKuSopro6tm7fLhD6ZI1tJjiCFvq2a8GkUmEHESbp8wuA+gSP8AMYeMuH7gE9lortADHOI/KA4DRqWL7+1mmvHKO6+zm6LsNnMRMHVqKxu7GY6S8gnRdaG8ICVY6ld33iI/O2D0HVdQVTIkiIxgHlGSxc9X2WotowU+yKYMBg/VeJPIhaRYmAaRtb4OiZUqjQlmruRsnyTb6Dp0w0QXOdvOI5BY6vZtM6X7RfOO9ONXVG3D3CnfDUOaW1DpiLLYGU3XmzO0kjritRaTjHIJXe7hxnomNeI0fx9VnLLXJpHG5Fgb+TvooXnKZ5lUD+nj/ZMo44GR+kk+Rhc8/qUuzZYGLBRG7qd+4f8AFN7jYeYPOFoFnGlo8z/vCh/UIfjMzKm18/qbHml1KxGn+U9FpqsDfkPpyKxVnarvCfVQsysvR0R9WfxVOvqlGoR+Jw3ygqVNqQ563jkRnKDNf2o+y36KLF3iiq4k1I5IplEGFbTQCoUV63Jw7RMgpnUr7k6ls7gK+4Gvqk1IalH0Yvsx1FELMdRWk0dvVU1n5uqlqXstSh6FNsx2+a0tv/OeMnqENz83mUw0Dr81lKMn8o1U4L4YQdU+fr9EYqVIz/j/AGQCzHWeaL7G7WeaycH7Ropw9MMVnaf9J9CED6jtAH7XLldvdpUbI29WqEE/daIc524euS8lU/xCp4xRqbJc0TvgGPNLwyfQ/Lj+Ue8fUfoA/kll9TQByd6rzvw98TUbWbmLKkYNcQQ6M7rtO7ArvGjt6fVJ4p/gayYiVGVHZn/X6IPs7tL3z/WfRWKe33zRGn+ZZuGU1jPCAylUGTjyf9F0LI5w+9J3XhzkLCGn50xn6xzK482LLJdHTjnh9norOXPwaHDDIueZ5FbqtKsxuUA6S0u/3EjkvM0a8fjbzd9FvtVc3GzWaQRMS7DyXmPH9RF1X+P7+hyjjk1UlX+xlottSMXHVg3DouXVr790QfNKr4/ibyPqudVZ+YLrw4MvyhvxR6ZsfahplZ3WwbeRWOpTGtvmkupD8vn9F2xwy9HPKcPZ0ftg1nkVS5fc/p/l9Fa08LI3h7R6NwVALgdmWpte+W1KsU3lhveEOLcyIIwXSogDKSf1OOO6V7KieNZvjcr0LIy0OmLjt+EcMUzvH6vfEhLUewxx2IWgjMDg4H0zWTtLtIUKfeVA6JAhoEyZ0Ts1ptgtHesbUALQQTBzEEjHkk0uildWPLjoHnHoibXfAlgG58/7QoT7lLrWxjC0OwvGBnidSlxRWzNLKzvlb+4n0S+0+0+4pPqvAIY0nA5xkB5JjXbPP6rw3+J3a91jbMPxQ9+OQBwGA0ka9ClwXopSfs8D2z2lUtNV1aqZc48ANDRqAWFEUKoQyz1nMcHNJDmkEEZgjEFfbOw7eLRQp1cJc3xDDBwwcOYK+IBfSP8ADK3TTqUScnBzdxEHzHmomXHk9oGbvJFc3Kxx8kV/b71rGTZcUjP3gyxH9LvomA/m6pwOCjAZ047/AEK55yOiMRbWE6enqV0LbRN1kmIbrH1Wdk5E6tLh5LfbHYDHLWSd2YXDllc4m8VSOTUobQeX1WCrQ2hdSs45YftcPRYartcfy+i6cTkZzSMbqO73xQGzjV1Tn1W6Y4k9CEILdAHmPRdKbMGkJNAeyonE7FFWzJpHC+Entip4sZGAOEHTGvCF6RpM54bDC+P2C3mmZY57Tph0TsIhdiyfF1oYA1zmPEjFzYdE62kDjC7ouuDklG3Z9KbVBn30R3xoMbsyvIdk/EL6pfeuiD4bsOkcSDO2MV3qFYa2x+URjpB/7VkSi48M1W6zNrNuOmJkxA2J1ka1jWtbgBgMDpSbxOY5H+6IE54xvGfPek0NM1h+3/uUXeap4dMlmD+MbjGvCEy/s6n0U0VZxLV25Uo24UnS6i+lJEeKm9ocZEfhIAmdJGOv5n8Qdpm01n1cYJ8M4w0ZBe5+PagZRLwIe+GTpunMcRK+ZqWUiKlUqJDJK9l8BNguqY4OaOBBDuoPBeNC9x8DWhoY5hzc5sbRJBPVKRcT6GHaQJViocy0c8fMBLbVGo8v7q7+0jj5rNxBMPvBpYcdvsqhWaD91w3OhAahOTxhoET1Rd+7U47h1meqwlC/2bxlX6NFmrtvD/M1zeJjmfRbrRWaWjF51FxYRwz1+S5bLQ46G7nA6dgBT6z6hHhYwHHGHSCdgu7Fx5MX3L/p0RlaKqO38Asrzsd096VXeVgIc1pI+UubyDieqTUqumSwc2+i2hjIlMj3fqG5LcRpLuY9CidVPynfBGH9Mqu9ETjwvLZRZi2iv3eairvhr8goq1ZOyPjZojQ7mrFEa0LKia2mSccF2Uc5THFp8DiNuRjYQvRdlfFJb4asxAAc0Au3kuOPPQuKKA0omU9iaTQPk9xZ+3aVQgMeSYwhpvftgnStla1vA8BY0nLvWxO4AhfOg3TGOtA5s5+aqydT6zQtZP3mBvAmZ0yBA4rSK3KJmdK+Q0qzmfcc5v6XFo8iu38O9pVnVLr6ji26TBJdOQGJ3oSt0J8Kzv8Axez7TRNNuYIcCdYnqCV82tVB9M3XiD7yX0pxwXOttjbUEOAO9azwprgzhka7Pn6uV6at8PM0SOKWz4fbplY+ORtujzzBJjXkuv2VYrQHeEXdrsQN0afouzZuyWN/COS69NsCFccPsl5a6O/YbQCwAuJcAJJEkmMT4QcJWlgJxaW7MXc/YXnaFQg5rq0LXUIvXBmcgcwSPTNZ5IV0VCV9nQBfpDY4nzMe9CEPIP3SdoujoVhHaLwf8oxrDwOpk8k1naBd+BwGsumN8adiwcJejZSXs139MgbnepmE2pVAEBzZMYRAO8uBkY6FhbbW5gMkZzAO8mDv0o3drAYFmemnOO0hrIJ9ysZwk2qRrGap8jPtThqjiOGhKNoOkDnOO6THNB/8kw5X8JH3T7yQmuw5h37OucDSrUF6Icn7CNUHENqcBHmcFxLdabYHHu2UCAcL8l0bcoK6xe12U+QHPMLKKdTGWAgnw4ukDUcTPBXFIhtmNvaNt02en/7I8owUW02N3sO/5KJ1EVs+XWcXd5Te9OtIdRLc4g6QcFYctSBheTmSra5La7Z1RY54eadgMa4jLqqvIbypFiD733K6Pw7VmsR+R0c2rjvldL4WE2j+h3UJwf3IUumezZr5IS5Aa+GGWQOvWhAXbZyhGEBhQhCUig2pgxG4xzyStCHvoInTh73FS2NIoVMY0x6onfF1BjzTdTf4SWucILSQSHQ0EQJG1Zqhh+4rzXbtMC0VMMyHfvaHHDeSubIbwPoVj7eoVALlamCcg6A/ZhPiOyNS3Oqzn4tpBHXJfHqrdS3s7dtTAB3hECB4WEwNZIk7ysWjRH1TDD7o1SHO6ARp0cFdadDqWOON5g4QIjDMFfNLF8W2phkuFRvyvm7vFwhetsHxnZ3g3m906CSHC+3+lw8TjsMLKSa6NYuLOsK7su+pfpa5zhhkACSQuf2hYDUqMfeMsP8A+fhJxnENdJ37U2n2zTqgxUa8ai5oxkTDTmcQcMkh9sbMFrthEuE/xnLRgtI0RKxtazvHiDj/AFhr4nUTBHNU41BkaZOnF9OdxN5XQrXpN4gjSW48RBjfMpoe7I6PlLs+AKokHv3/ACD94/4qJgedTuLh9VaOPQj5bdmJ0JrGBMqU2jCb3lCG8NGCYgrgGjlH1VinOXveqnT1Rd9GQ6e/NAC6jI9hKnQtETjz9ylPpxnHMIAAvOQXS7BwNQjAw0cJJ9AuaCB7yXW+HKUvdhgADs0wPeoq4cyRM+jvtOWwdUTSqDCrcwrspnO6I5CSmNQucihJhMAunh78lntQ8I3rVZRN4bOiB9KWbis5FoxVnh3iHHeM/rxXF+KGY0qmtpbO1h+jm8lutNVzad5oGDyHTOEz/wAVgtlp71rWuAF0kjaTAJy2LnmzeKOKJRBk6Vq+zbROqVO5AzujiekLMozERrU4lE4AaY80m8gCy3aCtVLtKszKq8f1HHeCcVnA1KXUhnWpfEtoEy4O/XJg7McE2l8U1m4XKJ3sM8wVwy1SEAemHxef/AP/AGVFF5q+VadiN5bOR6c0p4xwnkVobT1yRpGU7lTmjUYJyxVUIRhr97kzujmcNU4cgFV6Pwj3tKE1i4zOOsx1SAjnxI9PeCQ52xUagnMpZfxCAGh4JxXqvhlg7mdLnunhgPLqvIGnOldv4ctvdS04tcZx0HDHotcLSlyRlVxPSOqwmNqAoRVa8ZpFR5xhdnRzVZpJSKhQMfGCYTKluykqJY6l1wK7D6AAJ18gF5+0V2MEuMeZ4JVXtBzwACQ3LngFFlE7dqhrXxFxw1DFweCwjbF8HZK8/TMjGPILR2taP/qpsMnxOjcAI/1ELj31yTVNnRF2jdaKeGrVvCxOBj36KTgqJUjFOchRVECAGMfCdKzBMa+EANhRDeVXkhlwFasOGvqomI3OtQOEdUt9UbNkZrLOxKqPVCGuqpBJJVMYXLXTAGeG7NIYhlLSeSZEaE5pbq4qnOCBADD3K1Wd/hI2zwhIBzyRscBpzwVQdMUlaGCqRkSNydR7Qe0zeJHD1WVVsK2ZkmdQdq5+HzCVU7Ue7IwNn1WANgog5CsDTenMzK1WV0ENn3isbDCY12M8OatEsydqPxYNTSeZ/ssQK028hziRkBA4eyspYRoXLJ22zoiqRcqyUAWplnEeIlTYzI4oWtnJb2NYMQ0nUbs9VL86BslAGcWJ+oKjZ3fKVtp2gtCP7ROlAWYBQd8pTW2VxzLRxnotF5ETKKFZl+yj5/4n6qLRdPuFEUFmSpTOz3pVNo6ynt3TOWenTghkt0DHeqAsNOocUX2Y5meqX3mwcR9ckRtRnHFFANZQjNTw6YS+9nUOJSydx6JAMdUbo+kJT3zoUlAUAEK3vWj7xZyEIarU2iXFGoOCMVNiyAFSTrT8gtDcHoK1okXRxWYMlWZGWClzfQ1GnYwNOGCl6P7hFSx0CeSK7BjLosyyiRPvoiqV3aFcEHIzBy1aeqHDQcUDM76p0ygvLX3exKfTG7ggQslREWaj1VEEZoAJtXWtDXrGE2mUxNGm+okQoixUXfM5nP1Uccfe1RRWBDp3oXZc/RRRAABG4ZKKJAi3t98lKwjy6SookMQUdESQDrA81aiAAfmeKpRRADaWSOoMFFEgAdmDsRmocpUUQCCeUAzCpRNDZetFZnknEqKJS6CPYb2DUjyEaFFFPwV8ijSEAxr6pRbluUUQiWGooomI/9k=",
      caption: "I let my hands speak what my mind couldn’t explain, and this is where it led me.",
      Likes: 24,
    ),
    PostModel(
      username: 'sara.ak',
      location: 'Karachi, Pakistan',
      mediaUrl: 'https://cdn.pixabay.com/photo/2020/01/05/20/02/chanel-4743979_1280.jpg',
      isVideo: false,
      profileImage:"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQA-t0pv6VpoXXd9vg11AAFiRYXhIiQNQrFDQ&s",
      caption: "A little color, a little glow, and a lot of confidence.",
      Likes: 244,
    ),
  ];

 
    return Scaffold(
      appBar: appBar(),
      body: ListView.builder(
        itemCount: posts.length+1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return storiesSection();
          } else {
            final post = posts[index - 1];
            return postWidget(post);
          }
        }
      ),
    );
  }

  AppBar appBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      title: const Text(
        'Instagram',
        style: TextStyle(
          fontSize: 26,
          fontFamily: 'Billabong',
          color: Colors.black,
        ),
      ),
      actions: const [
        Icon(Icons.camera_alt, color: Colors.black),
        SizedBox(width: 16),
        Icon(Icons.send, color: Colors.black),
        SizedBox(width: 12),
      ],
    );
  }


Widget storiesSection() {
    return SizedBox(
      height: 120,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: users.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              children: [
                // 1. The Outer Container (The Gradient Ring)
                Container(
                  padding: const EdgeInsets.all(3),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [Colors.yellow, Colors.red, Colors.purple],
                      begin: Alignment.bottomLeft,
                      end: Alignment.topRight,
                    ),
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: CircleAvatar(
                      radius: 32,
                      // This pulls the specific image from your list
                      backgroundImage: users[index].imagePath.startsWith('http')
                          ? NetworkImage(users[index].imagePath)
                          : AssetImage(users[index].imagePath) as ImageProvider,
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                // 2. The Text (This pulls the specific name from your list)
                Text(
                  users[index].name,
                  style: const TextStyle(fontSize: 12),
                ),
              ],
            ),
          );
        },
      ),
    );
  }









 
   
   

  Widget postWidget(PostModel post) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// HEADER
        ListTile(
          leading: CircleAvatar(
            backgroundImage: NetworkImage(post.profileImage),
          ),
          title: Text(post.username),
          subtitle: Text(post.location),
          trailing: const Icon(Icons.more_vert),
        ),

        /// MEDIA (IMAGE OR VIDEO)
        Stack(
          alignment: Alignment.center,
          children: [
            Image.network(
              post.mediaUrl,
              width: double.infinity,
              height: 500,
              fit: BoxFit.cover,
            ),

            /// ▶ Play icon only if video
            if (post.isVideo)
              const Icon(Icons.play_circle_fill, color: Colors.white, size: 64),
          ],
        ),



        if (!post.isVideo)
          Padding(
            padding:  EdgeInsets.only(top: 6),
            child: Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Icon(Icons.circle, size: 8, color: Colors.blue),
                  SizedBox(width: 4),
                  Icon(Icons.circle, size: 8, color: Colors.grey),
                  SizedBox(width: 4),
                  Icon(Icons.circle, size: 8, color: Colors.grey),
                ],
              ),
            ),
          ),

        /// ACTION BUTTONS
        Padding(
          padding: EdgeInsets.all(8.0),
          child: Row(
            children:  [
              Icon(Icons.favorite_border),
              SizedBox(width: 16),
              Icon(Icons.comment),
              SizedBox(width: 16),
              Icon(Icons.send),
              Spacer(),
              Icon(Icons.bookmark_border),
            ],
          ),
        ),

        /// LIKES + CAPTION
         Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            'Liked by ${post.username} and ${post.Likes} others',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),

        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child:RichText(
    text: TextSpan(
      style: TextStyle(color: Colors.black),
      children: [
        TextSpan(text: post.username, style: TextStyle(fontWeight: FontWeight.bold)),
        TextSpan(text: " ${post.caption}"),
      ],
    ),
  ),
          
        ),

        const SizedBox(height: 20),
      ],
    );
  }
}
