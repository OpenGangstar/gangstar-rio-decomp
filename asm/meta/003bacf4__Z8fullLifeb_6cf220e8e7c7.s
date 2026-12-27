/* _Z8fullLifeb
 * fullLife(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9409
 * Address: 0x003bacf4  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:fullLife
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9409
 * Status: analysis listing
 */

003bacf4 <_Z8fullLifeb>:
  3bacf4:	e59f3028 	ldr	r3, [pc, #40]	; 3bad24 <_Z8fullLifeb+0x30>
  3bacf8:	e92d4010 	push	{r4, lr}
  3bacfc:	e79f3003 	ldr	r3, [pc, r3]
  3bad00:	e5934000 	ldr	r4, [r3]
  3bad04:	e1a00004 	mov	r0, r4
  3bad08:	e5943000 	ldr	r3, [r4]
  3bad0c:	e1a0e00f 	mov	lr, pc
  3bad10:	e593f090 	ldr	pc, [r3, #144]
  3bad14:	e1a01000 	mov	r1, r0
  3bad18:	e1a00004 	mov	r0, r4
  3bad1c:	e8bd4010 	pop	{r4, lr}
  3bad20:	ea0764b0 	b	593fe8 <_ZN9Character9setHealthEi>
  3bad24:	00acdef0 	.word	0x00acdef0
