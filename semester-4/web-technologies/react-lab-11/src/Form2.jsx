import { useState } from "react";

function Form2(){

    const [name, setName] = useState("");
    const [pass, setPass] = useState("");
    const [submitted, setSubmitted] = useState(false);

    const ChangeName=(e)=>{
        setName(e.target.value);
    }

    const changePass=(e)=>{
        setPass(e.target.value);
    }

    const show=(e)=>{
        e.preventDefault();
        if(name == "Sayyam" && pass == "1234"){
            setSubmitted(true);
        }
        
    }


    return(
        <div>
            <form onSubmit={show}>
                <label htmlFor="1"></label>
                <input id = "1" type="text" placeholder="Enter name" onChange={ChangeName} value={name}/><br/><br/>
                <label htmlFor="2">Pass: </label>
                <input id = "2" type="text" placeholder="Enter password" onChange={changePass} value={pass}/><br/><br/>
                <input type="submit" value="Submit"/>
            </form>
            {submitted && <p>{name}, {pass}</p>}
        </div>
    );
}
export default Form2;