/* _ZN12SoundManager14IsSoundPlayingERN3vox13EmitterHandleE
 * SoundManager::IsSoundPlaying(vox::EmitterHandle&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16116
 * Address: 0x00543930  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 16116
 * Status: analysis listing
 */

00543930 <_ZN12SoundManager14IsSoundPlayingERN3vox13EmitterHandleE>:
  543930:	e92d4010 	push	{r4, lr}
  543934:	e59000cc 	ldr	r0, [r0, #204]
  543938:	eb0f36b6 	bl	911418 <_ZN3vox9VoxEngine9GetStatusERNS_13EmitterHandleE>
  54393c:	e3500001 	cmp	r0, #1	; 0x1
  543940:	13a00000 	movne	r0, #0	; 0x0
  543944:	03a00001 	moveq	r0, #1	; 0x1
  543948:	e8bd8010 	pop	{r4, pc}
