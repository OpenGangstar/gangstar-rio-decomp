/* _ZN9Character25triggerMiniBloodExplosionEv
 * Character::triggerMiniBloodExplosion()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28147
 * Address: 0x0057586c  Size: 0xb4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 28147
 * Status: analysis listing
 */

0057586c <_ZN9Character25triggerMiniBloodExplosionEv>:
  57586c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  575870:	e59077e4 	ldr	r7, [r0, #2020]
  575874:	e1a04000 	mov	r4, r0
  575878:	e3570000 	cmp	r7, #0	; 0x0
  57587c:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  575880:	e59f3088 	ldr	r3, [pc, #136]	; 575910 <_ZN9Character25triggerMiniBloodExplosionEv+0xa4>
  575884:	e2805e7e 	add	r5, r0, #2016	; 0x7e0
  575888:	e2855004 	add	r5, r5, #4	; 0x4
  57588c:	e79f3003 	ldr	r3, [pc, r3]
  575890:	e1a00005 	mov	r0, r5
  575894:	e5931000 	ldr	r1, [r3]
  575898:	ebf963ca 	bl	3ce7c8 <_ZN11LevelObject22AttachedParticleSystem4grabEi>
  57589c:	e59467e4 	ldr	r6, [r4, #2020]
  5758a0:	e5943024 	ldr	r3, [r4, #36]
  5758a4:	e5c477f0 	strb	r7, [r4, #2032]
  5758a8:	e5962000 	ldr	r2, [r6]
  5758ac:	e3530000 	cmp	r3, #0	; 0x0
  5758b0:	e59270a8 	ldr	r7, [r2, #168]
  5758b4:	0a00000b 	beq	5758e8 <_ZN9Character25triggerMiniBloodExplosionEv+0x7c>
  5758b8:	e1a00003 	mov	r0, r3
  5758bc:	e5933000 	ldr	r3, [r3]
  5758c0:	e1a0e00f 	mov	lr, pc
  5758c4:	e593f0a4 	ldr	pc, [r3, #164]
  5758c8:	e1a01000 	mov	r1, r0
  5758cc:	e1a00006 	mov	r0, r6
  5758d0:	e12fff37 	blx	r7
  5758d4:	e3a01000 	mov	r1, #0	; 0x0
  5758d8:	e1a00005 	mov	r0, r5
  5758dc:	e1a02001 	mov	r2, r1
  5758e0:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  5758e4:	eaf96532 	b	3cedb4 <_ZN11LevelObject16startParticlesFXERNS_22AttachedParticleSystemEbb>
  5758e8:	e59f0024 	ldr	r0, [pc, #36]	; 575914 <_ZN9Character25triggerMiniBloodExplosionEv+0xa8>
  5758ec:	e3a010a6 	mov	r1, #166	; 0xa6
  5758f0:	e59f2020 	ldr	r2, [pc, #32]	; 575918 <_ZN9Character25triggerMiniBloodExplosionEv+0xac>
  5758f4:	e59f3020 	ldr	r3, [pc, #32]	; 57591c <_ZN9Character25triggerMiniBloodExplosionEv+0xb0>
  5758f8:	e08f0000 	add	r0, pc, r0
  5758fc:	e08f2002 	add	r2, pc, r2
  575900:	e08f3003 	add	r3, pc, r3
  575904:	ebf7ee9d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  575908:	e5943024 	ldr	r3, [r4, #36]
  57590c:	eaffffe9 	b	5758b8 <_ZN9Character25triggerMiniBloodExplosionEv+0x4c>
  575910:	0091378c 	.word	0x0091378c
  575914:	007b449c 	.word	0x007b449c
  575918:	007da084 	.word	0x007da084
  57591c:	007b44d0 	.word	0x007b44d0
