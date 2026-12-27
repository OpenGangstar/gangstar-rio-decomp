/* _ZN17GSRespectShopMenu13askForClosingEv
 * GSRespectShopMenu::askForClosing()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5468
 * Address: 0x003c3c7c  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSRespectShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5468
 * Status: analysis listing
 */

003c3c7c <_ZN17GSRespectShopMenu13askForClosingEv>:
  3c3c7c:	e92d4010 	push	{r4, lr}
  3c3c80:	e1a04000 	mov	r4, r0
  3c3c84:	ebff3360 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c3c88:	e3e03000 	mvn	r3, #0	; 0x0
  3c3c8c:	e58030e4 	str	r3, [r0, #228]
  3c3c90:	ebff335d 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c3c94:	e3a01000 	mov	r1, #0	; 0x0
  3c3c98:	eb080731 	bl	5c5964 <_ZN7MenuMgr13EnterShopMenuEb>
  3c3c9c:	e3a03001 	mov	r3, #1	; 0x1
  3c3ca0:	e5c43004 	strb	r3, [r4, #4]
  3c3ca4:	e8bd8010 	pop	{r4, pc}
