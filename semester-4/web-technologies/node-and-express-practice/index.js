var fs = require('fs');

// For Syncronous FS module

// fs.writeFileSync('data.txt', 'Hello');

// var data = fs.readFileSync('data.txt', 'utf-8')

// console.log(data)

// fs.renameSync('data.txt', 'text.txt')

// var data1 = fs.readFileSync('text.txt', 'utf-8')

// console.log(data1)

// fs.appendFileSync('text.txt', ' Hi Sayyam')

// var data2 = fs.readFileSync('text.txt', 'utf-8')

// console.log(data2)

// fs.unlinkSync('text.txt')



//For Asyncronous FS modules

fs.writeFile('Text.txt','Hello', (err) =>{
    if(err) console.log(err);

    console.log("File has been created")
})

fs.readFile('Text.txt', 'utf-8', (err, data) =>{
    if(err) console.log(err);

    console.log(data)
})

fs.appendFile('Text.txt', ", Sayyam How are you?" , (err)=>{
    if(err) console.log(err);
})

// fs.rename('Text.txt', 'data.txt', (err)=>{
//     if(err) console.log(err);

//     console.log("File has been renamed successfully.");
// })

// fs.readFile('data.txt', 'utf-8', (err, data) =>{
//     if(err) console.log(err);
    
//     console.log(data);
// })

fs.cp('Text.txt', 'data2.txt', (err)=>{
    if(err) console.log(err);

    console.log("File has been copied successfully.");
})

fs.readFile('data2.txt', 'utf-8', (err, data) =>{
    if(err) console.log(err);
    
    console.log(data);
})

// fs.unlink('data.txt', (err)=>{
//     if(err) console.log(err);

//     console.log("File has been deleted successfully.");
// });