/* _ZN14GSCashShopMenu13askForClosingEv
 * GSCashShopMenu::askForClosing()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15229
 * Address: 0x003bece4  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSCashShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15229
 * Status: analysis listing
 */

003bece4 <_ZN14GSCashShopMenu13askForClosingEv>:
  3bece4:	e92d4010 	push	{r4, lr}
  3bece8:	e1a04000 	mov	r4, r0
  3becec:	ebff4746 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3becf0:	e3e03000 	mvn	r3, #0	; 0x0
  3becf4:	e58030e4 	str	r3, [r0, #228]
  3becf8:	ebff4743 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3becfc:	e3a01000 	mov	r1, #0	; 0x0
  3bed00:	eb081b17 	bl	5c5964 <_ZN7MenuMgr13EnterShopMenuEb>
  3bed04:	e3a03001 	mov	r3, #1	; 0x1
  3bed08:	e5c43010 	strb	r3, [r4, #16]
  3bed0c:	e8bd8010 	pop	{r4, pc}
