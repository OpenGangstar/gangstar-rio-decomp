/* _Z11mediumMoneyb
 * mediumMoney(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26258
 * Address: 0x003baf48  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:mediumMoney
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26258
 * Status: analysis listing
 */

003baf48 <_Z11mediumMoneyb>:
  3baf48:	e59f301c 	ldr	r3, [pc, #28]	; 3baf6c <_Z11mediumMoneyb+0x24>
  3baf4c:	e30c1350 	movw	r1, #50000	; 0xc350
  3baf50:	e92d4010 	push	{r4, lr}
  3baf54:	e79f3003 	ldr	r3, [pc, r3]
  3baf58:	e3002bb8 	movw	r2, #3000	; 0xbb8
  3baf5c:	e5930000 	ldr	r0, [r3]
  3baf60:	eb03e848 	bl	4b5088 <_ZN6Player7addCashEii>
  3baf64:	e8bd4010 	pop	{r4, lr}
  3baf68:	eaffffdf 	b	3baeec <_Z24saveStateAfterItemBoughtv>
  3baf6c:	00acdc98 	.word	0x00acdc98
