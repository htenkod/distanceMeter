/*******************************************************************************
  MPLAB Harmony Application Source File

  Company:
    Microchip Technology Inc.

  File Name:
    hcsr01.c

  Summary:
    This file contains the source code for the MPLAB Harmony application.

  Description:
    This file contains the source code for the MPLAB Harmony application.  It
    implements the logic of the application's state machine and it may call
    API routines of other MPLAB Harmony modules in the system, such as drivers,
    system services, and middleware.  However, it does not call any of the
    system interfaces (such as the "Initialize" and "Tasks" functions) of any of
    the modules in the system or make any assumptions about when those functions
    are called.  That is the responsibility of the configuration-specific system
    files.
 *******************************************************************************/

// *****************************************************************************
// *****************************************************************************
// Section: Included Files
// *****************************************************************************
// *****************************************************************************
#include <stdint.h>
#include <stdio.h>
#include "definitions.h"
#include "ble_trsps/ble_trsps.h"

// *****************************************************************************
// *****************************************************************************
// Section: Global Data Definitions
// *****************************************************************************
// *****************************************************************************
#define HCSR01_TRIG_PULSE() do{ GPIO_PinSet(GPIO_PIN_RA7);            \
      for(int i = 0; i < 100; i++);                                \
      GPIO_PinClear(GPIO_PIN_RA7); }while(0)

// *****************************************************************************
/* Application Data

  Summary:
    Holds application data

  Description:
    This structure holds the application's data.

  Remarks:
    This structure should be initialized by the HCSR01_Initialize function.

    Application strings and buffers are be defined outside this structure.
*/

HCSR01_DATA hcsr01Data;

// *****************************************************************************
// *****************************************************************************
// Section: Application Callback Functions
// *****************************************************************************
// *****************************************************************************

/* TODO:  Add any necessary callback functions.
*/
void TCC0_Capture_Handler(TC_CAPTURE_STATUS status, uintptr_t context) {
      SYS_CONSOLE_MESSAGE("TC0 ISR!\r\n");
      

}

void HCSR01_Trigger_Timer(uintptr_t context)
{
  if ((GPIO_PinRead(GPIO_PIN_RA10) == 0) && (HCSR01_STATE_PROCESS_DATA != hcsr01Data.state)) {
      HCSR01_TRIG_PULSE();
  }
}

void BUTTON_Event_Handler( GPIO_PIN pin, uintptr_t context) {

    if(GPIO_PinRead(GPIO_PIN_RB4) == 1) {    
      HCSR01_TRIG_PULSE();
      
    }
    
}

void HCSR01_event_capture( TC_CAPTURE_STATUS status, uintptr_t context) {

  SYS_CONSOLE_PRINT("TC1 ISR! = %d\r\n", status);
} 

void HCSR01_Event_Handler( GPIO_PIN pin, uintptr_t context)
{
    if (GPIO_PinRead(GPIO_PIN_RA10) == 1) {
      TC1_CaptureStart();      
    } else {      
      TC1_CaptureStop();      
      hcsr01Data.distanceArray[hcsr01Data.distanceIndex] = TC1_Capture16bitChannel0Get() + 6;
      hcsr01Data.distanceIndex = (hcsr01Data.distanceIndex + 1);
      if(hcsr01Data.distanceIndex >= 100) {
        hcsr01Data.distanceIndex = 0;
        hcsr01Data.state = HCSR01_STATE_PROCESS_DATA;
      }      
    }

}

// *****************************************************************************
// *****************************************************************************
// Section: Application Local Functions
// *****************************************************************************
// *****************************************************************************


/* TODO:  Add any necessary local functions.
*/


// *****************************************************************************
// *****************************************************************************
// Section: Application Initialization and State Machine Functions
// *****************************************************************************
// *****************************************************************************

/*******************************************************************************
  Function:
    void HCSR01_Initialize ( void )

  Remarks:
    See prototype in hcsr01.h.
 */

void HCSR01_Initialize ( void )
{
    /* Place the App state machine in its initial state. */
    hcsr01Data.state = HCSR01_STATE_INIT;



    /* TODO: Initialize your application's state machine and other
     * parameters.
     */
}


/******************************************************************************
  Function:
    void HCSR01_Tasks ( void )

  Remarks:
    See prototype in hcsr01.h.
 */

void HCSR01_Tasks ( void )
{
    static uint16_t prevDistance = 0;
    /* Check the application's current state. */
    switch ( hcsr01Data.state )
    {
        /* Application's initial state. */
        case HCSR01_STATE_INIT:
        {
            bool appInitialized = true;
                        
            GPIO_PinInterruptCallbackRegister(GPIO_PIN_RA10, HCSR01_Event_Handler, 0);

            GPIO_PinIntEnable(GPIO_PIN_RA10, GPIO_INTERRUPT_ON_BOTH_EDGES);

            GPIO_PinInterruptCallbackRegister(GPIO_PIN_RB4,BUTTON_Event_Handler, 0);

            GPIO_PinIntEnable(GPIO_PIN_RB4, GPIO_INTERRUPT_ON_RISING_EDGE);

            TC1_CaptureCallbackRegister(HCSR01_event_capture, 0);            

            hcsr01Data.triggerTimerHandle = SYS_TIME_CallbackRegisterMS(HCSR01_Trigger_Timer, 0, 10, SYS_TIME_PERIODIC);
            
            if (appInitialized)
            {
                SYS_CONSOLE_MESSAGE("Welcome to HC-SR01 Distance Sensor Project\r\n");
                hcsr01Data.state = HCSR01_STATE_SERVICE_TASKS;
            }
            break;
        }
        case HCSR01_STATE_PROCESS_DATA:
        {
            uint32_t averageDistance = 0;
            SYS_TIME_TimerStop(hcsr01Data.triggerTimerHandle);
            for(int i = 0; i < 100; i++) {              
              averageDistance += hcsr01Data.distanceArray[i];
            }                        
            uint16_t distance_whole = (averageDistance * 343) / (2 * 1000000);  
            uint16_t distance_fraction = (averageDistance * 343) % (2 * 1000000);  
            if(prevDistance != distance_whole) {
                prevDistance = distance_whole;
                if(appData.bleConnFlag) {
                    SYS_CONSOLE_PRINT("Distance: %d.%d cm\r\n", distance_whole, distance_fraction);    
                    uint16_t len = sprintf((char *)hcsr01Data.distanceArray, "%d.%d cm ", distance_whole, distance_fraction);
                    uint16_t result = BLE_TRSPS_SendData(appData.bleConnHandle, len, (uint8_t*)hcsr01Data.distanceArray);                    
                }            
            }
            

            hcsr01Data.state = HCSR01_STATE_SERVICE_TASKS;
            SYS_TIME_TimerStart(hcsr01Data.triggerTimerHandle);

            hcsr01Data.state = HCSR01_STATE_SERVICE_TASKS;
            break;
        }

        case HCSR01_STATE_SERVICE_TASKS:
        {

            break;
        }

        /* TODO: implement your application state machine.*/


        /* The default state should never be executed. */
        default:
        {
            /* TODO: Handle error in application's state machine. */
            break;
        }
    }
}


/*******************************************************************************
 End of File
 */
