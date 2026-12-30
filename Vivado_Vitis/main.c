#include "xil_io.h"
#include "xil_printf.h"
#include "xuartlite_l.h"
#define BASE 0x41C00000U
#define UART 0x40600000U
#define LED  0x40000000U

static int test(unsigned a,unsigned b,unsigned c,unsigned d) {
    unsigned v[4]={a,b,c,d}, y[4], i,j,t,lo,hi;
    Xil_Out32(BASE,a|(b<<16));
    Xil_Out32(BASE+4,c|(d<<16));
    lo=Xil_In32(BASE+8);
    hi=Xil_In32(BASE+12);
    y[0]=lo&65535; y[1]=lo>>16; y[2]=hi&65535; y[3]=hi>>16;
    xil_printf("IP: %d %d %d %d  MIN=%d MAX=%d\r\n",y[0],y[1],y[2],y[3],y[0],y[3]);
    for(i=1;i<4;i++){
        t=v[i]; j=i;
        while(j && v[j-1]>t){v[j]=v[j-1]; j--;}
        v[j]=t;
    }
    for(i=0;i<4;i++) if(y[i]!=v[i]){
        Xil_Out32(LED,8); xil_printf("FAIL\r\n"); return 0;
    }
    Xil_Out32(LED,1); xil_printf("PASS\r\n"); return 1;
}
static int number(unsigned *out){
    unsigned char buf[16];
    unsigned len=0, n=0, i;
    for(;;){
        unsigned ch=XUartLite_RecvByte(UART);
        if(ch==8 || ch==127){
            if(len){ --len; xil_printf("\b \b"); }
        } else if(ch==' ' || ch=='\r' || ch=='\n' || ch=='\t'){
            if(!len) continue;
            xil_printf("\r\n");
            for(i=0;i<len;i++){
                if(buf[i]<'0'||buf[i]>'9') return 0;
                n=n*10+buf[i]-'0';
                if(n>65535) return 0;
            }
            *out=n;
            return 1;
        } else if(ch>=32 && ch<127){
            if(len==sizeof(buf)){
                xil_printf("\r\n");
                do {ch=XUartLite_RecvByte(UART);}
                while(ch!=' ' && ch!='\r' && ch!='\n' && ch!='\t');
                return 0;
            }
            buf[len++]=ch;
            XUartLite_SendByte(UART,ch);
        }
    }
}
int main(void){
    unsigned x[4],i;
    Xil_Out32(LED+4,0);
    xil_printf("\r\nDE TAI 9 - HOANG ANH TU - SORT4\r\n");
    test(25,8,40,12); test(65535,0,32768,32767); test(9,2,9,2);
    for(;;){
        for(i=0;i<4;i++){
            xil_printf("%c (0..65535): ",'A'+i);
            while(!number(&x[i])) xil_printf("Nhap lai %c (0..65535): ",'A'+i);

        }
        test(x[0],x[1],x[2],x[3]);
    }
}
