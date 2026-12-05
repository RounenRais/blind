using UnityEngine;

public class PlayerMovement : MonoBehaviour
{
    public CharacterController controller;
    public float speed = 6f;


    void Start()
    {
         controller = GetComponent<CharacterController>();

    }

    void Update()
    {
         float input1 = (Input.GetAxis("Horizontal"));
        float input2 = (Input.GetAxis("Vertical"));
        Vector3 way = transform.right * input1 + transform.forward * input2;
        controller.Move(way * speed * Time.deltaTime);
            

    }   
}
