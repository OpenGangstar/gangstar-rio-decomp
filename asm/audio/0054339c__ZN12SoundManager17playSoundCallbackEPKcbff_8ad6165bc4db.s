/* _ZN12SoundManager17playSoundCallbackEPKcbff
 * SoundManager::playSoundCallback(char const*, bool, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18079
 * Address: 0x0054339c  Size: 0xd4
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 18079
 * Status: analysis listing
 */

0054339c <_ZN12SoundManager17playSoundCallbackEPKcbff>:
  54339c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5433a0:	ed2d8b02 	vstmdb	sp!, {d8}
  5433a4:	e24dd018 	sub	sp, sp, #24	; 0x18
  5433a8:	ee083a10 	fmsr	s16, r3
  5433ac:	e1a04000 	mov	r4, r0
  5433b0:	e1a07001 	mov	r7, r1
  5433b4:	e1a06002 	mov	r6, r2
  5433b8:	ebfffcc6 	bl	5426d8 <_ZN12SoundManager11isSuspendedEv>
  5433bc:	e59f30a4 	ldr	r3, [pc, #164]	; 543468 <_ZN12SoundManager17playSoundCallbackEPKcbff+0xcc>
  5433c0:	e08f3003 	add	r3, pc, r3
  5433c4:	e2505000 	subs	r5, r0, #0	; 0x0
  5433c8:	1a000017 	bne	54342c <_ZN12SoundManager17playSoundCallbackEPKcbff+0x90>
  5433cc:	ebf93657 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  5433d0:	e1a08000 	mov	r8, r0
  5433d4:	ebf93655 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  5433d8:	ebfffc46 	bl	5424f8 <_ZNK12SoundManager12getSfxVolumeEv>
  5433dc:	eddd7a0e 	flds	s15, [sp, #56]
  5433e0:	edcd7a04 	fsts	s15, [sp, #16]
  5433e4:	eddf7a1e 	flds	s15, [pc, #120]
  5433e8:	edcd7a02 	fsts	s15, [sp, #8]
  5433ec:	e1a01008 	mov	r1, r8
  5433f0:	e1a02007 	mov	r2, r7
  5433f4:	e1a03005 	mov	r3, r5
  5433f8:	e3a0c001 	mov	ip, #1	; 0x1
  5433fc:	e58d6000 	str	r6, [sp]
  543400:	e58d5014 	str	r5, [sp, #20]
  543404:	e58dc00c 	str	ip, [sp, #12]
  543408:	ee070a10 	fmsr	s14, r0
  54340c:	ee677a08 	fmuls	s15, s14, s16
  543410:	e1a00004 	mov	r0, r4
  543414:	edcd7a01 	fsts	s15, [sp, #4]
  543418:	ebfff707 	bl	54103c <_ZN12SoundManager6playExEPKcPKN6glitch4core8vector3dIfEEbffbfPFvRN3vox13EmitterHandleEPvNS8_18EmitterExternStateEE>
  54341c:	e1a00004 	mov	r0, r4
  543420:	e28dd018 	add	sp, sp, #24	; 0x18
  543424:	ecbd8b02 	vldmia	sp!, {d8}
  543428:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  54342c:	e59f1038 	ldr	r1, [pc, #56]	; 54346c <_ZN12SoundManager17playSoundCallbackEPKcbff+0xd0>
  543430:	e3a02000 	mov	r2, #0	; 0x0
  543434:	e3e06000 	mvn	r6, #0	; 0x0
  543438:	e3e07000 	mvn	r7, #0	; 0x0
  54343c:	e5842020 	str	r2, [r4, #32]
  543440:	e7931001 	ldr	r1, [r3, r1]
  543444:	e1c460f8 	strd	r6, [r4, #8]
  543448:	e2811008 	add	r1, r1, #8	; 0x8
  54344c:	e5842010 	str	r2, [r4, #16]
  543450:	e5841000 	str	r1, [r4]
  543454:	e5842014 	str	r2, [r4, #20]
  543458:	e5842018 	str	r2, [r4, #24]
  54345c:	e584201c 	str	r2, [r4, #28]
  543460:	eaffffed 	b	54341c <_ZN12SoundManager17playSoundCallbackEPKcbff+0x80>
  543464:	00000000 	.word	0x00000000
  543468:	009420e4 	.word	0x009420e4
  54346c:	00002e28 	.word	0x00002e28
