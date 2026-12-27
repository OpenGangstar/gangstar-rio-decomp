/* _ZN7Vehicle24triggerHeavyHitParticlesEv
 * Vehicle::triggerHeavyHitParticles()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4585
 * Address: 0x0062e09c  Size: 0xf4
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 4585
 * Status: analysis listing
 */

0062e09c <_ZN7Vehicle24triggerHeavyHitParticlesEv>:
  62e09c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  62e0a0:	e5903808 	ldr	r3, [r0, #2056]
  62e0a4:	e24dd010 	sub	sp, sp, #16	; 0x10
  62e0a8:	e1a04000 	mov	r4, r0
  62e0ac:	e3530000 	cmp	r3, #0	; 0x0
  62e0b0:	0a000001 	beq	62e0bc <_ZN7Vehicle24triggerHeavyHitParticlesEv+0x20>
  62e0b4:	e28dd010 	add	sp, sp, #16	; 0x10
  62e0b8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  62e0bc:	e59f30bc 	ldr	r3, [pc, #188]	; 62e180 <_ZN7Vehicle24triggerHeavyHitParticlesEv+0xe4>
  62e0c0:	e2805b02 	add	r5, r0, #2048	; 0x800
  62e0c4:	e2855008 	add	r5, r5, #8	; 0x8
  62e0c8:	e79f3003 	ldr	r3, [pc, r3]
  62e0cc:	e1a00005 	mov	r0, r5
  62e0d0:	e5931000 	ldr	r1, [r3]
  62e0d4:	ebf681bb 	bl	3ce7c8 <_ZN11LevelObject22AttachedParticleSystem4grabEi>
  62e0d8:	e5946024 	ldr	r6, [r4, #36]
  62e0dc:	e3560000 	cmp	r6, #0	; 0x0
  62e0e0:	0a00001b 	beq	62e154 <_ZN7Vehicle24triggerHeavyHitParticlesEv+0xb8>
  62e0e4:	e5963000 	ldr	r3, [r6]
  62e0e8:	e28d700c 	add	r7, sp, #12	; 0xc
  62e0ec:	e5941808 	ldr	r1, [r4, #2056]
  62e0f0:	e1a00007 	mov	r0, r7
  62e0f4:	e5938070 	ldr	r8, [r3, #112]
  62e0f8:	eb000506 	bl	62f518 <_ZN10VehicleTabD0Ev+0x1148>
  62e0fc:	e1a01007 	mov	r1, r7
  62e100:	e1a00006 	mov	r0, r6
  62e104:	e12fff38 	blx	r8
  62e108:	e1a00007 	mov	r0, r7
  62e10c:	ebf71aeb 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  62e110:	e5943808 	ldr	r3, [r4, #2056]
  62e114:	eddf7a18 	flds	s15, [pc, #96]
  62e118:	e1a0100d 	mov	r1, sp
  62e11c:	e1a00003 	mov	r0, r3
  62e120:	e5933000 	ldr	r3, [r3]
  62e124:	e59330a8 	ldr	r3, [r3, #168]
  62e128:	edcd7a02 	fsts	s15, [sp, #8]
  62e12c:	edcd7a00 	fsts	s15, [sp]
  62e130:	edcd7a01 	fsts	s15, [sp, #4]
  62e134:	e12fff33 	blx	r3
  62e138:	e3a01000 	mov	r1, #0	; 0x0
  62e13c:	e3a03001 	mov	r3, #1	; 0x1
  62e140:	e1a00005 	mov	r0, r5
  62e144:	e5c43814 	strb	r3, [r4, #2068]
  62e148:	e1a02001 	mov	r2, r1
  62e14c:	ebf68318 	bl	3cedb4 <_ZN11LevelObject16startParticlesFXERNS_22AttachedParticleSystemEbb>
  62e150:	eaffffd7 	b	62e0b4 <_ZN7Vehicle24triggerHeavyHitParticlesEv+0x18>
  62e154:	e59f0028 	ldr	r0, [pc, #40]	; 62e184 <_ZN7Vehicle24triggerHeavyHitParticlesEv+0xe8>
  62e158:	e3a010a6 	mov	r1, #166	; 0xa6
  62e15c:	e59f2024 	ldr	r2, [pc, #36]	; 62e188 <_ZN7Vehicle24triggerHeavyHitParticlesEv+0xec>
  62e160:	e59f3024 	ldr	r3, [pc, #36]	; 62e18c <_ZN7Vehicle24triggerHeavyHitParticlesEv+0xf0>
  62e164:	e08f0000 	add	r0, pc, r0
  62e168:	e08f2002 	add	r2, pc, r2
  62e16c:	e08f3003 	add	r3, pc, r3
  62e170:	ebf50c82 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  62e174:	e5946024 	ldr	r6, [r4, #36]
  62e178:	eaffffd9 	b	62e0e4 <_ZN7Vehicle24triggerHeavyHitParticlesEv+0x48>
  62e17c:	00000000 	.word	0x00000000
  62e180:	0085bcd8 	.word	0x0085bcd8
  62e184:	006fbc30 	.word	0x006fbc30
  62e188:	00727b68 	.word	0x00727b68
  62e18c:	006fbc64 	.word	0x006fbc64
