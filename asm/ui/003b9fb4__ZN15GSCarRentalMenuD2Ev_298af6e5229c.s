/* _ZN15GSCarRentalMenuD2Ev
 * GSCarRentalMenu::~GSCarRentalMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12719
 * Address: 0x003b9fb4  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSCarRentalMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12719
 * Status: analysis listing
 */

003b9fb4 <_ZN15GSCarRentalMenuD2Ev>:
  3b9fb4:	e59f3058 	ldr	r3, [pc, #88]	; 3ba014 <_ZN15GSCarRentalMenuD2Ev+0x60>
  3b9fb8:	e59f2058 	ldr	r2, [pc, #88]	; 3ba018 <_ZN15GSCarRentalMenuD2Ev+0x64>
  3b9fbc:	e08f3003 	add	r3, pc, r3
  3b9fc0:	e92d4010 	push	{r4, lr}
  3b9fc4:	e7932002 	ldr	r2, [r3, r2]
  3b9fc8:	e1a04000 	mov	r4, r0
  3b9fcc:	e2822008 	add	r2, r2, #8	; 0x8
  3b9fd0:	e5802000 	str	r2, [r0]
  3b9fd4:	ebff5a8c 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3b9fd8:	e5903004 	ldr	r3, [r0, #4]
  3b9fdc:	e3530000 	cmp	r3, #0	; 0x0
  3b9fe0:	0a000002 	beq	3b9ff0 <_ZN15GSCarRentalMenuD2Ev+0x3c>
  3b9fe4:	ebff5a88 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3b9fe8:	e5900004 	ldr	r0, [r0, #4]
  3b9fec:	eb0813cb 	bl	5bef20 <_ZN16InGameTextLayout12clearAllTextEv>
  3b9ff0:	e5943004 	ldr	r3, [r4, #4]
  3b9ff4:	e3530000 	cmp	r3, #0	; 0x0
  3b9ff8:	0a000003 	beq	3ba00c <_ZN15GSCarRentalMenuD2Ev+0x58>
  3b9ffc:	e1a00003 	mov	r0, r3
  3ba000:	e5933000 	ldr	r3, [r3]
  3ba004:	e1a0e00f 	mov	lr, pc
  3ba008:	e593f004 	ldr	pc, [r3, #4]
  3ba00c:	e1a00004 	mov	r0, r4
  3ba010:	e8bd8010 	pop	{r4, pc}
  3ba014:	00acb4e8 	.word	0x00acb4e8
  3ba018:	00002110 	.word	0x00002110
