/* _ZN10EnvZoneMgrC2Ev
 * EnvZoneMgr::EnvZoneMgr()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12277
 * Address: 0x0048913c  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZoneMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12277
 * Status: analysis listing
 */

0048913c <_ZN10EnvZoneMgrC2Ev>:
  48913c:	e59f30c0 	ldr	r3, [pc, #192]	; 489204 <_ZN10EnvZoneMgrC2Ev+0xc8>
  489140:	eddf7a2e 	flds	s15, [pc, #184]
  489144:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  489148:	edc07a0d 	fsts	s15, [r0, #52]
  48914c:	e79f3003 	ldr	r3, [pc, r3]
  489150:	edc07a0b 	fsts	s15, [r0, #44]
  489154:	e24dd00c 	sub	sp, sp, #12	; 0xc
  489158:	edc07a0c 	fsts	s15, [r0, #48]
  48915c:	e3a05000 	mov	r5, #0	; 0x0
  489160:	e580501c 	str	r5, [r0, #28]
  489164:	e5805020 	str	r5, [r0, #32]
  489168:	e1a04000 	mov	r4, r0
  48916c:	e5805024 	str	r5, [r0, #36]
  489170:	e28d6004 	add	r6, sp, #4	; 0x4
  489174:	e5805028 	str	r5, [r0, #40]
  489178:	e5830000 	str	r0, [r3]
  48917c:	eb0000a0 	bl	489404 <_ZN10EnvZoneMgr5ResetEv>
  489180:	e59f1080 	ldr	r1, [pc, #128]	; 489208 <_ZN10EnvZoneMgrC2Ev+0xcc>
  489184:	e3a020ff 	mov	r2, #255	; 0xff
  489188:	e3a03001 	mov	r3, #1	; 0x1
  48918c:	e08f1001 	add	r1, pc, r1
  489190:	e3a00058 	mov	r0, #88	; 0x58
  489194:	ebfc0c44 	bl	38c2ac <_Z11CustomAllocjPKcii>
  489198:	e1a07000 	mov	r7, r0
  48919c:	ebfffca4 	bl	488434 <_ZN12EnvZoneTweakC1Ev>
  4891a0:	e59f3064 	ldr	r3, [pc, #100]	; 48920c <_ZN10EnvZoneMgrC2Ev+0xd0>
  4891a4:	e79f3003 	ldr	r3, [pc, r3]
  4891a8:	e5837000 	str	r7, [r3]
  4891ac:	e5c45010 	strb	r5, [r4, #16]
  4891b0:	ebff312c 	bl	455668 <_ZN13CLightFactory11getInstanceEv>
  4891b4:	e59f1054 	ldr	r1, [pc, #84]	; 489210 <_ZN10EnvZoneMgrC2Ev+0xd4>
  4891b8:	e3a02001 	mov	r2, #1	; 0x1
  4891bc:	e08f1001 	add	r1, pc, r1
  4891c0:	e1a03000 	mov	r3, r0
  4891c4:	e1a00006 	mov	r0, r6
  4891c8:	ebfc1fec 	bl	391180 <_Z14ConstructScenePKcbPN6glitch7collada15CColladaFactoryE>
  4891cc:	e1a01006 	mov	r1, r6
  4891d0:	e284001c 	add	r0, r4, #28	; 0x1c
  4891d4:	ebfdb4fe 	bl	3f65d4 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEaSERKS4_>
  4891d8:	e59d3004 	ldr	r3, [sp, #4]
  4891dc:	e1530005 	cmp	r3, r5
  4891e0:	0a000003 	beq	4891f4 <_ZN10EnvZoneMgrC2Ev+0xb8>
  4891e4:	e5932000 	ldr	r2, [r3]
  4891e8:	e512000c 	ldr	r0, [r2, #-12]
  4891ec:	e0830000 	add	r0, r3, r0
  4891f0:	ebfc00f9 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4891f4:	e1a00004 	mov	r0, r4
  4891f8:	e28dd00c 	add	sp, sp, #12	; 0xc
  4891fc:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  489200:	00000000 	.word	0x00000000
  489204:	009fdadc 	.word	0x009fdadc
  489208:	008afdd4 	.word	0x008afdd4
  48920c:	009fe4f8 	.word	0x009fe4f8
  489210:	008afdec 	.word	0x008afdec
