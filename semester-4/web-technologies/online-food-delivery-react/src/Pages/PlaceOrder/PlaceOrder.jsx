import React, { useContext, useState } from 'react'
import './PlaceOrder.css'
import { StoreContext } from '../../Context/StoreContext'
import { useNavigate } from 'react-router-dom'

const PlaceOrder = () => {

  const navigate = useNavigate();

  const {getTotalCartAmount, setFormData} = useContext(StoreContext)

  const handleInputChange = (e) => {
    const { name, value } = e.target;
    setFormData(name, value)
  };

  return (
    <form className='place-order'>
      <div className="place-order-left">
        <p className="title">Delivery Information</p>
        <div className="multi-fields">
          <input name="name" onChange={handleInputChange} type="text" placeholder="First name"/>
          <input type="text" placeholder='Last name'/>
        </div>
        <input name="email"  onChange={handleInputChange} type="email" placeholder="Email address"/>
        <input name="street" onChange={handleInputChange} type="text" placeholder="Street"/>
        <div className="multi-fields">
          <input name="city" onChange={handleInputChange} type="text" placeholder="City"/>
          <input type="text" placeholder='State'/>
        </div>
        <div className="multi-fields">
          <input type="text" placeholder='Zip code'/>
          <input type="text" placeholder='Country'/>
        </div>
        <input name="phone" onChange={handleInputChange} type="text" placeholder="Phone"/>
      </div>
      <div className="place-order-right">
      <div className="cart-total">
          <h2>Cart Total</h2>
          <div>
            <div className="cart-total-detail">
              <p>Subtotal</p>
              <p>${getTotalCartAmount()}</p>
            </div>
            <hr />
            <div className="cart-total-detail">
              <p>Delivery Fee</p>
              <p>${getTotalCartAmount()===0?0:2}</p>
            </div>
            <hr />
            <div className="cart-total-detail">
              <b>Total</b>
              <b>${getTotalCartAmount()===0?0:getTotalCartAmount()+2}</b>
            </div>
          </div>
            <button onClick={()=>navigate('/submission-form')}>PROCEED TO PAYMENT</button>
        </div>
      </div>
    </form>
  )
}

export default PlaceOrder;