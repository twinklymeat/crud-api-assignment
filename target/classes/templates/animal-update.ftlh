<!DOCTYPE html>
<head>
    <meta charset="UTF-16">
    <link rel="stylesheet" href="/css/details.css">
    <link rel="stylesheet" href="/css/titlebar.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"
          integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
            integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz"
            crossorigin="anonymous"></script>
</head>
<body style="background-color: #0f0f0f;">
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
    <div class="animaldiv">
        <h1>
            Add Animal
        </h1>
        <form id="new-animal" action="/animals" method="post" enctype="form-data">
            <input type="number" id="animalID" name="animalID" placeholder="ID" value="${animal.animalID?c}">
            <input type="text" id="name" name="name" placeholder="Name" value=${animal.name?c}>
            <input type="text" id="description" name="description" placeholder="Description" value=${animal.description?c}>
            <input type="text" id="color" name="color" placeholder="Color" value=${animal.color?c}>
            <input type="number" id="wingspan" name="wingspan" placeholder="Wingspan" value="${animal.wingspan?c}">
            <button type="submit" class="btn btn-primary"> Save </button>
        </form>
    </div>
</body>