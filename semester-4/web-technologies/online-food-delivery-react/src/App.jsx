import React from 'react'
import Navbar from './Components/Navbar/Navbar'

import PlaceOrder from './Pages/PlaceOrder/PlaceOrder'
import { Route, Routes } from 'react-router-dom'
import Home from './Pages/Home/Home'
import Cart from './Pages/Cart/Cart'
import Footer from './Components/Footer/Footer'
import SubmissionForm from './Pages/SubmissionForm/SubmissionForm'
const App = () => {
  return (
    <>
    <div className='app'>
      <Navbar/>
      <Routes>
        <Route path='/' element={<Home/>} />
        <Route path='/cart' element= {<Cart/>} />
        <Route path='/order' element={<PlaceOrder/>} />
        <Route path='/submission-form' element={<SubmissionForm />} />
      </Routes>
    </div>
    <Footer/>
    </>
  )
}

export default App