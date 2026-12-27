/* _ZN16GSCustomShopMenu13askForClosingEv
 * GSCustomShopMenu::askForClosing()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25041
 * Address: 0x003bf824  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSCustomShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25041
 * Status: analysis listing
 */

003bf824 <_ZN16GSCustomShopMenu13askForClosingEv>:
  3bf824:	e92d4010 	push	{r4, lr}
  3bf828:	e3a03001 	mov	r3, #1	; 0x1
  3bf82c:	e5c03051 	strb	r3, [r0, #81]
  3bf830:	ebff4475 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3bf834:	e3e03000 	mvn	r3, #0	; 0x0
  3bf838:	e58030e4 	str	r3, [r0, #228]
  3bf83c:	ebff4472 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3bf840:	e3a01000 	mov	r1, #0	; 0x0
  3bf844:	eb081846 	bl	5c5964 <_ZN7MenuMgr13EnterShopMenuEb>
  3bf848:	e59f300c 	ldr	r3, [pc, #12]	; 3bf85c <_ZN16GSCustomShopMenu13askForClosingEv+0x38>
  3bf84c:	e3a02000 	mov	r2, #0	; 0x0
  3bf850:	e79f3003 	ldr	r3, [pc, r3]
  3bf854:	e5c32000 	strb	r2, [r3]
  3bf858:	e8bd8010 	pop	{r4, pc}
  3bf85c:	00ac9984 	.word	0x00ac9984
