using UnityEngine;

public class PlayerMovement : MonoBehaviour
{
    public CharacterController controller;
    public float speed = 6f;
    public float velocityY;
    Vector3 fallPos =new Vector3(0,0,0);
    void Start()
    {
         controller = GetComponent<CharacterController>();

    }

    void Update()
    {
        //Gravity
        if (controller.isGrounded == false)
        {
            velocityY = velocityY + Physics.gravity.y * Time.deltaTime;
           
        }
        else { 
            velocityY = -2f;
        
        }
        fallPos = new Vector3(0, velocityY , 0) * Time.deltaTime;
  

        //Movement
        float input1 = (Input.GetAxis("Horizontal"));
        float input2 = (Input.GetAxis("Vertical"));
        Vector3 way = (transform.right * input1 + transform.forward * input2) * speed * Time.deltaTime;
        controller.Move(way+fallPos );
        

    } 
}
