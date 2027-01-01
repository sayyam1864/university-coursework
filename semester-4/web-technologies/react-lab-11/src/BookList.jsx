function BookList(){

    const books = ['Java', 'Web Technologies', 'Data Structures', 'Calculas']

    let k = books.map((i)=><li>{i}</li>);

    return(
        <>
            <ol>{k}</ol>
        </>
    );
}
export default BookList;