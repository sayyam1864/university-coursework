import React, { useContext } from 'react'
import './SubmissionForm.css'
import { StoreContext } from '../../Context/StoreContext'

export const SubmissionForm = () => {

  const {formData} =  useContext(StoreContext);

  return (
    <div className='submission-form'>
        
        <div className="submission-form-details">
            <h2>Customer details</h2>
            <p><b>Name:</b> {formData.name}</p>
            <p><b>Email:</b> {formData.email}</p>
            <p><b>Street:</b> {formData.street}</p>
            <p><b>Phone:</b> {formData.phone}</p>
            <hr />
            <h2>Order Confirmed!</h2>
        </div>
            
    </div>
  )
}
export default SubmissionForm;