/* _ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE
 * SoundManager::isSoundPlaying(vox::EmitterHandle&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28287
 * Address: 0x005423e0  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 28287
 * Status: analysis listing
 */

005423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>:
  5423e0:	e92d4070 	push	{r4, r5, r6, lr}
  5423e4:	e59030c4 	ldr	r3, [r0, #196]
  5423e8:	e1a04000 	mov	r4, r0
  5423ec:	e1a05001 	mov	r5, r1
  5423f0:	e3130002 	tst	r3, #2	; 0x2
  5423f4:	1a000001 	bne	542400 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE+0x20>
  5423f8:	e3a00000 	mov	r0, #0	; 0x0
  5423fc:	e8bd8070 	pop	{r4, r5, r6, pc}
  542400:	ebfffad7 	bl	540f64 <_ZNK12SoundManager7isValidERN3vox13EmitterHandleE>
  542404:	e3500000 	cmp	r0, #0	; 0x0
  542408:	0afffffa 	beq	5423f8 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE+0x18>
  54240c:	e59400cc 	ldr	r0, [r4, #204]
  542410:	e1a01005 	mov	r1, r5
  542414:	e8bd4070 	pop	{r4, r5, r6, lr}
  542418:	ea0f3bee 	b	9113d8 <_ZN3vox9VoxEngine9IsPlayingERNS_13EmitterHandleE>
