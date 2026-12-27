/* _ZNK16SceneNodeManager9getPoolIDEPKc
 * SceneNodeManager::getPoolID(char const*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10962
 * Address: 0x003e6168  Size: 0x140
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneNodeManager; source candidate from embedded path
 * Source file candidate: SceneNodeManager.cpp
 * Section: .text
 * Alias symbol indices: 10962
 * Status: analysis listing
 */

003e6168 <_ZNK16SceneNodeManager9getPoolIDEPKc>:
  3e6168:	e59f2124 	ldr	r2, [pc, #292]	; 3e6294 <_ZNK16SceneNodeManager9getPoolIDEPKc+0x12c>
  3e616c:	e3073abc 	movw	r3, #31420	; 0x7abc
  3e6170:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3e6174:	e79f2002 	ldr	r2, [pc, r2]
  3e6178:	e3403001 	movt	r3, #1	; 0x1
  3e617c:	e24dd010 	sub	sp, sp, #16	; 0x10
  3e6180:	e5922000 	ldr	r2, [r2]
  3e6184:	e1a05000 	mov	r5, r0
  3e6188:	e1a06001 	mov	r6, r1
  3e618c:	e7923003 	ldr	r3, [r2, r3]
  3e6190:	e593402c 	ldr	r4, [r3, #44]
  3e6194:	e3540000 	cmp	r4, #0	; 0x0
  3e6198:	0a000024 	beq	3e6230 <_ZNK16SceneNodeManager9getPoolIDEPKc+0xc8>
  3e619c:	e2840004 	add	r0, r4, #4	; 0x4
  3e61a0:	e3a01001 	mov	r1, #1	; 0x1
  3e61a4:	ebfe82a5 	bl	386c40 <__aeabi_uwrite8+0x610>
  3e61a8:	e5943000 	ldr	r3, [r4]
  3e61ac:	e28d7008 	add	r7, sp, #8	; 0x8
  3e61b0:	e1a01006 	mov	r1, r6
  3e61b4:	e28d200c 	add	r2, sp, #12	; 0xc
  3e61b8:	e1a00007 	mov	r0, r7
  3e61bc:	e5936038 	ldr	r6, [r3, #56]
  3e61c0:	eb00385f 	bl	3f4344 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEEC1EPKcRKS6_>
  3e61c4:	e1a02007 	mov	r2, r7
  3e61c8:	e1a01004 	mov	r1, r4
  3e61cc:	e28d0004 	add	r0, sp, #4	; 0x4
  3e61d0:	e12fff36 	blx	r6
  3e61d4:	e1a00005 	mov	r0, r5
  3e61d8:	e59d1004 	ldr	r1, [sp, #4]
  3e61dc:	ebfffda0 	bl	3e5864 <_ZNK16SceneNodeManager3crcEPKc>
  3e61e0:	e59d7004 	ldr	r7, [sp, #4]
  3e61e4:	e59f30ac 	ldr	r3, [pc, #172]	; 3e6298 <_ZNK16SceneNodeManager9getPoolIDEPKc+0x130>
  3e61e8:	e247700c 	sub	r7, r7, #12	; 0xc
  3e61ec:	e79f6003 	ldr	r6, [pc, r3]
  3e61f0:	e1570006 	cmp	r7, r6
  3e61f4:	e1a08000 	mov	r8, r0
  3e61f8:	1a000015 	bne	3e6254 <_ZNK16SceneNodeManager9getPoolIDEPKc+0xec>
  3e61fc:	e59d7008 	ldr	r7, [sp, #8]
  3e6200:	e247700c 	sub	r7, r7, #12	; 0xc
  3e6204:	e1570006 	cmp	r7, r6
  3e6208:	1a000019 	bne	3e6274 <_ZNK16SceneNodeManager9getPoolIDEPKc+0x10c>
  3e620c:	e1a01008 	mov	r1, r8
  3e6210:	e1a00005 	mov	r0, r5
  3e6214:	eb000023 	bl	3e62a8 <_ZNK16SceneNodeManager9getPoolIDEi>
  3e6218:	e1a05000 	mov	r5, r0
  3e621c:	e1a00004 	mov	r0, r4
  3e6220:	ebfe8ced 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3e6224:	e1a00005 	mov	r0, r5
  3e6228:	e28dd010 	add	sp, sp, #16	; 0x10
  3e622c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3e6230:	e59f0064 	ldr	r0, [pc, #100]	; 3e629c <_ZNK16SceneNodeManager9getPoolIDEPKc+0x134>
  3e6234:	e3a010a6 	mov	r1, #166	; 0xa6
  3e6238:	e59f2060 	ldr	r2, [pc, #96]	; 3e62a0 <_ZNK16SceneNodeManager9getPoolIDEPKc+0x138>
  3e623c:	e59f3060 	ldr	r3, [pc, #96]	; 3e62a4 <_ZNK16SceneNodeManager9getPoolIDEPKc+0x13c>
  3e6240:	e08f0000 	add	r0, pc, r0
  3e6244:	e08f2002 	add	r2, pc, r2
  3e6248:	e08f3003 	add	r3, pc, r3
  3e624c:	ebfe2c4b 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3e6250:	eaffffd4 	b	3e61a8 <_ZNK16SceneNodeManager9getPoolIDEPKc+0x40>
  3e6254:	e2870008 	add	r0, r7, #8	; 0x8
  3e6258:	e3e01000 	mvn	r1, #0	; 0x0
  3e625c:	eb22771f 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3e6260:	e3500000 	cmp	r0, #0	; 0x0
  3e6264:	caffffe4 	bgt	3e61fc <_ZNK16SceneNodeManager9getPoolIDEPKc+0x94>
  3e6268:	e1a00007 	mov	r0, r7
  3e626c:	ebfe98a2 	bl	38c4fc <_Z10GlitchFreePv>
  3e6270:	eaffffe1 	b	3e61fc <_ZNK16SceneNodeManager9getPoolIDEPKc+0x94>
  3e6274:	e2870008 	add	r0, r7, #8	; 0x8
  3e6278:	e3e01000 	mvn	r1, #0	; 0x0
  3e627c:	eb227717 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3e6280:	e3500000 	cmp	r0, #0	; 0x0
  3e6284:	caffffe0 	bgt	3e620c <_ZNK16SceneNodeManager9getPoolIDEPKc+0xa4>
  3e6288:	e1a00007 	mov	r0, r7
  3e628c:	ebfe989a 	bl	38c4fc <_Z10GlitchFreePv>
  3e6290:	eaffffdd 	b	3e620c <_ZNK16SceneNodeManager9getPoolIDEPKc+0xa4>
  3e6294:	00aa3b10 	.word	0x00aa3b10
  3e6298:	00aa1d2c 	.word	0x00aa1d2c
  3e629c:	00943b54 	.word	0x00943b54
  3e62a0:	0094fbe0 	.word	0x0094fbe0
  3e62a4:	00943b88 	.word	0x00943b88
