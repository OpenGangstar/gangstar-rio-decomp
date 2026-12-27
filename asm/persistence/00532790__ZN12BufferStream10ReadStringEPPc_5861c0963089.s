/* _ZN12BufferStream10ReadStringEPPc
 * BufferStream::ReadString(char**)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25113
 * Address: 0x00532790  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:BufferStream; source candidate from embedded path
 * Source file candidate: BufferStream.cpp
 * Section: .text
 * Alias symbol indices: 25113
 * Status: analysis listing
 */

00532790 <_ZN12BufferStream10ReadStringEPPc>:
  532790:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  532794:	e1a04000 	mov	r4, r0
  532798:	e590c40c 	ldr	ip, [r0, #1036]
  53279c:	e1a07001 	mov	r7, r1
  5327a0:	e5900418 	ldr	r0, [r0, #1048]
  5327a4:	e3002167 	movw	r2, #359	; 0x167
  5327a8:	e59f1050 	ldr	r1, [pc, #80]	; 532800 <_ZN12BufferStream10ReadStringEPPc+0x70>
  5327ac:	e3a03002 	mov	r3, #2	; 0x2
  5327b0:	e19c60d0 	ldrsb	r6, [ip, r0]
  5327b4:	e08f1001 	add	r1, pc, r1
  5327b8:	e2865001 	add	r5, r6, #1	; 0x1
  5327bc:	e1a00005 	mov	r0, r5
  5327c0:	ebf966b9 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5327c4:	e1a02006 	mov	r2, r6
  5327c8:	e5870000 	str	r0, [r7]
  5327cc:	e5943418 	ldr	r3, [r4, #1048]
  5327d0:	e594140c 	ldr	r1, [r4, #1036]
  5327d4:	e2833001 	add	r3, r3, #1	; 0x1
  5327d8:	e0811003 	add	r1, r1, r3
  5327dc:	ebf8f9f4 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  5327e0:	e5973000 	ldr	r3, [r7]
  5327e4:	e3a02000 	mov	r2, #0	; 0x0
  5327e8:	e1a00005 	mov	r0, r5
  5327ec:	e7c32006 	strb	r2, [r3, r6]
  5327f0:	e5943418 	ldr	r3, [r4, #1048]
  5327f4:	e0835005 	add	r5, r3, r5
  5327f8:	e5845418 	str	r5, [r4, #1048]
  5327fc:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  532800:	00813a54 	.word	0x00813a54
