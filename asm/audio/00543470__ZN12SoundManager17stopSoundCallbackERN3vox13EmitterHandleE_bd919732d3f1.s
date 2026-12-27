/* _ZN12SoundManager17stopSoundCallbackERN3vox13EmitterHandleE
 * SoundManager::stopSoundCallback(vox::EmitterHandle&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33914
 * Address: 0x00543470  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 33914
 * Status: analysis listing
 */

00543470 <_ZN12SoundManager17stopSoundCallbackERN3vox13EmitterHandleE>:
  543470:	e92d4010 	push	{r4, lr}
  543474:	e1a04000 	mov	r4, r0
  543478:	ebf9362c 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  54347c:	e1a01004 	mov	r1, r4
  543480:	ebfff6b7 	bl	540f64 <_ZNK12SoundManager7isValidERN3vox13EmitterHandleE>
  543484:	e3500000 	cmp	r0, #0	; 0x0
  543488:	08bd8010 	popeq	{r4, pc}
  54348c:	ebf93627 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  543490:	e1a01004 	mov	r1, r4
  543494:	e3a02000 	mov	r2, #0	; 0x0
  543498:	e8bd4010 	pop	{r4, lr}
  54349c:	eafff808 	b	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
