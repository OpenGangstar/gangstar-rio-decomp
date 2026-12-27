/* _ZN10EnvZoneMgrC1Ev
 * EnvZoneMgr::EnvZoneMgr()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36251
 * Address: 0x00489214  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZoneMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 36251
 * Status: analysis listing
 */

00489214 <_ZN10EnvZoneMgrC1Ev>:
  489214:	e59f30c0 	ldr	r3, [pc, #192]	; 4892dc <_ZN10EnvZoneMgrC1Ev+0xc8>
  489218:	eddf7a2e 	flds	s15, [pc, #184]
  48921c:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  489220:	edc07a0d 	fsts	s15, [r0, #52]
  489224:	e79f3003 	ldr	r3, [pc, r3]
  489228:	edc07a0b 	fsts	s15, [r0, #44]
  48922c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  489230:	edc07a0c 	fsts	s15, [r0, #48]
  489234:	e3a05000 	mov	r5, #0	; 0x0
  489238:	e580501c 	str	r5, [r0, #28]
  48923c:	e5805020 	str	r5, [r0, #32]
  489240:	e1a04000 	mov	r4, r0
  489244:	e5805024 	str	r5, [r0, #36]
  489248:	e28d6004 	add	r6, sp, #4	; 0x4
  48924c:	e5805028 	str	r5, [r0, #40]
  489250:	e5830000 	str	r0, [r3]
  489254:	eb00006a 	bl	489404 <_ZN10EnvZoneMgr5ResetEv>
  489258:	e59f1080 	ldr	r1, [pc, #128]	; 4892e0 <_ZN10EnvZoneMgrC1Ev+0xcc>
  48925c:	e3a020ff 	mov	r2, #255	; 0xff
  489260:	e3a03001 	mov	r3, #1	; 0x1
  489264:	e08f1001 	add	r1, pc, r1
  489268:	e3a00058 	mov	r0, #88	; 0x58
  48926c:	ebfc0c0e 	bl	38c2ac <_Z11CustomAllocjPKcii>
  489270:	e1a07000 	mov	r7, r0
  489274:	ebfffc6e 	bl	488434 <_ZN12EnvZoneTweakC1Ev>
  489278:	e59f3064 	ldr	r3, [pc, #100]	; 4892e4 <_ZN10EnvZoneMgrC1Ev+0xd0>
  48927c:	e79f3003 	ldr	r3, [pc, r3]
  489280:	e5837000 	str	r7, [r3]
  489284:	e5c45010 	strb	r5, [r4, #16]
  489288:	ebff30f6 	bl	455668 <_ZN13CLightFactory11getInstanceEv>
  48928c:	e59f1054 	ldr	r1, [pc, #84]	; 4892e8 <_ZN10EnvZoneMgrC1Ev+0xd4>
  489290:	e3a02001 	mov	r2, #1	; 0x1
  489294:	e08f1001 	add	r1, pc, r1
  489298:	e1a03000 	mov	r3, r0
  48929c:	e1a00006 	mov	r0, r6
  4892a0:	ebfc1fb6 	bl	391180 <_Z14ConstructScenePKcbPN6glitch7collada15CColladaFactoryE>
  4892a4:	e1a01006 	mov	r1, r6
  4892a8:	e284001c 	add	r0, r4, #28	; 0x1c
  4892ac:	ebfdb4c8 	bl	3f65d4 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEaSERKS4_>
  4892b0:	e59d3004 	ldr	r3, [sp, #4]
  4892b4:	e1530005 	cmp	r3, r5
  4892b8:	0a000003 	beq	4892cc <_ZN10EnvZoneMgrC1Ev+0xb8>
  4892bc:	e5932000 	ldr	r2, [r3]
  4892c0:	e512000c 	ldr	r0, [r2, #-12]
  4892c4:	e0830000 	add	r0, r3, r0
  4892c8:	ebfc00c3 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4892cc:	e1a00004 	mov	r0, r4
  4892d0:	e28dd00c 	add	sp, sp, #12	; 0xc
  4892d4:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4892d8:	00000000 	.word	0x00000000
  4892dc:	009fda04 	.word	0x009fda04
  4892e0:	008afcfc 	.word	0x008afcfc
  4892e4:	009fe420 	.word	0x009fe420
  4892e8:	008afd14 	.word	0x008afd14
