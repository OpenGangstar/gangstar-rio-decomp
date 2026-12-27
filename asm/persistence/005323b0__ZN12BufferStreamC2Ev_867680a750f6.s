/* _ZN12BufferStreamC2Ev
 * BufferStream::BufferStream()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17527
 * Address: 0x005323b0  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:BufferStream; source candidate from embedded path
 * Source file candidate: BufferStream.cpp
 * Section: .text
 * Alias symbol indices: 17527
 * Status: analysis listing
 */

005323b0 <_ZN12BufferStreamC2Ev>:
  5323b0:	e92d4070 	push	{r4, r5, r6, lr}
  5323b4:	e59f503c 	ldr	r5, [pc, #60]	; 5323f8 <_ZN12BufferStreamC2Ev+0x48>
  5323b8:	e1a04000 	mov	r4, r0
  5323bc:	eb000fea 	bl	53636c <_ZN6StreamC2Ev>
  5323c0:	e59f2034 	ldr	r2, [pc, #52]	; 5323fc <_ZN12BufferStreamC2Ev+0x4c>
  5323c4:	e08f5005 	add	r5, pc, r5
  5323c8:	e3a03000 	mov	r3, #0	; 0x0
  5323cc:	e1a00004 	mov	r0, r4
  5323d0:	e5c4341c 	strb	r3, [r4, #1052]
  5323d4:	e7952002 	ldr	r2, [r5, r2]
  5323d8:	e5843408 	str	r3, [r4, #1032]
  5323dc:	e2822008 	add	r2, r2, #8	; 0x8
  5323e0:	e584340c 	str	r3, [r4, #1036]
  5323e4:	e5842000 	str	r2, [r4]
  5323e8:	e5843410 	str	r3, [r4, #1040]
  5323ec:	e5843414 	str	r3, [r4, #1044]
  5323f0:	e5843418 	str	r3, [r4, #1048]
  5323f4:	e8bd8070 	pop	{r4, r5, r6, pc}
  5323f8:	009530e0 	.word	0x009530e0
  5323fc:	00001858 	.word	0x00001858
