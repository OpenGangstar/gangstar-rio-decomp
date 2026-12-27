/* _ZN9GS3DStuff11getPropertyEPKvPKcPc
 * GS3DStuff::getProperty(void const*, char const*, char*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33888
 * Address: 0x003b38b0  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 33888
 * Status: analysis listing
 */

003b38b0 <_ZN9GS3DStuff11getPropertyEPKvPKcPc>:
  3b38b0:	e3500000 	cmp	r0, #0	; 0x0
  3b38b4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3b38b8:	e1a04002 	mov	r4, r2
  3b38bc:	0a000015 	beq	3b3918 <_ZN9GS3DStuff11getPropertyEPKvPKcPc+0x68>
  3b38c0:	e5906000 	ldr	r6, [r0]
  3b38c4:	e1a00006 	mov	r0, r6
  3b38c8:	ebfef68b 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  3b38cc:	e2507000 	subs	r7, r0, #0	; 0x0
  3b38d0:	0a000010 	beq	3b3918 <_ZN9GS3DStuff11getPropertyEPKvPKcPc+0x68>
  3b38d4:	e3a0103b 	mov	r1, #59	; 0x3b
  3b38d8:	ebfef69f 	bl	37135c <_ZN3glf11GlobalsBaseD1Ev-0x1ec>
  3b38dc:	e2505000 	subs	r5, r0, #0	; 0x0
  3b38e0:	0a00000e 	beq	3b3920 <_ZN9GS3DStuff11getPropertyEPKvPKcPc+0x70>
  3b38e4:	e3a0103d 	mov	r1, #61	; 0x3d
  3b38e8:	e1a00007 	mov	r0, r7
  3b38ec:	ebfef69a 	bl	37135c <_ZN3glf11GlobalsBaseD1Ev-0x1ec>
  3b38f0:	e2801001 	add	r1, r0, #1	; 0x1
  3b38f4:	e1a00004 	mov	r0, r4
  3b38f8:	e0615005 	rsb	r5, r1, r5
  3b38fc:	e0844005 	add	r4, r4, r5
  3b3900:	e1a02005 	mov	r2, r5
  3b3904:	ebfef5aa 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  3b3908:	e3a03000 	mov	r3, #0	; 0x0
  3b390c:	e3a00001 	mov	r0, #1	; 0x1
  3b3910:	e5c43001 	strb	r3, [r4, #1]
  3b3914:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3b3918:	e3a00000 	mov	r0, #0	; 0x0
  3b391c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3b3920:	e1a00007 	mov	r0, r7
  3b3924:	e3a0100a 	mov	r1, #10	; 0xa
  3b3928:	ebfef68b 	bl	37135c <_ZN3glf11GlobalsBaseD1Ev-0x1ec>
  3b392c:	e2505000 	subs	r5, r0, #0	; 0x0
  3b3930:	1affffeb 	bne	3b38e4 <_ZN9GS3DStuff11getPropertyEPKvPKcPc+0x34>
  3b3934:	e1a00006 	mov	r0, r6
  3b3938:	ebfef309 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  3b393c:	e0865000 	add	r5, r6, r0
  3b3940:	eaffffe7 	b	3b38e4 <_ZN9GS3DStuff11getPropertyEPKvPKcPc+0x34>
