/* _ZN3NPC13dropSceneNodeEv
 * NPC::dropSceneNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22502
 * Address: 0x004a7330  Size: 0xa8
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22502
 * Status: analysis listing
 */

004a7330 <_ZN3NPC13dropSceneNodeEv>:
  4a7330:	e92d4070 	push	{r4, r5, r6, lr}
  4a7334:	e5905024 	ldr	r5, [r0, #36]
  4a7338:	e24dd008 	sub	sp, sp, #8	; 0x8
  4a733c:	e1a04000 	mov	r4, r0
  4a7340:	e3550000 	cmp	r5, #0	; 0x0
  4a7344:	0a000015 	beq	4a73a0 <_ZN3NPC13dropSceneNodeEv+0x70>
  4a7348:	e5903438 	ldr	r3, [r0, #1080]
  4a734c:	e5952000 	ldr	r2, [r5]
  4a7350:	e3530000 	cmp	r3, #0	; 0x0
  4a7354:	e5926070 	ldr	r6, [r2, #112]
  4a7358:	e58d3004 	str	r3, [sp, #4]
  4a735c:	0a000005 	beq	4a7378 <_ZN3NPC13dropSceneNodeEv+0x48>
  4a7360:	e5932000 	ldr	r2, [r3]
  4a7364:	e3a01001 	mov	r1, #1	; 0x1
  4a7368:	e512000c 	ldr	r0, [r2, #-12]
  4a736c:	e2800004 	add	r0, r0, #4	; 0x4
  4a7370:	e0830000 	add	r0, r3, r0
  4a7374:	ebfb7e31 	bl	386c40 <__aeabi_uwrite8+0x610>
  4a7378:	e1a00005 	mov	r0, r5
  4a737c:	e28d1004 	add	r1, sp, #4	; 0x4
  4a7380:	e12fff36 	blx	r6
  4a7384:	e59d3004 	ldr	r3, [sp, #4]
  4a7388:	e3530000 	cmp	r3, #0	; 0x0
  4a738c:	0a000003 	beq	4a73a0 <_ZN3NPC13dropSceneNodeEv+0x70>
  4a7390:	e5932000 	ldr	r2, [r3]
  4a7394:	e512000c 	ldr	r0, [r2, #-12]
  4a7398:	e0830000 	add	r0, r3, r0
  4a739c:	ebfb888e 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4a73a0:	e1a00004 	mov	r0, r4
  4a73a4:	ebfc9511 	bl	3cc7f0 <_ZN11LevelObject13dropSceneNodeEv>
  4a73a8:	e3a03000 	mov	r3, #0	; 0x0
  4a73ac:	e5843a5c 	str	r3, [r4, #2652]
  4a73b0:	e5843430 	str	r3, [r4, #1072]
  4a73b4:	e5843438 	str	r3, [r4, #1080]
  4a73b8:	e584343c 	str	r3, [r4, #1084]
  4a73bc:	e5843440 	str	r3, [r4, #1088]
  4a73c0:	e5843444 	str	r3, [r4, #1092]
  4a73c4:	e5843448 	str	r3, [r4, #1096]
  4a73c8:	e584344c 	str	r3, [r4, #1100]
  4a73cc:	e5843a60 	str	r3, [r4, #2656]
  4a73d0:	e28dd008 	add	sp, sp, #8	; 0x8
  4a73d4:	e8bd8070 	pop	{r4, r5, r6, pc}
