/* _Z30customProfileForSpecialDevicesv
 * customProfileForSpecialDevices()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26757
 * Address: 0x003b523c  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:customProfileForSpecialDevices
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26757
 * Status: analysis listing
 */

003b523c <_Z30customProfileForSpecialDevicesv>:
  3b523c:	e59f3030 	ldr	r3, [pc, #48]	; 3b5274 <_Z30customProfileForSpecialDevicesv+0x38>
  3b5240:	e79f3003 	ldr	r3, [pc, r3]
  3b5244:	e5d33000 	ldrb	r3, [r3]
  3b5248:	e3530000 	cmp	r3, #0	; 0x0
  3b524c:	012fff1e 	bxeq	lr
  3b5250:	e59f3020 	ldr	r3, [pc, #32]	; 3b5278 <_Z30customProfileForSpecialDevicesv+0x3c>
  3b5254:	e3021af8 	movw	r1, #11000	; 0x2af8
  3b5258:	e79f3003 	ldr	r3, [pc, r3]
  3b525c:	e5932000 	ldr	r2, [r3]
  3b5260:	e582105c 	str	r1, [r2, #92]
  3b5264:	e3a02003 	mov	r2, #3	; 0x3
  3b5268:	e5933000 	ldr	r3, [r3]
  3b526c:	e58320fc 	str	r2, [r3, #252]
  3b5270:	e12fff1e 	bx	lr
  3b5274:	00ad1f00 	.word	0x00ad1f00
  3b5278:	00ad1c44 	.word	0x00ad1c44
