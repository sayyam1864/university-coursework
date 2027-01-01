function fun(f1){
    let n = f1.elements.length-1;
    let sum = 0;

    for(i = 0; i<n; i++){
        if(f1.elements[i].checked == true){
            sum += parseInt(f1.elements[i].value);
        }
    }
    document.getElementById('Total').textContent = sum;
}