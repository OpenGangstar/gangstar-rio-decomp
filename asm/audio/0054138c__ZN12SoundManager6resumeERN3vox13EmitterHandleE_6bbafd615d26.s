/* _ZN12SoundManager6resumeERN3vox13EmitterHandleE
 * SoundManager::resume(vox::EmitterHandle&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12713
 * Address: 0x0054138c  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 12713
 * Status: analysis listing
 */

0054138c <_ZN12SoundManager6resumeERN3vox13EmitterHandleE>:
  54138c:	e92d4070 	push	{r4, r5, r6, lr}
  541390:	e59030c4 	ldr	r3, [r0, #196]
  541394:	e1a04000 	mov	r4, r0
  541398:	e1a05001 	mov	r5, r1
  54139c:	e3130002 	tst	r3, #2	; 0x2
  5413a0:	08bd8070 	popeq	{r4, r5, r6, pc}
  5413a4:	e59000cc 	ldr	r0, [r0, #204]
  5413a8:	eb0f3ffc 	bl	9113a0 <_ZN3vox9VoxEngine7IsValidERNS_13EmitterHandleE>
  5413ac:	e3500000 	cmp	r0, #0	; 0x0
  5413b0:	08bd8070 	popeq	{r4, r5, r6, pc}
  5413b4:	e59400cc 	ldr	r0, [r4, #204]
  5413b8:	e1a01005 	mov	r1, r5
  5413bc:	e3a02000 	mov	r2, #0	; 0x0
  5413c0:	e8bd4070 	pop	{r4, r5, r6, lr}
  5413c4:	ea0f3fa6 	b	911264 <_ZN3vox9VoxEngine6ResumeERNS_13EmitterHandleEf>
