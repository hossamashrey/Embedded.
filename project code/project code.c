int BJTWcounter = 0;
int BJTScounter = 0;
int downcounter[]={0x00,0x01,0x02,0x03,0x04,0x05,0x06,0x07,0x08,0x09,0x10,0x11,0x12,0x13,0x14,0x15,0x16,0x17,0x18,0x19,0x20,0x21,0x22,0x23};
void config(){
     trisc=0; trisd=0; trisb=0;
     trisb.b0=1;
     GIE_BIT=1;
     INTE_BIT=1;
     INTEDG_BIT=1;
}
void westconfig(int red,int yellow,int green){
   portb.B1=red;
   portb.B2=yellow;
   portb.B3=green;
}
void southconfig(int red,int yellow,int green){
   portb.B4=red;
   portb.B5=yellow;
   portb.B6=green;
}
void caseone(){       //green of west is on for 20s & red of south is on for 20s
     westconfig(0,0,1);
     southconfig(1,0,0);
     for (BJTWcounter = 20, BJTScounter = 23; BJTWcounter>0; BJTWcounter--, BJTScounter--){
        portd=downcounter[BJTWcounter];
        portc=downcounter[BJTScounter];
        delay_ms(1000);
 }
}
void casetwo(){   //yellow of west on for 3s & red of south is still on for 3s
     westconfig(0,1,0);
     southconfig(1,0,0);
     for(BJTWcounter = 3, BJTScounter = 3; BJTWcounter>0; BJTWcounter--, BJTScounter--){
       portd=downcounter[BJTWcounter];
       portc=downcounter[BJTScounter];
       delay_ms(1000);
}
}
void casethree(){  //red of west is on for 12s & green of south is on for 12s
     westconfig(1,0,0);
     southconfig(0,0,1);
     for(BJTWcounter = 15, BJTScounter = 12; BJTScounter>0; BJTWcounter--, BJTScounter--){
      portd=downcounter[BJTWcounter];
      portc=downcounter[BJTScounter];
      delay_ms(1000);
}
}
void casefour(){  //west is still red for 3s & south is yellow for 3s
     westconfig(1,0,0);
     southconfig(0,1,0);
     for(BJTWcounter = 3, BJTScounter = 3 ;BJTScounter>0; BJTWcounter--, BJTScounter--){
      portd=downcounter[BJTWcounter];
      portc=downcounter[BJTScounter];
      delay_ms(1000);
}
}
void interrupt(){
if(INTF_Bit == 1){
    INTF_Bit = 0; //Reset Flag
    while (portb.b0 == 1){ //Still in manual

          if (portb.b7 == 1){                               //West direction
                portb.b3 = 1; portb.b2 = 0; portb.b1 = 0;  //green of west on
                portb.b4 = 1; portb.b5 = 0; portb.b6=0; //red of south on
          }
          else if (portd.b7 == 0){                  //South direction
               portb.b3 = 0; portb.b2 = 0; portb.b1 = 1;     //red of west
                portb.b4 = 0; portb.b5 = 0; portb.b6 = 1;   //green of south
          }
          portd = 0;
          portc = 0;
    }
}
}
void main() {

     config();
     while(1) {

        caseone();
        casetwo();
        casethree();
        casefour();


}
}