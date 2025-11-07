<!DOCTYPE html>
<head>
    <link rel="stylesheet" href="css/details.css">
    <link rel="stylesheet" href="css/titlebar.css">
</head>
<body>
    <div class="titlebar">
        <div class="titlediv">
            <a href="index.html">
                <button class="titlebutton">
                    Home
                </button>
            </a>
        </div>
        <div class="titlediv"> 
            <a href="details.html">
                <button class="titlebutton">
                    Details
                </button>
            </a>
        </div>
        <div class="titlediv"> 
            <a href="about.html">
                <button class="titlebutton">
                    About
                </button>
            </a>
        </div>
        <div class="titlediv"> 
            <a href="new-animal-form.html">
                <button class="titlebutton">
                    Apply
                </button>
            </a>
        </div>
    </div>
    <div class="spacer"></div>
    <div class="animaldiv">
        <h1>
            Add Animal
        </h1>
        <label>Name: </label>
        <input type="text">
        <br><br>
        <label>Image</label>
        <input type="file" width="100">
        <br><br>
        <label>Description</label>
        <br>
        <input type="text" style="min-width: 100%; margin-right: 5px;">
        <br><br>
        <input type="submit" onclick="window.open('new-animal-form.html', '_self')">
    </div>
</body>