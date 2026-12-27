/* _ZN12SoundManager17playPriorityAudioEPKcb
 * SoundManager::playPriorityAudio(char const*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4898
 * Address: 0x00543538  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 4898
 * Status: analysis listing
 */

00543538 <_ZN12SoundManager17playPriorityAudioEPKcb>:
  543538:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  54353c:	e24dd040 	sub	sp, sp, #64	; 0x40
  543540:	e1a06000 	mov	r6, r0
  543544:	e1a08001 	mov	r8, r1
  543548:	e1a04002 	mov	r4, r2
  54354c:	ebfffc61 	bl	5426d8 <_ZN12SoundManager11isSuspendedEv>
  543550:	e2507000 	subs	r7, r0, #0	; 0x0
  543554:	1a000014 	bne	5435ac <_ZN12SoundManager17playPriorityAudioEPKcb+0x74>
  543558:	e1a00006 	mov	r0, r6
  54355c:	e28d5018 	add	r5, sp, #24	; 0x18
  543560:	ebfffcc1 	bl	54286c <_ZN12SoundManager13beginCutsceneEv>
  543564:	eef77a00 	fconsts	s15, #112
  543568:	e59fc048 	ldr	ip, [pc, #72]	; 5435b8 <_ZN12SoundManager17playPriorityAudioEPKcb+0x80>
  54356c:	e1a00005 	mov	r0, r5
  543570:	e1a01006 	mov	r1, r6
  543574:	e1a02008 	mov	r2, r8
  543578:	e1a03007 	mov	r3, r7
  54357c:	e79fc00c 	ldr	ip, [pc, ip]
  543580:	ed9f7a0b 	flds	s14, [pc, #44]
  543584:	e58dc014 	str	ip, [sp, #20]
  543588:	e58d4000 	str	r4, [sp]
  54358c:	e3a0c001 	mov	ip, #1	; 0x1
  543590:	ed8d7a02 	fsts	s14, [sp, #8]
  543594:	e58dc00c 	str	ip, [sp, #12]
  543598:	edcd7a04 	fsts	s15, [sp, #16]
  54359c:	edcd7a01 	fsts	s15, [sp, #4]
  5435a0:	ebfff6a5 	bl	54103c <_ZN12SoundManager6playExEPKcPKN6glitch4core8vector3dIfEEbffbfPFvRN3vox13EmitterHandleEPvNS8_18EmitterExternStateEE>
  5435a4:	e1a00005 	mov	r0, r5
  5435a8:	eb0f5492 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  5435ac:	e28dd040 	add	sp, sp, #64	; 0x40
  5435b0:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5435b4:	00000000 	.word	0x00000000
  5435b8:	00945ffc 	.word	0x00945ffc
