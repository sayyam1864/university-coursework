var express = require('express')
var path = require('path');
var app = express()

var public = path.join(__dirname,'public');
app.use(express.static(public));

//OR

// app.get('/', (req,res)=>{
//     res.sendFile(path.join(__dirname,'./public/index.html'))
// })

app.get('/welcome', (req, res) =>{
    res.send(`
        <h1 style=color:blue>Welcome Avenger</h1>
        <a href='/'>Go to Index Page</a>
        `)
})

app.get('/search', (req, res) =>{
    console.log('User send data ' + req.query.age)
    res.send(`
        <h2>Search Results...${req.query.name}</h2>
        <a href='/'>Go to Index Page</a>
        `)
})

app.get('/help', (req, res) =>{
    res.send(`
        <h1 style=color:Yellow>Avengers help us</h1>
        <a href='/'>Go to Index Page</a>
        `)
    
})

app.get('/about', (req, res) =>{
    res.send(`
        <h1 style=color:red>Avengers Assemble</h1>
        <a href='/'>Go to Index Page</a>
        `)
})

app.get('/*', (req, res) =>{
    res.send('Avengenrs not found')
})

app.listen(3000, ()=>{
    console.log("Server is running at localhost:3000");
})