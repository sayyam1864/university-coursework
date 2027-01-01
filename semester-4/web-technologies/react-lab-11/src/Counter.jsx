import { useState } from "react";

function Counter(){

    const [count, setCount] = useState(0);

    const increament=()=>{
        if(count >= 0){
            setCount(count+1);
        }
    }

    const decreament=()=>{
        if(count > 0){
            setCount(count-1);
        }
    }

    return(
        <div>
            <h4>Count: {count}</h4>
            <button onClick={increament}>Increament</button>
            <button onClick={decreament}>Decreament</button>
        </div>
    );
}
export default Counter;