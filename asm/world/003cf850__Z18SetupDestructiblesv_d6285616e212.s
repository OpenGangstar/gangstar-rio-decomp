/* _Z18SetupDestructiblesv
 * SetupDestructibles()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6890
 * Address: 0x003cf850  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SetupDestructibles
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6890
 * Status: analysis listing
 */

003cf850 <_Z18SetupDestructiblesv>:
  3cf850:	e59f0060 	ldr	r0, [pc, #96]	; 3cf8b8 <_Z18SetupDestructiblesv+0x68>
  3cf854:	e92d0030 	push	{r4, r5}
  3cf858:	e59f505c 	ldr	r5, [pc, #92]	; 3cf8bc <_Z18SetupDestructiblesv+0x6c>
  3cf85c:	e08f0000 	add	r0, pc, r0
  3cf860:	e7903005 	ldr	r3, [r0, r5]
  3cf864:	e5933000 	ldr	r3, [r3]
  3cf868:	e3730001 	cmn	r3, #1	; 0x1
  3cf86c:	0a000001 	beq	3cf878 <_Z18SetupDestructiblesv+0x28>
  3cf870:	e8bd0030 	pop	{r4, r5}
  3cf874:	e12fff1e 	bx	lr
  3cf878:	e59f2040 	ldr	r2, [pc, #64]	; 3cf8c0 <_Z18SetupDestructiblesv+0x70>
  3cf87c:	e3a03000 	mov	r3, #0	; 0x0
  3cf880:	e59f103c 	ldr	r1, [pc, #60]	; 3cf8c4 <_Z18SetupDestructiblesv+0x74>
  3cf884:	e3a04f5b 	mov	r4, #364	; 0x16c
  3cf888:	e7902002 	ldr	r2, [r0, r2]
  3cf88c:	e790c001 	ldr	ip, [r0, r1]
  3cf890:	e2422004 	sub	r2, r2, #4	; 0x4
  3cf894:	e021c394 	mla	r1, r4, r3, ip
  3cf898:	e2833001 	add	r3, r3, #1	; 0x1
  3cf89c:	e353000a 	cmp	r3, #10	; 0xa
  3cf8a0:	e5a21004 	str	r1, [r2, #4]!
  3cf8a4:	1afffffa 	bne	3cf894 <_Z18SetupDestructiblesv+0x44>
  3cf8a8:	e7903005 	ldr	r3, [r0, r5]
  3cf8ac:	e3a02000 	mov	r2, #0	; 0x0
  3cf8b0:	e5832000 	str	r2, [r3]
  3cf8b4:	eaffffed 	b	3cf870 <_Z18SetupDestructiblesv+0x20>
  3cf8b8:	00ab5c48 	.word	0x00ab5c48
  3cf8bc:	00002cec 	.word	0x00002cec
  3cf8c0:	000035fc 	.word	0x000035fc
  3cf8c4:	00001134 	.word	0x00001134
