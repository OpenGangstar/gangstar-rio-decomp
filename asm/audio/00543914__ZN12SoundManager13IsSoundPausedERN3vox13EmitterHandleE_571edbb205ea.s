/* _ZN12SoundManager13IsSoundPausedERN3vox13EmitterHandleE
 * SoundManager::IsSoundPaused(vox::EmitterHandle&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13164
 * Address: 0x00543914  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 13164
 * Status: analysis listing
 */

00543914 <_ZN12SoundManager13IsSoundPausedERN3vox13EmitterHandleE>:
  543914:	e92d4010 	push	{r4, lr}
  543918:	e59000cc 	ldr	r0, [r0, #204]
  54391c:	eb0f36bd 	bl	911418 <_ZN3vox9VoxEngine9GetStatusERNS_13EmitterHandleE>
  543920:	e3500002 	cmp	r0, #2	; 0x2
  543924:	13a00000 	movne	r0, #0	; 0x0
  543928:	03a00001 	moveq	r0, #1	; 0x1
  54392c:	e8bd8010 	pop	{r4, pc}
