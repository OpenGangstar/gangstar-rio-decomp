/* _Z19UpdateDestructiblesi
 * UpdateDestructibles(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27152
 * Address: 0x003cf9d8  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:UpdateDestructibles
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27152
 * Status: analysis listing
 */

003cf9d8 <_Z19UpdateDestructiblesi>:
  3cf9d8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3cf9dc:	e59f6050 	ldr	r6, [pc, #80]	; 3cfa34 <_Z19UpdateDestructiblesi+0x5c>
  3cf9e0:	e59f7050 	ldr	r7, [pc, #80]	; 3cfa38 <_Z19UpdateDestructiblesi+0x60>
  3cf9e4:	e1a08000 	mov	r8, r0
  3cf9e8:	e08f6006 	add	r6, pc, r6
  3cf9ec:	ebffff97 	bl	3cf850 <_Z18SetupDestructiblesv>
  3cf9f0:	e7963007 	ldr	r3, [r6, r7]
  3cf9f4:	e5933000 	ldr	r3, [r3]
  3cf9f8:	e3530000 	cmp	r3, #0	; 0x0
  3cf9fc:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  3cfa00:	e59f5034 	ldr	r5, [pc, #52]	; 3cfa3c <_Z19UpdateDestructiblesi+0x64>
  3cfa04:	e3a04000 	mov	r4, #0	; 0x0
  3cfa08:	e7965005 	ldr	r5, [r6, r5]
  3cfa0c:	e2455004 	sub	r5, r5, #4	; 0x4
  3cfa10:	e5b50004 	ldr	r0, [r5, #4]!
  3cfa14:	e1a01008 	mov	r1, r8
  3cfa18:	eb000727 	bl	3d16bc <_ZN16DestructibleInfo6updateEj>
  3cfa1c:	e7963007 	ldr	r3, [r6, r7]
  3cfa20:	e2844001 	add	r4, r4, #1	; 0x1
  3cfa24:	e5933000 	ldr	r3, [r3]
  3cfa28:	e1530004 	cmp	r3, r4
  3cfa2c:	8afffff7 	bhi	3cfa10 <_Z19UpdateDestructiblesi+0x38>
  3cfa30:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3cfa34:	00ab5abc 	.word	0x00ab5abc
  3cfa38:	00002cec 	.word	0x00002cec
  3cfa3c:	000035fc 	.word	0x000035fc
