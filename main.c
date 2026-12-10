#include <stdio.h>
#include <xenos/xe.h>
#include <console/console.h>
#include <usb/usbmain.h>
#include <time/time.h>

int main(void) {
  xenos_init(VIDEO_MODE_AUTO);
  console_init();
  usb_init();
  usb_do_poll();
  while (1) {
    console_clrscr();
    printf("\n  LIBERTY GOD EDITION\n\n");
    printf("  Ola, Xbox!\n\n");
    printf("  Criador e idealizador: PEDRUX DEV\n");
    udelay(500000);
  }
  return 0;
}
