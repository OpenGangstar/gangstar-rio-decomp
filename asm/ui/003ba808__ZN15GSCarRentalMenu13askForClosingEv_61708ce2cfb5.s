/* _ZN15GSCarRentalMenu13askForClosingEv
 * GSCarRentalMenu::askForClosing()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25568
 * Address: 0x003ba808  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSCarRentalMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25568
 * Status: analysis listing
 */

003ba808 <_ZN15GSCarRentalMenu13askForClosingEv>:
  3ba808:	e92d4010 	push	{r4, lr}
  3ba80c:	e3a03001 	mov	r3, #1	; 0x1
  3ba810:	e5c03020 	strb	r3, [r0, #32]
  3ba814:	ebff587c 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3ba818:	e3e03000 	mvn	r3, #0	; 0x0
  3ba81c:	e58030e4 	str	r3, [r0, #228]
  3ba820:	ebff5879 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3ba824:	e3a01000 	mov	r1, #0	; 0x0
  3ba828:	eb082c4d 	bl	5c5964 <_ZN7MenuMgr13EnterShopMenuEb>
  3ba82c:	e59f300c 	ldr	r3, [pc, #12]	; 3ba840 <_ZN15GSCarRentalMenu13askForClosingEv+0x38>
  3ba830:	e3a02000 	mov	r2, #0	; 0x0
  3ba834:	e79f3003 	ldr	r3, [pc, r3]
  3ba838:	e5c32000 	strb	r2, [r3]
  3ba83c:	e8bd8010 	pop	{r4, pc}
  3ba840:	00ace9a0 	.word	0x00ace9a0
