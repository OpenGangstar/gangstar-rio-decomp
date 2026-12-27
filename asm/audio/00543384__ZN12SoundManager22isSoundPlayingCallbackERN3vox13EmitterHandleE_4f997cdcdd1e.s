/* _ZN12SoundManager22isSoundPlayingCallbackERN3vox13EmitterHandleE
 * SoundManager::isSoundPlayingCallback(vox::EmitterHandle&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35935
 * Address: 0x00543384  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 35935
 * Status: analysis listing
 */

00543384 <_ZN12SoundManager22isSoundPlayingCallbackERN3vox13EmitterHandleE>:
  543384:	e92d4010 	push	{r4, lr}
  543388:	e1a04000 	mov	r4, r0
  54338c:	ebf93667 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  543390:	e1a01004 	mov	r1, r4
  543394:	e8bd4010 	pop	{r4, lr}
  543398:	eafffc10 	b	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
