/* _Z11seekWrapperPviN3vox17VoxFileSeekOriginE
 * seekWrapper(void*, int, vox::VoxFileSeekOrigin)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27270
 * Address: 0x0053fc40  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:seekWrapper
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27270
 * Status: analysis listing
 */

0053fc40 <_Z11seekWrapperPviN3vox17VoxFileSeekOriginE>:
  53fc40:	e3520001 	cmp	r2, #1	; 0x1
  53fc44:	e92d4070 	push	{r4, r5, r6, lr}
  53fc48:	e1a04000 	mov	r4, r0
  53fc4c:	0a000003 	beq	53fc60 <_Z11seekWrapperPviN3vox17VoxFileSeekOriginE+0x20>
  53fc50:	e3520002 	cmp	r2, #2	; 0x2
  53fc54:	0a00000a 	beq	53fc84 <_Z11seekWrapperPviN3vox17VoxFileSeekOriginE+0x44>
  53fc58:	e3520000 	cmp	r2, #0	; 0x0
  53fc5c:	1a000003 	bne	53fc70 <_Z11seekWrapperPviN3vox17VoxFileSeekOriginE+0x30>
  53fc60:	e5943000 	ldr	r3, [r4]
  53fc64:	e1a0e00f 	mov	lr, pc
  53fc68:	e593f018 	ldr	pc, [r3, #24]
  53fc6c:	e8bd8070 	pop	{r4, r5, r6, pc}
  53fc70:	e5903000 	ldr	r3, [r0]
  53fc74:	e3a02000 	mov	r2, #0	; 0x0
  53fc78:	e1a0e00f 	mov	lr, pc
  53fc7c:	e593f018 	ldr	pc, [r3, #24]
  53fc80:	e8bd8070 	pop	{r4, r5, r6, pc}
  53fc84:	e5903000 	ldr	r3, [r0]
  53fc88:	e5935018 	ldr	r5, [r3, #24]
  53fc8c:	e1a0e00f 	mov	lr, pc
  53fc90:	e593f020 	ldr	pc, [r3, #32]
  53fc94:	e3a02000 	mov	r2, #0	; 0x0
  53fc98:	e1a01000 	mov	r1, r0
  53fc9c:	e1a00004 	mov	r0, r4
  53fca0:	e12fff35 	blx	r5
  53fca4:	e8bd8070 	pop	{r4, r5, r6, pc}
