/* _ZN9Character21triggerBloodExplosionEv
 * Character::triggerBloodExplosion()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28702
 * Address: 0x005757b8  Size: 0xb4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 28702
 * Status: analysis listing
 */

005757b8 <_ZN9Character21triggerBloodExplosionEv>:
  5757b8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5757bc:	e59077d4 	ldr	r7, [r0, #2004]
  5757c0:	e1a04000 	mov	r4, r0
  5757c4:	e3570000 	cmp	r7, #0	; 0x0
  5757c8:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  5757cc:	e59f3088 	ldr	r3, [pc, #136]	; 57585c <_ZN9Character21triggerBloodExplosionEv+0xa4>
  5757d0:	e2805e7d 	add	r5, r0, #2000	; 0x7d0
  5757d4:	e2855004 	add	r5, r5, #4	; 0x4
  5757d8:	e79f3003 	ldr	r3, [pc, r3]
  5757dc:	e1a00005 	mov	r0, r5
  5757e0:	e5931000 	ldr	r1, [r3]
  5757e4:	ebf963f7 	bl	3ce7c8 <_ZN11LevelObject22AttachedParticleSystem4grabEi>
  5757e8:	e59467d4 	ldr	r6, [r4, #2004]
  5757ec:	e5943024 	ldr	r3, [r4, #36]
  5757f0:	e5c477e0 	strb	r7, [r4, #2016]
  5757f4:	e5962000 	ldr	r2, [r6]
  5757f8:	e3530000 	cmp	r3, #0	; 0x0
  5757fc:	e59270a8 	ldr	r7, [r2, #168]
  575800:	0a00000b 	beq	575834 <_ZN9Character21triggerBloodExplosionEv+0x7c>
  575804:	e1a00003 	mov	r0, r3
  575808:	e5933000 	ldr	r3, [r3]
  57580c:	e1a0e00f 	mov	lr, pc
  575810:	e593f0a4 	ldr	pc, [r3, #164]
  575814:	e1a01000 	mov	r1, r0
  575818:	e1a00006 	mov	r0, r6
  57581c:	e12fff37 	blx	r7
  575820:	e3a01000 	mov	r1, #0	; 0x0
  575824:	e1a00005 	mov	r0, r5
  575828:	e1a02001 	mov	r2, r1
  57582c:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  575830:	eaf9655f 	b	3cedb4 <_ZN11LevelObject16startParticlesFXERNS_22AttachedParticleSystemEbb>
  575834:	e59f0024 	ldr	r0, [pc, #36]	; 575860 <_ZN9Character21triggerBloodExplosionEv+0xa8>
  575838:	e3a010a6 	mov	r1, #166	; 0xa6
  57583c:	e59f2020 	ldr	r2, [pc, #32]	; 575864 <_ZN9Character21triggerBloodExplosionEv+0xac>
  575840:	e59f3020 	ldr	r3, [pc, #32]	; 575868 <_ZN9Character21triggerBloodExplosionEv+0xb0>
  575844:	e08f0000 	add	r0, pc, r0
  575848:	e08f2002 	add	r2, pc, r2
  57584c:	e08f3003 	add	r3, pc, r3
  575850:	ebf7eeca 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  575854:	e5943024 	ldr	r3, [r4, #36]
  575858:	eaffffe9 	b	575804 <_ZN9Character21triggerBloodExplosionEv+0x4c>
  57585c:	00912380 	.word	0x00912380
  575860:	007b4550 	.word	0x007b4550
  575864:	007da138 	.word	0x007da138
  575868:	007b4584 	.word	0x007b4584
