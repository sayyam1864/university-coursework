import { useState } from "react";
import './Digital_Clock.css';
function Digital_Clock(){
    let time = new Date().toLocaleTimeString();
    const [value, setValue] = useState(time);

    const Update=()=>{
        let time = new Date().toLocaleTimeString();
        setValue(time);
    }

    setInterval(Update, 1000);

    return(
        <div className="div1">
            <h3>Time: {value}</h3>
        </div>
    );
}
export default Digital_Clock;