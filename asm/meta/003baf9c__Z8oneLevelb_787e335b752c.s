/* _Z8oneLevelb
 * oneLevel(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30112
 * Address: 0x003baf9c  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:oneLevel
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30112
 * Status: analysis listing
 */

003baf9c <_Z8oneLevelb>:
  3baf9c:	e59f3018 	ldr	r3, [pc, #24]	; 3bafbc <_Z8oneLevelb+0x20>
  3bafa0:	e3a01001 	mov	r1, #1	; 0x1
  3bafa4:	e92d4010 	push	{r4, lr}
  3bafa8:	e79f3003 	ldr	r3, [pc, r3]
  3bafac:	e5930000 	ldr	r0, [r3]
  3bafb0:	eb03f12a 	bl	4b7460 <_ZN6Player12ForceLevelUpEi>
  3bafb4:	e8bd4010 	pop	{r4, lr}
  3bafb8:	eaffffcb 	b	3baeec <_Z24saveStateAfterItemBoughtv>
  3bafbc:	00acdc44 	.word	0x00acdc44
