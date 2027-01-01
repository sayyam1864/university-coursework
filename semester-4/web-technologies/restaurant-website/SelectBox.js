function fun(f1){
    str = "";
    i = f1.items.selectedIndex;
    sum = 0;
    
    str += f1.items[i].text + "\n";
    sum += parseInt(f1.items[i].value);

    document.getElementById("O").innerText = str;

}
function Bill(){
        document.getElementById('t').innerHTML = sum;
}