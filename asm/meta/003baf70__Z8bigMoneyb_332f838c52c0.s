/* _Z8bigMoneyb
 * bigMoney(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34481
 * Address: 0x003baf70  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:bigMoney
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34481
 * Status: analysis listing
 */

003baf70 <_Z8bigMoneyb>:
  3baf70:	e59f3020 	ldr	r3, [pc, #32]	; 3baf98 <_Z8bigMoneyb+0x28>
  3baf74:	e30816a0 	movw	r1, #34464	; 0x86a0
  3baf78:	e92d4010 	push	{r4, lr}
  3baf7c:	e79f3003 	ldr	r3, [pc, r3]
  3baf80:	e3401001 	movt	r1, #1	; 0x1
  3baf84:	e3002bb8 	movw	r2, #3000	; 0xbb8
  3baf88:	e5930000 	ldr	r0, [r3]
  3baf8c:	eb03e83d 	bl	4b5088 <_ZN6Player7addCashEii>
  3baf90:	e8bd4010 	pop	{r4, lr}
  3baf94:	eaffffd4 	b	3baeec <_Z24saveStateAfterItemBoughtv>
  3baf98:	00acdc70 	.word	0x00acdc70
