/* _ZN12SoundManager12setSourcePosERN3vox13EmitterHandleERKN6glitch4core8vector3dIfEE
 * SoundManager::setSourcePos(vox::EmitterHandle&, glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27798
 * Address: 0x00542800  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 27798
 * Status: analysis listing
 */

00542800 <_ZN12SoundManager12setSourcePosERN3vox13EmitterHandleERKN6glitch4core8vector3dIfEE>:
  542800:	e92d4070 	push	{r4, r5, r6, lr}
  542804:	e59030c4 	ldr	r3, [r0, #196]
  542808:	e24dd008 	sub	sp, sp, #8	; 0x8
  54280c:	e1a04000 	mov	r4, r0
  542810:	e3130002 	tst	r3, #2	; 0x2
  542814:	e1a05002 	mov	r5, r2
  542818:	e1a06001 	mov	r6, r1
  54281c:	1a000001 	bne	542828 <_ZN12SoundManager12setSourcePosERN3vox13EmitterHandleERKN6glitch4core8vector3dIfEE+0x28>
  542820:	e28dd008 	add	sp, sp, #8	; 0x8
  542824:	e8bd8070 	pop	{r4, r5, r6, pc}
  542828:	e59000cc 	ldr	r0, [r0, #204]
  54282c:	eb0f3adb 	bl	9113a0 <_ZN3vox9VoxEngine7IsValidERNS_13EmitterHandleE>
  542830:	e3500000 	cmp	r0, #0	; 0x0
  542834:	0afffff9 	beq	542820 <_ZN12SoundManager12setSourcePosERN3vox13EmitterHandleERKN6glitch4core8vector3dIfEE+0x20>
  542838:	e3a02000 	mov	r2, #0	; 0x0
  54283c:	e59400cc 	ldr	r0, [r4, #204]
  542840:	e1a03002 	mov	r3, r2
  542844:	e1a01006 	mov	r1, r6
  542848:	eb0f3b46 	bl	911568 <_ZN3vox9VoxEngine22Set3DEmitterParameteriERNS_13EmitterHandleEii>
  54284c:	e59400cc 	ldr	r0, [r4, #204]
  542850:	e5952000 	ldr	r2, [r5]
  542854:	e1a01006 	mov	r1, r6
  542858:	e5953004 	ldr	r3, [r5, #4]
  54285c:	edd57a02 	flds	s15, [r5, #8]
  542860:	edcd7a00 	fsts	s15, [sp]
  542864:	eb0f3b1c 	bl	9114dc <_ZN3vox9VoxEngine20Set3DEmitterPositionERNS_13EmitterHandleEfff>
  542868:	eaffffec 	b	542820 <_ZN12SoundManager12setSourcePosERN3vox13EmitterHandleERKN6glitch4core8vector3dIfEE+0x20>
