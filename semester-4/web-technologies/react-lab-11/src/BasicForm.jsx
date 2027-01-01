import { useState } from "react";

function BasicForm(){

    const [name, setName] = useState("");
    const [submitted, setSubmitted] = useState(false);

    const ChangeName=(e)=>{
        setName(e.target.value);
    }
    const show=(e)=>{
        e.preventDefault();
        setSubmitted(true);
    }


    return(
        <div>
            <form onSubmit={show}>
            <input type="text" placeholder="Enter name" onChange={ChangeName} value={name}/>
            <input type="submit" value="Submit"/>
            </form>
            {submitted && <p>{name}</p>}
        </div>
    );
}
export default BasicForm;