/* _ZNK12SoundManager12getSfxVolumeEv
 * SoundManager::getSfxVolume() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12909
 * Address: 0x005424f8  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 12909
 * Status: analysis listing
 */

005424f8 <_ZNK12SoundManager12getSfxVolumeEv>:
  5424f8:	e92d4070 	push	{r4, r5, r6, lr}
  5424fc:	e1a05000 	mov	r5, r0
  542500:	eb0f3874 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  542504:	e59f101c 	ldr	r1, [pc, #28]	; 542528 <_ZNK12SoundManager12getSfxVolumeEv+0x30>
  542508:	e08f1001 	add	r1, pc, r1
  54250c:	e1a04000 	mov	r4, r0
  542510:	e2850004 	add	r0, r5, #4	; 0x4
  542514:	eb100425 	bl	9435b0 <_ZNK3vox15VoxSoundPackXML11GetGroupUidEPKc>
  542518:	e1a01000 	mov	r1, r0
  54251c:	e1a00004 	mov	r0, r4
  542520:	e8bd4070 	pop	{r4, r5, r6, lr}
  542524:	ea0f3be3 	b	9114b8 <_ZN3vox9VoxEngine12GetGroupGainEi>
  542528:	0080443c 	.word	0x0080443c
