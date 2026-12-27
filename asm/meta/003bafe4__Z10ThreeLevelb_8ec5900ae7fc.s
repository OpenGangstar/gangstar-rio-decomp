/* _Z10ThreeLevelb
 * ThreeLevel(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18856
 * Address: 0x003bafe4  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ThreeLevel
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18856
 * Status: analysis listing
 */

003bafe4 <_Z10ThreeLevelb>:
  3bafe4:	e59f3018 	ldr	r3, [pc, #24]	; 3bb004 <_Z10ThreeLevelb+0x20>
  3bafe8:	e3a01003 	mov	r1, #3	; 0x3
  3bafec:	e92d4010 	push	{r4, lr}
  3baff0:	e79f3003 	ldr	r3, [pc, r3]
  3baff4:	e5930000 	ldr	r0, [r3]
  3baff8:	eb03f118 	bl	4b7460 <_ZN6Player12ForceLevelUpEi>
  3baffc:	e8bd4010 	pop	{r4, lr}
  3bb000:	eaffffb9 	b	3baeec <_Z24saveStateAfterItemBoughtv>
  3bb004:	00acdbfc 	.word	0x00acdbfc
