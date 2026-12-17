## Discussion
Lab Act 1**************

There are things that I added in complience with the 3 enchancement:
enhancement 1: the image properties are already set so going to the screen.dart file
i was just able to add the path and file name of the picture I downloaded and inserted
in the assets/image folder. I tested also if it was going to show the fall back by not 
making it null and just doing immageAsset: ""
enchancment 2: i add the file and created an instance called iconavatar. i used it to 
store an image. in the widget, i made sure to still incorporate the fallback of grey 
profile icon by using this line: backgroundImage: iconavatar != null ? Assetimage(iconavatar) : null
which is basically an if/else function in one line.
enhancement 3: i changed it so by changing the icon of the thumbs up if it is liked to fill in color
as well as in the text and it can be pressed again to revert the like. i added another instance called isliked and isactive 
like in enchanvement 2.

Lab Act 2****************

Discussion question: Discuss how you manage to do the posts and the notification efficiently. Also, how you have accomplished the enhancement states the challenges and how you address them.

-I used list view builder and separator for the notification to build the rows automatically. I added a marketplace page for the bottom navigator enhancement. I named it whisper and made the constraint for the color into royal purple.
