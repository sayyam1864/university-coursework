import React, { useContext, useState } from 'react'
import { assets} from '../../assets/assets'
import './Navbar.css'
import {Link} from 'react-router-dom'
import { StoreContext } from '../../Context/StoreContext'
const Navbar=() => {

    const [state,setState] = useState('home');

    const {getTotalCartAmount} = useContext(StoreContext);

  return (
    <div className='navbar'>
        <Link to='/'><img src={assets.logo} alt="" className="logo" /></Link>
        <ul className='navbar-menu'>
            <Link to='/' onClick={()=>setState('home')} className={state === "home" ? "active":""}>Home</Link>
            <a href='#explore-menu' onClick={()=>setState('menu')} className={state === "menu" ? "active":""}>Menu</a>
            <a href='#footer' onClick={()=>setState('contact-us')} className={state === "contact-us" ? "active":""}>Contact Us</a>
        </ul>
        <div className='navbar-right'>
            <img src={assets.search_icon} alt="" />
            <div className='navbar-cart-icon'>
                <Link to='/cart'><img src={assets.basket_icon} alt="" /></Link>
                <div className={getTotalCartAmount()===0?"":"dot"}></div>
            </div>
        </div>
    </div>
  )
}

export default Navbar