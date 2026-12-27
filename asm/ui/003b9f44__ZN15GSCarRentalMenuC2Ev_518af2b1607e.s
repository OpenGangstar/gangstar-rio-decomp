/* _ZN15GSCarRentalMenuC2Ev
 * GSCarRentalMenu::GSCarRentalMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 988
 * Address: 0x003b9f44  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSCarRentalMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 988
 * Status: analysis listing
 */

003b9f44 <_ZN15GSCarRentalMenuC2Ev>:
  3b9f44:	e59f1028 	ldr	r1, [pc, #40]	; 3b9f74 <_ZN15GSCarRentalMenuC2Ev+0x30>
  3b9f48:	e3a02000 	mov	r2, #0	; 0x0
  3b9f4c:	e59fc024 	ldr	ip, [pc, #36]	; 3b9f78 <_ZN15GSCarRentalMenuC2Ev+0x34>
  3b9f50:	e08f1001 	add	r1, pc, r1
  3b9f54:	e5c02020 	strb	r2, [r0, #32]
  3b9f58:	e5802004 	str	r2, [r0, #4]
  3b9f5c:	e791c00c 	ldr	ip, [r1, ip]
  3b9f60:	e580200c 	str	r2, [r0, #12]
  3b9f64:	e28cc008 	add	ip, ip, #8	; 0x8
  3b9f68:	e580201c 	str	r2, [r0, #28]
  3b9f6c:	e580c000 	str	ip, [r0]
  3b9f70:	e12fff1e 	bx	lr
  3b9f74:	00acb554 	.word	0x00acb554
  3b9f78:	00002110 	.word	0x00002110
