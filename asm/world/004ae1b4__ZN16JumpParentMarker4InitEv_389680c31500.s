/* _ZN16JumpParentMarker4InitEv
 * JumpParentMarker::Init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20943
 * Address: 0x004ae1b4  Size: 0x128
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:JumpParentMarker
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20943
 * Status: analysis listing
 */

004ae1b4 <_ZN16JumpParentMarker4InitEv>:
  4ae1b4:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4ae1b8:	e59f4108 	ldr	r4, [pc, #264]	; 4ae2c8 <_ZN16JumpParentMarker4InitEv+0x114>
  4ae1bc:	e59f8108 	ldr	r8, [pc, #264]	; 4ae2cc <_ZN16JumpParentMarker4InitEv+0x118>
  4ae1c0:	e3a02000 	mov	r2, #0	; 0x0
  4ae1c4:	e08f4004 	add	r4, pc, r4
  4ae1c8:	e59fa100 	ldr	sl, [pc, #256]	; 4ae2d0 <_ZN16JumpParentMarker4InitEv+0x11c>
  4ae1cc:	e3a01002 	mov	r1, #2	; 0x2
  4ae1d0:	e7943008 	ldr	r3, [r4, r8]
  4ae1d4:	e794000a 	ldr	r0, [r4, sl]
  4ae1d8:	e5832000 	str	r2, [r3]
  4ae1dc:	eb04bebf 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  4ae1e0:	e2505000 	subs	r5, r0, #0	; 0x0
  4ae1e4:	0a00001b 	beq	4ae258 <_ZN16JumpParentMarker4InitEv+0xa4>
  4ae1e8:	e3007123 	movw	r7, #291	; 0x123
  4ae1ec:	ea000002 	b	4ae1fc <_ZN16JumpParentMarker4InitEv+0x48>
  4ae1f0:	e3560000 	cmp	r6, #0	; 0x0
  4ae1f4:	e1a05006 	mov	r5, r6
  4ae1f8:	0a000016 	beq	4ae258 <_ZN16JumpParentMarker4InitEv+0xa4>
  4ae1fc:	e5953050 	ldr	r3, [r5, #80]
  4ae200:	e5956014 	ldr	r6, [r5, #20]
  4ae204:	e1530007 	cmp	r3, r7
  4ae208:	1afffff8 	bne	4ae1f0 <_ZN16JumpParentMarker4InitEv+0x3c>
  4ae20c:	e1a00005 	mov	r0, r5
  4ae210:	ebfffc6e 	bl	4ad3d0 <_ZN16JumpParentMarker13setupChildrenEv>
  4ae214:	e794900a 	ldr	r9, [r4, sl]
  4ae218:	e1a01005 	mov	r1, r5
  4ae21c:	e1a00009 	mov	r0, r9
  4ae220:	eb04bcf9 	bl	5dd60c <_ZN17GameObjectManager6RemoveEP11LevelObject>
  4ae224:	e3a02000 	mov	r2, #0	; 0x0
  4ae228:	e1a01005 	mov	r1, r5
  4ae22c:	e1a00009 	mov	r0, r9
  4ae230:	eb04be88 	bl	5ddc58 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  4ae234:	e5953098 	ldr	r3, [r5, #152]
  4ae238:	e1a05006 	mov	r5, r6
  4ae23c:	e3530000 	cmp	r3, #0	; 0x0
  4ae240:	c7943008 	ldrgt	r3, [r4, r8]
  4ae244:	c5932000 	ldrgt	r2, [r3]
  4ae248:	c2822001 	addgt	r2, r2, #1	; 0x1
  4ae24c:	c5832000 	strgt	r2, [r3]
  4ae250:	e3560000 	cmp	r6, #0	; 0x0
  4ae254:	1affffe8 	bne	4ae1fc <_ZN16JumpParentMarker4InitEv+0x48>
  4ae258:	e7945008 	ldr	r5, [r4, r8]
  4ae25c:	e3a020c1 	mov	r2, #193	; 0xc1
  4ae260:	e59f106c 	ldr	r1, [pc, #108]	; 4ae2d4 <_ZN16JumpParentMarker4InitEv+0x120>
  4ae264:	e3a03002 	mov	r3, #2	; 0x2
  4ae268:	e08f1001 	add	r1, pc, r1
  4ae26c:	e5950000 	ldr	r0, [r5]
  4ae270:	ebfb780d 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4ae274:	e59f105c 	ldr	r1, [pc, #92]	; 4ae2d8 <_ZN16JumpParentMarker4InitEv+0x124>
  4ae278:	e5952000 	ldr	r2, [r5]
  4ae27c:	e7943001 	ldr	r3, [r4, r1]
  4ae280:	e3520000 	cmp	r2, #0	; 0x0
  4ae284:	e5830000 	str	r0, [r3]
  4ae288:	d8bd87f0 	pople	{r4, r5, r6, r7, r8, r9, sl, pc}
  4ae28c:	e3a03000 	mov	r3, #0	; 0x0
  4ae290:	e1a0c003 	mov	ip, r3
  4ae294:	e7c0c003 	strb	ip, [r0, r3]
  4ae298:	e2833001 	add	r3, r3, #1	; 0x1
  4ae29c:	e5952000 	ldr	r2, [r5]
  4ae2a0:	e1520003 	cmp	r2, r3
  4ae2a4:	d8bd87f0 	pople	{r4, r5, r6, r7, r8, r9, sl, pc}
  4ae2a8:	e7942001 	ldr	r2, [r4, r1]
  4ae2ac:	e5920000 	ldr	r0, [r2]
  4ae2b0:	e7c0c003 	strb	ip, [r0, r3]
  4ae2b4:	e2833001 	add	r3, r3, #1	; 0x1
  4ae2b8:	e5952000 	ldr	r2, [r5]
  4ae2bc:	e1520003 	cmp	r2, r3
  4ae2c0:	cafffff8 	bgt	4ae2a8 <_ZN16JumpParentMarker4InitEv+0xf4>
  4ae2c4:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4ae2c8:	009d72e0 	.word	0x009d72e0
  4ae2cc:	0000294c 	.word	0x0000294c
  4ae2d0:	00003600 	.word	0x00003600
  4ae2d4:	0088cac4 	.word	0x0088cac4
  4ae2d8:	00002cac 	.word	0x00002cac
