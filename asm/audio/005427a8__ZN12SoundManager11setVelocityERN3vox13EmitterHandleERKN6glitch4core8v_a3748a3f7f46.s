/* _ZN12SoundManager11setVelocityERN3vox13EmitterHandleERKN6glitch4core8vector3dIfEE
 * SoundManager::setVelocity(vox::EmitterHandle&, glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19876
 * Address: 0x005427a8  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 19876
 * Status: analysis listing
 */

005427a8 <_ZN12SoundManager11setVelocityERN3vox13EmitterHandleERKN6glitch4core8vector3dIfEE>:
  5427a8:	e92d4070 	push	{r4, r5, r6, lr}
  5427ac:	e59030c4 	ldr	r3, [r0, #196]
  5427b0:	e24dd008 	sub	sp, sp, #8	; 0x8
  5427b4:	e1a05000 	mov	r5, r0
  5427b8:	e3130002 	tst	r3, #2	; 0x2
  5427bc:	e1a04002 	mov	r4, r2
  5427c0:	e1a06001 	mov	r6, r1
  5427c4:	1a000001 	bne	5427d0 <_ZN12SoundManager11setVelocityERN3vox13EmitterHandleERKN6glitch4core8vector3dIfEE+0x28>
  5427c8:	e28dd008 	add	sp, sp, #8	; 0x8
  5427cc:	e8bd8070 	pop	{r4, r5, r6, pc}
  5427d0:	e59000cc 	ldr	r0, [r0, #204]
  5427d4:	eb0f3af1 	bl	9113a0 <_ZN3vox9VoxEngine7IsValidERNS_13EmitterHandleE>
  5427d8:	e3500000 	cmp	r0, #0	; 0x0
  5427dc:	0afffff9 	beq	5427c8 <_ZN12SoundManager11setVelocityERN3vox13EmitterHandleERKN6glitch4core8vector3dIfEE+0x20>
  5427e0:	e59500cc 	ldr	r0, [r5, #204]
  5427e4:	e1a01006 	mov	r1, r6
  5427e8:	e5942000 	ldr	r2, [r4]
  5427ec:	edd47a02 	flds	s15, [r4, #8]
  5427f0:	e5943004 	ldr	r3, [r4, #4]
  5427f4:	edcd7a00 	fsts	s15, [sp]
  5427f8:	eb0f3b3e 	bl	9114f8 <_ZN3vox9VoxEngine20Set3DEmitterVelocityERNS_13EmitterHandleEfff>
  5427fc:	eafffff1 	b	5427c8 <_ZN12SoundManager11setVelocityERN3vox13EmitterHandleERKN6glitch4core8vector3dIfEE+0x20>
