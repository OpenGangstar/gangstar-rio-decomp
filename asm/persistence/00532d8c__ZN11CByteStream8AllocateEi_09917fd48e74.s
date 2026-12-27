/* _ZN11CByteStream8AllocateEi
 * CByteStream::Allocate(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18410
 * Address: 0x00532d8c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18410
 * Status: analysis listing
 */

00532d8c <_ZN11CByteStream8AllocateEi>:
  532d8c:	e92d4070 	push	{r4, r5, r6, lr}
  532d90:	e1a04000 	mov	r4, r0
  532d94:	e5900000 	ldr	r0, [r0]
  532d98:	e1a05001 	mov	r5, r1
  532d9c:	e3500000 	cmp	r0, #0	; 0x0
  532da0:	0a000000 	beq	532da8 <_ZN11CByteStream8AllocateEi+0x1c>
  532da4:	ebf96630 	bl	38c66c <_ZdaPv>
  532da8:	e5845004 	str	r5, [r4, #4]
  532dac:	e1a00005 	mov	r0, r5
  532db0:	ebf9662a 	bl	38c660 <_Znaj>
  532db4:	e3a03000 	mov	r3, #0	; 0x0
  532db8:	e584300c 	str	r3, [r4, #12]
  532dbc:	e5840000 	str	r0, [r4]
  532dc0:	e8bd8070 	pop	{r4, r5, r6, pc}
