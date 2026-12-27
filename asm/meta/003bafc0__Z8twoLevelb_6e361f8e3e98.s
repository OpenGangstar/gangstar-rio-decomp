/* _Z8twoLevelb
 * twoLevel(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35851
 * Address: 0x003bafc0  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:twoLevel
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35851
 * Status: analysis listing
 */

003bafc0 <_Z8twoLevelb>:
  3bafc0:	e59f3018 	ldr	r3, [pc, #24]	; 3bafe0 <_Z8twoLevelb+0x20>
  3bafc4:	e3a01002 	mov	r1, #2	; 0x2
  3bafc8:	e92d4010 	push	{r4, lr}
  3bafcc:	e79f3003 	ldr	r3, [pc, r3]
  3bafd0:	e5930000 	ldr	r0, [r3]
  3bafd4:	eb03f121 	bl	4b7460 <_ZN6Player12ForceLevelUpEi>
  3bafd8:	e8bd4010 	pop	{r4, lr}
  3bafdc:	eaffffc2 	b	3baeec <_Z24saveStateAfterItemBoughtv>
  3bafe0:	00acdc20 	.word	0x00acdc20
