/* _ZN12FlyingCamera4initEP11LevelObjecti
 * FlyingCamera::init(LevelObject*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16016
 * Address: 0x00505154  Size: 0x29c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16016
 * Status: analysis listing
 */

00505154 <_ZN12FlyingCamera4initEP11LevelObjecti>:
  505154:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  505158:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  50515c:	e1a04000 	mov	r4, r0
  505160:	e24dd08c 	sub	sp, sp, #140	; 0x8c
  505164:	e3a02000 	mov	r2, #0	; 0x0
  505168:	ebffefa9 	bl	501014 <_ZN6Camera4initEP11LevelObjecti>
  50516c:	e5946004 	ldr	r6, [r4, #4]
  505170:	e3a08000 	mov	r8, #0	; 0x0
  505174:	e59f5260 	ldr	r5, [pc, #608]	; 5053dc <_ZN12FlyingCamera4initEP11LevelObjecti+0x288>
  505178:	e1560008 	cmp	r6, r8
  50517c:	e5c48020 	strb	r8, [r4, #32]
  505180:	e08f5005 	add	r5, pc, r5
  505184:	e5c4806c 	strb	r8, [r4, #108]
  505188:	e5c4806d 	strb	r8, [r4, #109]
  50518c:	0a000088 	beq	5053b4 <_ZN12FlyingCamera4initEP11LevelObjecti+0x260>
  505190:	e5963024 	ldr	r3, [r6, #36]
  505194:	e1530008 	cmp	r3, r8
  505198:	0a000085 	beq	5053b4 <_ZN12FlyingCamera4initEP11LevelObjecti+0x260>
  50519c:	e596069c 	ldr	r0, [r6, #1692]
  5051a0:	ee070a90 	fmsr	s15, r0
  5051a4:	eef87ae7 	fsitos	s15, s15
  5051a8:	e59f3230 	ldr	r3, [pc, #560]	; 5053e0 <_ZN12FlyingCamera4initEP11LevelObjecti+0x28c>
  5051ac:	e28da004 	add	sl, sp, #4	; 0x4
  5051b0:	e5cd8044 	strb	r8, [sp, #68]
  5051b4:	e1a0000a 	mov	r0, sl
  5051b8:	e28d7084 	add	r7, sp, #132	; 0x84
  5051bc:	e7953003 	ldr	r3, [r5, r3]
  5051c0:	edc37a00 	fsts	s15, [r3]
  5051c4:	ebfbbef1 	bl	3f4d90 <_ZN6glitch4core8CMatrix4IfE12makeIdentityEv>
  5051c8:	e5cd8044 	strb	r8, [sp, #68]
  5051cc:	e59636a8 	ldr	r3, [r6, #1704]
  5051d0:	e1a0100a 	mov	r1, sl
  5051d4:	e2633000 	rsb	r3, r3, #0	; 0x0
  5051d8:	ee073a90 	fmsr	s15, r3
  5051dc:	eef87ae7 	fsitos	s15, s15
  5051e0:	e59f31fc 	ldr	r3, [pc, #508]	; 5053e4 <_ZN12FlyingCamera4initEP11LevelObjecti+0x290>
  5051e4:	e7952003 	ldr	r2, [r5, r3]
  5051e8:	e59f31f8 	ldr	r3, [pc, #504]	; 5053e8 <_ZN12FlyingCamera4initEP11LevelObjecti+0x294>
  5051ec:	edcd7a0e 	fsts	s15, [sp, #56]
  5051f0:	eeb17a67 	fnegs	s14, s15
  5051f4:	e59606a4 	ldr	r0, [r6, #1700]
  5051f8:	ee070a90 	fmsr	s15, r0
  5051fc:	e7953003 	ldr	r3, [r5, r3]
  505200:	eef87ae7 	fsitos	s15, s15
  505204:	ed827a00 	fsts	s14, [r2]
  505208:	edc37a00 	fsts	s15, [r3]
  50520c:	e5943040 	ldr	r3, [r4, #64]
  505210:	edcd7a0f 	fsts	s15, [sp, #60]
  505214:	e5930000 	ldr	r0, [r3]
  505218:	eb064b09 	bl	697e44 <_ZN6glitch5scene10ISceneNode25setRelativeTransformationERKNS_4core8CMatrix4IfEE>
  50521c:	e5968024 	ldr	r8, [r6, #36]
  505220:	e5942040 	ldr	r2, [r4, #64]
  505224:	e1a00007 	mov	r0, r7
  505228:	e5983000 	ldr	r3, [r8]
  50522c:	e5921000 	ldr	r1, [r2]
  505230:	e593a070 	ldr	sl, [r3, #112]
  505234:	eb0060f0 	bl	51d5fc <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x2740>
  505238:	e1a00008 	mov	r0, r8
  50523c:	e1a01007 	mov	r1, r7
  505240:	e12fff3a 	blx	sl
  505244:	e59d3084 	ldr	r3, [sp, #132]
  505248:	e3530000 	cmp	r3, #0	; 0x0
  50524c:	0a000003 	beq	505260 <_ZN12FlyingCamera4initEP11LevelObjecti+0x10c>
  505250:	e5932000 	ldr	r2, [r3]
  505254:	e512000c 	ldr	r0, [r2, #-12]
  505258:	e0830000 	add	r0, r3, r0
  50525c:	ebfa10de 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  505260:	e5943004 	ldr	r3, [r4, #4]
  505264:	e3a01001 	mov	r1, #1	; 0x1
  505268:	e5930024 	ldr	r0, [r3, #36]
  50526c:	eb064ea3 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  505270:	e28d0078 	add	r0, sp, #120	; 0x78
  505274:	e5941040 	ldr	r1, [r4, #64]
  505278:	ebfa2ccd 	bl	3905b4 <_ZNK6Camera6LookAt11getPositionEv>
  50527c:	eddd7a20 	flds	s15, [sp, #128]
  505280:	edc47a16 	fsts	s15, [r4, #88]
  505284:	e59636a0 	ldr	r3, [r6, #1696]
  505288:	ee083a10 	fmsr	s16, r3
  50528c:	eeb88ac8 	fsitos	s16, s16
  505290:	e596669c 	ldr	r6, [r6, #1692]
  505294:	ee076a10 	fmsr	s14, r6
  505298:	e59f314c 	ldr	r3, [pc, #332]	; 5053ec <_ZN12FlyingCamera4initEP11LevelObjecti+0x298>
  50529c:	e7953003 	ldr	r3, [r5, r3]
  5052a0:	ee687a08 	fmuls	s15, s16, s16
  5052a4:	ed838a00 	fsts	s16, [r3]
  5052a8:	eeb87ac7 	fsitos	s14, s14
  5052ac:	ee577a07 	fmscs	s15, s14, s14
  5052b0:	eeb76ae7 	fcvtds	d6, s15
  5052b4:	eeb17bc6 	fsqrtd	d7, d6
  5052b8:	eeb47b47 	fcmpd	d7, d7
  5052bc:	eef1fa10 	fmstat
  5052c0:	1a000040 	bne	5053c8 <_ZN12FlyingCamera4initEP11LevelObjecti+0x274>
  5052c4:	eef78bc7 	fcvtsd	s17, d7
  5052c8:	e28d506c 	add	r5, sp, #108	; 0x6c
  5052cc:	e5941040 	ldr	r1, [r4, #64]
  5052d0:	e1a00005 	mov	r0, r5
  5052d4:	ebfe864e 	bl	4a6c14 <_ZNK6Camera6LookAt8getFrontEv>
  5052d8:	e1a00005 	mov	r0, r5
  5052dc:	ed9f9a3d 	flds	s18, [pc, #244]
  5052e0:	ed8d9a1d 	fsts	s18, [sp, #116]
  5052e4:	ebfbbd3b 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  5052e8:	ed9d7a1b 	flds	s14, [sp, #108]
  5052ec:	eddd7a1c 	flds	s15, [sp, #112]
  5052f0:	e28d0060 	add	r0, sp, #96	; 0x60
  5052f4:	e5941040 	ldr	r1, [r4, #64]
  5052f8:	eef06a49 	fcpys	s13, s18
  5052fc:	ee486a87 	fmacs	s13, s17, s14
  505300:	ee089aa7 	fmacs	s18, s17, s15
  505304:	eeb07a66 	fcpys	s14, s13
  505308:	eddd6a1d 	flds	s13, [sp, #116]
  50530c:	ed849a14 	fsts	s18, [r4, #80]
  505310:	ee088aa6 	fmacs	s16, s17, s13
  505314:	ed847a13 	fsts	s14, [r4, #76]
  505318:	ed848a15 	fsts	s16, [r4, #84]
  50531c:	ebfa2ca4 	bl	3905b4 <_ZNK6Camera6LookAt11getPositionEv>
  505320:	edd47a13 	flds	s15, [r4, #76]
  505324:	eddd6a18 	flds	s13, [sp, #96]
  505328:	ee766aa7 	fadds	s13, s13, s15
  50532c:	ed947a14 	flds	s14, [r4, #80]
  505330:	edd47a15 	flds	s15, [r4, #84]
  505334:	ed9d6a19 	flds	s12, [sp, #100]
  505338:	e28d1054 	add	r1, sp, #84	; 0x54
  50533c:	e1a00004 	mov	r0, r4
  505340:	ee367a07 	fadds	s14, s12, s14
  505344:	edcd6a15 	fsts	s13, [sp, #84]
  505348:	eddd6a1a 	flds	s13, [sp, #104]
  50534c:	ee767aa7 	fadds	s15, s13, s15
  505350:	ed8d7a16 	fsts	s14, [sp, #88]
  505354:	edcd7a17 	fsts	s15, [sp, #92]
  505358:	ebffef53 	bl	5010ac <_ZN6Camera11setPositionERKN6glitch4core8vector3dIfEE>
  50535c:	e5943000 	ldr	r3, [r4]
  505360:	e1a00004 	mov	r0, r4
  505364:	e1a0e00f 	mov	lr, pc
  505368:	e593f008 	ldr	pc, [r3, #8]
  50536c:	e5941040 	ldr	r1, [r4, #64]
  505370:	e1a05000 	mov	r5, r0
  505374:	e28d0048 	add	r0, sp, #72	; 0x48
  505378:	ebfa2c8d 	bl	3905b4 <_ZNK6Camera6LookAt11getPositionEv>
  50537c:	ed9d7a13 	flds	s14, [sp, #76]
  505380:	edd55a02 	flds	s11, [r5, #8]
  505384:	eddd7a12 	flds	s15, [sp, #72]
  505388:	edd56a00 	flds	s13, [r5]
  50538c:	ed956a01 	flds	s12, [r5, #4]
  505390:	ee767ae7 	fsubs	s15, s13, s15
  505394:	e284005c 	add	r0, r4, #92	; 0x5c
  505398:	ee366a47 	fsubs	s12, s12, s14
  50539c:	ed9d7a14 	flds	s14, [sp, #80]
  5053a0:	edc47a17 	fsts	s15, [r4, #92]
  5053a4:	ee357ac7 	fsubs	s14, s11, s14
  5053a8:	ed846a18 	fsts	s12, [r4, #96]
  5053ac:	ed847a19 	fsts	s14, [r4, #100]
  5053b0:	ebfbbd08 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  5053b4:	eddf7a07 	flds	s15, [pc, #28]
  5053b8:	edc47a12 	fsts	s15, [r4, #72]
  5053bc:	e28dd08c 	add	sp, sp, #140	; 0x8c
  5053c0:	ecbd8b04 	vldmia	sp!, {d8-d9}
  5053c4:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  5053c8:	ec510b16 	vmov	r0, r1, d6
  5053cc:	ebf9ad45 	bl	3708e8 <_ZN3glf11GlobalsBaseD1Ev-0xc60>
  5053d0:	ec410b17 	vmov	d7, r0, r1
  5053d4:	eaffffba 	b	5052c4 <_ZN12FlyingCamera4initEP11LevelObjecti+0x170>
  5053d8:	00000000 	.word	0x00000000
  5053dc:	00980324 	.word	0x00980324
  5053e0:	00000bb0 	.word	0x00000bb0
  5053e4:	0000359c 	.word	0x0000359c
  5053e8:	000019bc 	.word	0x000019bc
  5053ec:	00002b4c 	.word	0x00002b4c
