/* _Z11isBillboardPKc
 * isBillboard(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24036
 * Address: 0x00529694  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:isBillboard
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24036
 * Status: analysis listing
 */

00529694 <_Z11isBillboardPKc>:
  529694:	e59f1034 	ldr	r1, [pc, #52]	; 5296d0 <_Z11isBillboardPKc+0x3c>
  529698:	e92d4010 	push	{r4, lr}
  52969c:	e08f1001 	add	r1, pc, r1
  5296a0:	e1a04000 	mov	r4, r0
  5296a4:	ebffffcd 	bl	5295e0 <_Z7stristrPKcS0_>
  5296a8:	e3500000 	cmp	r0, #0	; 0x0
  5296ac:	13a00001 	movne	r0, #1	; 0x1
  5296b0:	18bd8010 	popne	{r4, pc}
  5296b4:	e59f1018 	ldr	r1, [pc, #24]	; 5296d4 <_Z11isBillboardPKc+0x40>
  5296b8:	e1a00004 	mov	r0, r4
  5296bc:	e08f1001 	add	r1, pc, r1
  5296c0:	ebffffc6 	bl	5295e0 <_Z7stristrPKcS0_>
  5296c4:	e2500000 	subs	r0, r0, #0	; 0x0
  5296c8:	13a00001 	movne	r0, #1	; 0x1
  5296cc:	e8bd8010 	pop	{r4, pc}
  5296d0:	0081c7b8 	.word	0x0081c7b8
  5296d4:	0081c7a4 	.word	0x0081c7a4
