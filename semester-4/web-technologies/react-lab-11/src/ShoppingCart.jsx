function ShoppingCart(props){

    let a = props.items;
    let k = a.map((i)=>(
        <li key = {i.id}>
            Name: {i.Name}, Price: {i.price}
        </li>
    ));

    return(
        <ul>
            {k}
        </ul>
    );
}
export default ShoppingCart;