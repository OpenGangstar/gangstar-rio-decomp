/* _ZN12SoundManager33resetVolumeSlidersToOptionDefaultEv
 * SoundManager::resetVolumeSlidersToOptionDefault()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28936
 * Address: 0x00542574  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 28936
 * Status: analysis listing
 */

00542574 <_ZN12SoundManager33resetVolumeSlidersToOptionDefaultEv>:
  542574:	e92d4010 	push	{r4, lr}
  542578:	e1a04000 	mov	r4, r0
  54257c:	ebffffea 	bl	54252c <_ZNK12SoundManager18getSfxOptionVolumeEv>
  542580:	e1a01000 	mov	r1, r0
  542584:	e1a00004 	mov	r0, r4
  542588:	eb00000a 	bl	5425b8 <_ZN12SoundManager12setSfxVolumeEf>
  54258c:	e1a00004 	mov	r0, r4
  542590:	ebffffeb 	bl	542544 <_ZNK12SoundManager18getVfxOptionVolumeEv>
  542594:	e1a01000 	mov	r1, r0
  542598:	e1a00004 	mov	r0, r4
  54259c:	eb000030 	bl	542664 <_ZN12SoundManager12setVfxVolumeEf>
  5425a0:	e1a00004 	mov	r0, r4
  5425a4:	ebffffec 	bl	54255c <_ZNK12SoundManager20getMusicOptionVolumeEv>
  5425a8:	e1a01000 	mov	r1, r0
  5425ac:	e1a00004 	mov	r0, r4
  5425b0:	e8bd4010 	pop	{r4, lr}
  5425b4:	eaffffb2 	b	542484 <_ZN12SoundManager14setMusicVolumeEf>
