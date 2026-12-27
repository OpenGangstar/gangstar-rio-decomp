/* _ZN15GSCarRentalMenuD1Ev
 * GSCarRentalMenu::~GSCarRentalMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19224
 * Address: 0x003ba01c  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSCarRentalMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19224
 * Status: analysis listing
 */

003ba01c <_ZN15GSCarRentalMenuD1Ev>:
  3ba01c:	e59f3058 	ldr	r3, [pc, #88]	; 3ba07c <_ZN15GSCarRentalMenuD1Ev+0x60>
  3ba020:	e59f2058 	ldr	r2, [pc, #88]	; 3ba080 <_ZN15GSCarRentalMenuD1Ev+0x64>
  3ba024:	e08f3003 	add	r3, pc, r3
  3ba028:	e92d4010 	push	{r4, lr}
  3ba02c:	e7932002 	ldr	r2, [r3, r2]
  3ba030:	e1a04000 	mov	r4, r0
  3ba034:	e2822008 	add	r2, r2, #8	; 0x8
  3ba038:	e5802000 	str	r2, [r0]
  3ba03c:	ebff5a72 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3ba040:	e5903004 	ldr	r3, [r0, #4]
  3ba044:	e3530000 	cmp	r3, #0	; 0x0
  3ba048:	0a000002 	beq	3ba058 <_ZN15GSCarRentalMenuD1Ev+0x3c>
  3ba04c:	ebff5a6e 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3ba050:	e5900004 	ldr	r0, [r0, #4]
  3ba054:	eb0813b1 	bl	5bef20 <_ZN16InGameTextLayout12clearAllTextEv>
  3ba058:	e5943004 	ldr	r3, [r4, #4]
  3ba05c:	e3530000 	cmp	r3, #0	; 0x0
  3ba060:	0a000003 	beq	3ba074 <_ZN15GSCarRentalMenuD1Ev+0x58>
  3ba064:	e1a00003 	mov	r0, r3
  3ba068:	e5933000 	ldr	r3, [r3]
  3ba06c:	e1a0e00f 	mov	lr, pc
  3ba070:	e593f004 	ldr	pc, [r3, #4]
  3ba074:	e1a00004 	mov	r0, r4
  3ba078:	e8bd8010 	pop	{r4, pc}
  3ba07c:	00acb480 	.word	0x00acb480
  3ba080:	00002110 	.word	0x00002110
