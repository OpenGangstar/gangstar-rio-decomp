/* _Z10smallMoneyb
 * smallMoney(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35512
 * Address: 0x003baf20  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:smallMoney
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35512
 * Status: analysis listing
 */

003baf20 <_Z10smallMoneyb>:
  3baf20:	e59f301c 	ldr	r3, [pc, #28]	; 3baf44 <_Z10smallMoneyb+0x24>
  3baf24:	e3041e20 	movw	r1, #20000	; 0x4e20
  3baf28:	e92d4010 	push	{r4, lr}
  3baf2c:	e79f3003 	ldr	r3, [pc, r3]
  3baf30:	e3002bb8 	movw	r2, #3000	; 0xbb8
  3baf34:	e5930000 	ldr	r0, [r3]
  3baf38:	eb03e852 	bl	4b5088 <_ZN6Player7addCashEii>
  3baf3c:	e8bd4010 	pop	{r4, lr}
  3baf40:	eaffffe9 	b	3baeec <_Z24saveStateAfterItemBoughtv>
  3baf44:	00acdcc0 	.word	0x00acdcc0
