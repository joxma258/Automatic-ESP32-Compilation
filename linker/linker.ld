/* Linker script for ESP32 */

MEMORY
{
  dram0_0_seg (rwx) : org = 0x3FFB0000, len = 176K
  iram0_0_seg (rwx) : org = 0x40080000, len = 512K
}

SECTIONS
{
  .text :
  {
    *(.text*)
  } > iram0_0_seg

  .data :
  {
    *(.data*)
  } > dram0_0_seg

  .bss :
  {
    *(.bss*)
  } > dram0_0_seg
}