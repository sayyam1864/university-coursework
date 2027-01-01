function Student(){

    const books=[
        {id:1, name:"Muhammad Umar", marks:99},
        {id:2, name:"Adil Khan", marks:50},
        {id:3, name:"Zubair", marks:83},
        {id:4, name:"Amad", marks:69},
        {id:5, name:"Ebad", marks:63}
    ]

    let a = books.map((i) => (
        <div key={i.id}>
            Name: {i.name}, Marks: {i.marks}
        </div>
    ));
    
    let k = books
        .filter((i) => i.marks < 70)
        .map((i) => (
            <div key={i.id}>
                Student with marks less than 70: {i.name} ({i.marks})
            </div>
        ))

    return(
        <>
            <h3>All Students data:</h3>
            {a}
            <h3>Students data having marks less than 70</h3>
            {k}
        </>
    );
}
export default Student;