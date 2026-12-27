/* _ZN12BufferStream5CloseEv
 * BufferStream::Close()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34171
 * Address: 0x0053273c  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:BufferStream; source candidate from embedded path
 * Source file candidate: BufferStream.cpp
 * Section: .text
 * Alias symbol indices: 34171
 * Status: analysis listing
 */

0053273c <_ZN12BufferStream5CloseEv>:
  53273c:	e92d4070 	push	{r4, r5, r6, lr}
  532740:	e5d0341c 	ldrb	r3, [r0, #1052]
  532744:	e1a04000 	mov	r4, r0
  532748:	e3530000 	cmp	r3, #0	; 0x0
  53274c:	0a00000c 	beq	532784 <_ZN12BufferStream5CloseEv+0x48>
  532750:	e590040c 	ldr	r0, [r0, #1036]
  532754:	e3500000 	cmp	r0, #0	; 0x0
  532758:	02845005 	addeq	r5, r4, #5	; 0x5
  53275c:	0a000003 	beq	532770 <_ZN12BufferStream5CloseEv+0x34>
  532760:	e2845005 	add	r5, r4, #5	; 0x5
  532764:	e1500005 	cmp	r0, r5
  532768:	0a000000 	beq	532770 <_ZN12BufferStream5CloseEv+0x34>
  53276c:	ebf967be 	bl	38c66c <_ZdaPv>
  532770:	e3a03000 	mov	r3, #0	; 0x0
  532774:	e584540c 	str	r5, [r4, #1036]
  532778:	e5843410 	str	r3, [r4, #1040]
  53277c:	e3a03b01 	mov	r3, #1024	; 0x400
  532780:	e5843414 	str	r3, [r4, #1044]
  532784:	e3a03000 	mov	r3, #0	; 0x0
  532788:	e5c43004 	strb	r3, [r4, #4]
  53278c:	e8bd8070 	pop	{r4, r5, r6, pc}
