/* _Z13IsNeonVisibleRi
 * IsNeonVisible(int&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10039
 * Address: 0x005d6e30  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:IsNeonVisible
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10039
 * Status: analysis listing
 */

005d6e30 <_Z13IsNeonVisibleRi>:
  5d6e30:	e59f303c 	ldr	r3, [pc, #60]	; 5d6e74 <_Z13IsNeonVisibleRi+0x44>
  5d6e34:	e92d4070 	push	{r4, r5, r6, lr}
  5d6e38:	e79f3003 	ldr	r3, [pc, r3]
  5d6e3c:	e5905000 	ldr	r5, [r0]
  5d6e40:	e1a04000 	mov	r4, r0
  5d6e44:	e5931000 	ldr	r1, [r3]
  5d6e48:	e1a00005 	mov	r0, r5
  5d6e4c:	e2855001 	add	r5, r5, #1	; 0x1
  5d6e50:	ebf6a9ed 	bl	38160c <__aeabi_idivmod>
  5d6e54:	e59f301c 	ldr	r3, [pc, #28]	; 5d6e78 <_Z13IsNeonVisibleRi+0x48>
  5d6e58:	e79f3003 	ldr	r3, [pc, r3]
  5d6e5c:	e5933000 	ldr	r3, [r3]
  5d6e60:	e19300d1 	ldrsb	r0, [r3, r1]
  5d6e64:	e5845000 	str	r5, [r4]
  5d6e68:	e2500000 	subs	r0, r0, #0	; 0x0
  5d6e6c:	13a00001 	movne	r0, #1	; 0x1
  5d6e70:	e8bd8070 	pop	{r4, r5, r6, pc}
  5d6e74:	008b2c14 	.word	0x008b2c14
  5d6e78:	008af2cc 	.word	0x008af2cc
