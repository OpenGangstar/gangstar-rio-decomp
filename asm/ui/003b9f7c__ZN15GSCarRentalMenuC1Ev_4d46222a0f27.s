/* _ZN15GSCarRentalMenuC1Ev
 * GSCarRentalMenu::GSCarRentalMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35524
 * Address: 0x003b9f7c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSCarRentalMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35524
 * Status: analysis listing
 */

003b9f7c <_ZN15GSCarRentalMenuC1Ev>:
  3b9f7c:	e59f1028 	ldr	r1, [pc, #40]	; 3b9fac <_ZN15GSCarRentalMenuC1Ev+0x30>
  3b9f80:	e3a02000 	mov	r2, #0	; 0x0
  3b9f84:	e59fc024 	ldr	ip, [pc, #36]	; 3b9fb0 <_ZN15GSCarRentalMenuC1Ev+0x34>
  3b9f88:	e08f1001 	add	r1, pc, r1
  3b9f8c:	e5c02020 	strb	r2, [r0, #32]
  3b9f90:	e5802004 	str	r2, [r0, #4]
  3b9f94:	e791c00c 	ldr	ip, [r1, ip]
  3b9f98:	e580200c 	str	r2, [r0, #12]
  3b9f9c:	e28cc008 	add	ip, ip, #8	; 0x8
  3b9fa0:	e580201c 	str	r2, [r0, #28]
  3b9fa4:	e580c000 	str	ip, [r0]
  3b9fa8:	e12fff1e 	bx	lr
  3b9fac:	00acb51c 	.word	0x00acb51c
  3b9fb0:	00002110 	.word	0x00002110
