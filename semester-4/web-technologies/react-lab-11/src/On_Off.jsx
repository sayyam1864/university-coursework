import { useState } from "react";
import './On_Off.css'
function On_Off(){

    const [str, setStr] = useState("ON");

    const Update=()=>{
        if(str == "ON"){
            setStr("OFF");
        }
        else if(str == "OFF"){
            setStr("ON");
        }
    }
    return(
        <div className="div2">
            <h3>State:</h3>
            <button onClick={Update}>{str}</button>
        </div>
    );
}
export default On_Off;