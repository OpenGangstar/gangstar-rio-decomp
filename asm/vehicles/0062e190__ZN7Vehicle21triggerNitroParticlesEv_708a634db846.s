/* _ZN7Vehicle21triggerNitroParticlesEv
 * Vehicle::triggerNitroParticles()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12989
 * Address: 0x0062e190  Size: 0x12c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 12989
 * Status: analysis listing
 */

0062e190 <_ZN7Vehicle21triggerNitroParticlesEv>:
  62e190:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  62e194:	e59037f8 	ldr	r3, [r0, #2040]
  62e198:	e24dd010 	sub	sp, sp, #16	; 0x10
  62e19c:	e1a04000 	mov	r4, r0
  62e1a0:	e3530000 	cmp	r3, #0	; 0x0
  62e1a4:	0a000001 	beq	62e1b0 <_ZN7Vehicle21triggerNitroParticlesEv+0x20>
  62e1a8:	e28dd010 	add	sp, sp, #16	; 0x10
  62e1ac:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  62e1b0:	e59032dc 	ldr	r3, [r0, #732]
  62e1b4:	e2805e7f 	add	r5, r0, #2032	; 0x7f0
  62e1b8:	e2855008 	add	r5, r5, #8	; 0x8
  62e1bc:	e3530002 	cmp	r3, #2	; 0x2
  62e1c0:	da000027 	ble	62e264 <_ZN7Vehicle21triggerNitroParticlesEv+0xd4>
  62e1c4:	e59f30dc 	ldr	r3, [pc, #220]	; 62e2a8 <_ZN7Vehicle21triggerNitroParticlesEv+0x118>
  62e1c8:	e1a00005 	mov	r0, r5
  62e1cc:	e79f3003 	ldr	r3, [pc, r3]
  62e1d0:	e5931000 	ldr	r1, [r3]
  62e1d4:	ebf6817b 	bl	3ce7c8 <_ZN11LevelObject22AttachedParticleSystem4grabEi>
  62e1d8:	e5946024 	ldr	r6, [r4, #36]
  62e1dc:	e3560000 	cmp	r6, #0	; 0x0
  62e1e0:	0a000025 	beq	62e27c <_ZN7Vehicle21triggerNitroParticlesEv+0xec>
  62e1e4:	e5963000 	ldr	r3, [r6]
  62e1e8:	e28d700c 	add	r7, sp, #12	; 0xc
  62e1ec:	e59417f8 	ldr	r1, [r4, #2040]
  62e1f0:	e1a00007 	mov	r0, r7
  62e1f4:	e5938070 	ldr	r8, [r3, #112]
  62e1f8:	eb0004c6 	bl	62f518 <_ZN10VehicleTabD0Ev+0x1148>
  62e1fc:	e1a00006 	mov	r0, r6
  62e200:	e1a01007 	mov	r1, r7
  62e204:	e12fff38 	blx	r8
  62e208:	e59d300c 	ldr	r3, [sp, #12]
  62e20c:	e3530000 	cmp	r3, #0	; 0x0
  62e210:	0a000003 	beq	62e224 <_ZN7Vehicle21triggerNitroParticlesEv+0x94>
  62e214:	e5932000 	ldr	r2, [r3]
  62e218:	e512000c 	ldr	r0, [r2, #-12]
  62e21c:	e0830000 	add	r0, r3, r0
  62e220:	ebf56ced 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  62e224:	e59437f8 	ldr	r3, [r4, #2040]
  62e228:	eddf7a1d 	flds	s15, [pc, #116]
  62e22c:	e1a0100d 	mov	r1, sp
  62e230:	e1a00003 	mov	r0, r3
  62e234:	e5933000 	ldr	r3, [r3]
  62e238:	e59330a8 	ldr	r3, [r3, #168]
  62e23c:	edcd7a02 	fsts	s15, [sp, #8]
  62e240:	edcd7a00 	fsts	s15, [sp]
  62e244:	edcd7a01 	fsts	s15, [sp, #4]
  62e248:	e12fff33 	blx	r3
  62e24c:	e3a01001 	mov	r1, #1	; 0x1
  62e250:	e1a00005 	mov	r0, r5
  62e254:	e5c41804 	strb	r1, [r4, #2052]
  62e258:	e3a02000 	mov	r2, #0	; 0x0
  62e25c:	ebf682d4 	bl	3cedb4 <_ZN11LevelObject16startParticlesFXERNS_22AttachedParticleSystemEbb>
  62e260:	eaffffd0 	b	62e1a8 <_ZN7Vehicle21triggerNitroParticlesEv+0x18>
  62e264:	e59f3040 	ldr	r3, [pc, #64]	; 62e2ac <_ZN7Vehicle21triggerNitroParticlesEv+0x11c>
  62e268:	e1a00005 	mov	r0, r5
  62e26c:	e79f3003 	ldr	r3, [pc, r3]
  62e270:	e5931000 	ldr	r1, [r3]
  62e274:	ebf68153 	bl	3ce7c8 <_ZN11LevelObject22AttachedParticleSystem4grabEi>
  62e278:	eaffffd6 	b	62e1d8 <_ZN7Vehicle21triggerNitroParticlesEv+0x48>
  62e27c:	e59f002c 	ldr	r0, [pc, #44]	; 62e2b0 <_ZN7Vehicle21triggerNitroParticlesEv+0x120>
  62e280:	e3a010a6 	mov	r1, #166	; 0xa6
  62e284:	e59f2028 	ldr	r2, [pc, #40]	; 62e2b4 <_ZN7Vehicle21triggerNitroParticlesEv+0x124>
  62e288:	e59f3028 	ldr	r3, [pc, #40]	; 62e2b8 <_ZN7Vehicle21triggerNitroParticlesEv+0x128>
  62e28c:	e08f0000 	add	r0, pc, r0
  62e290:	e08f2002 	add	r2, pc, r2
  62e294:	e08f3003 	add	r3, pc, r3
  62e298:	ebf50c38 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  62e29c:	e5946024 	ldr	r6, [r4, #36]
  62e2a0:	eaffffcf 	b	62e1e4 <_ZN7Vehicle21triggerNitroParticlesEv+0x54>
  62e2a4:	00000000 	.word	0x00000000
  62e2a8:	0085a370 	.word	0x0085a370
  62e2ac:	0085ac04 	.word	0x0085ac04
  62e2b0:	006fbb08 	.word	0x006fbb08
  62e2b4:	00727a40 	.word	0x00727a40
  62e2b8:	006fbb3c 	.word	0x006fbb3c
