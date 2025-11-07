<!DOCTYPE html>
<head>
            <link rel="stylesheet" th:href="/css/style.css" />
    <link rel="stylesheet" href="/css/titlebar.css">
    <!-- <ul id="myList">
        <li>animal1</li>
        <li>animal2</li>
        <li>animal3</li>
        <li>animal4</li>
        <li>animal5</li>
        <li>animal6</li>
    </ul> -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"
          integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
            integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz"
            crossorigin="anonymous"></script>
    <script>
        function myFunction() {
            // Declare variables
            var input, filter, ul, li, a, i, txtValue;
            input = document.getElementById('searchInput');

            filter = input.value.toLowerCase();
            console.log(filter)
            ul = document.getElementById("myList");
            li = ul.getElementsByTagName('li');

            // Loop through all list items, and hide those who don't match the search query
            for (i = 0; i < li.length; i++) {
                a = li[i].textContent;
                txtValue = a.textContent;
                console.log(input, a)
                if (document.getElementById(a).textContent.toLowerCase().includes(filter)) {
                    document.getElementById(a).style.display = "";
                } else {
                    document.getElementById(a).style.display = "none";
                }
            }
        }
</script>
    </script>
</head>
<body style="background-color: #0f0f0f;">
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
        <div class="centerdiv">
            <form action="/animals/search/">
                <input type="text" name="name" id="searchInput" class="inputField" placeholder="Search...">
            </form>
        </div>
    </div>
    <div class="spacer">
        
    </div>
    <div class="container" id="animal1">
        <br>
        <br>
        <table class="table table-striped rounded-3 overflow-hidden">
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Description</th>
                <th>Color</th>
                <th>Wingspan</th>
            </tr>
            <#list animalList as animal>
            <tr>
                <td>
                    <a href="/animals/${animal.animalID?c}">${animal.animalID?c}</a>
                </td>
                <td>
                    ${animal.name} 
                </td>
                <td>
                    ${animal.description}
                </td>
                <td>
                    ${animal.color}
                </td>
                <td>
                    ${animal.wingspan}
                </td>
            </tr>
            </#list>
        </table>
    </div>
</body>