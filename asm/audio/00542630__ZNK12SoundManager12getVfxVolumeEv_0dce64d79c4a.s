/* _ZNK12SoundManager12getVfxVolumeEv
 * SoundManager::getVfxVolume() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19850
 * Address: 0x00542630  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 19850
 * Status: analysis listing
 */

00542630 <_ZNK12SoundManager12getVfxVolumeEv>:
  542630:	e92d4070 	push	{r4, r5, r6, lr}
  542634:	e1a05000 	mov	r5, r0
  542638:	eb0f3826 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  54263c:	e59f101c 	ldr	r1, [pc, #28]	; 542660 <_ZNK12SoundManager12getVfxVolumeEv+0x30>
  542640:	e08f1001 	add	r1, pc, r1
  542644:	e1a04000 	mov	r4, r0
  542648:	e2850004 	add	r0, r5, #4	; 0x4
  54264c:	eb1003d7 	bl	9435b0 <_ZNK3vox15VoxSoundPackXML11GetGroupUidEPKc>
  542650:	e1a01000 	mov	r1, r0
  542654:	e1a00004 	mov	r0, r4
  542658:	e8bd4070 	pop	{r4, r5, r6, lr}
  54265c:	ea0f3b95 	b	9114b8 <_ZN3vox9VoxEngine12GetGroupGainEi>
  542660:	00804310 	.word	0x00804310
