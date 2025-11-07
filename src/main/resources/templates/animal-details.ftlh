<!DOCTYPE html>

<head>
    <link rel="stylesheet" href="/css/details.css">
    <link rel="stylesheet" href="/css/titlebar.css">
</head>

<body>
    <div class="titlebar">
        <div class="titlediv">
            <a href="/">
                <button class="titlebutton">
                    Home
                </button>
            </a>
        </div>
        <div class="titlediv"> 
            <a href="/about">
                <button class="titlebutton">
                    About
                </button>
            </a>
        </div>
        <div class="titlediv"> 
            <a href="/apply">
                <button class="titlebutton">
                    Apply
                </button>
            </a>
        </div>
    </div>
    <div class="spacer"></div>
    <a href="/animals/update/${animal.animalID?c}" style="margin: 100px; font-size: 20px;">
        <button class="btn btn-primary" style="margin-left: 100px; margin-bottom: 10px ;background-color:royalblue; height: 40px; width: 100px; border-radius: 10px; font-size: 20px; float: left;">Update</button>
    </a>
    <a href="/animals/delete/${animal.animalID?c}" style="margin: 100px; font-size: 20px;">
        <button class="btn btn-primary" style="margin-left: 10px; margin-bottom: 50px ;background-color: red; height: 40px; width: 100px; border-radius: 10px; font-size: 20px; float: left;">Delete</button>
    </a>
    <div class="animaldiv" style="margin-top: 30px;">
        <div style="">
            <h1 style="width: 50%; margin-left: 20px; font-size: 60px;">
                ${animal.name}
            </h1>
            <li>
                ID: ${animal.animalID}
            </li>
            <li>
                Description: ${animal.description}
            </li>
            <li>
                Color: ${animal.color}
            </li>
            <li>
                Wingspan: ${animal.wingspan}in
            </li>
        </div>
        <div>
            
        </div>
    </div>
</body>