import React, { useEffect } from 'react'

const abc = () => {
    fetch('https://api.themoviedb.org/3/discover/movie?api_key=YOUR_API_KEY')
    .then(response=>response.json())
    .then(data => console.log(data))
}

useEffect(()=>{
    abc();
},[])

const Movies = () => {
  return (
    <div>Movies</div>
  )
}

export default Movies