/* _ZNK12SoundManager14getMusicVolumeEv
 * SoundManager::getMusicVolume() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36146
 * Address: 0x00542450  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 36146
 * Status: analysis listing
 */

00542450 <_ZNK12SoundManager14getMusicVolumeEv>:
  542450:	e92d4070 	push	{r4, r5, r6, lr}
  542454:	e1a05000 	mov	r5, r0
  542458:	eb0f389e 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  54245c:	e59f101c 	ldr	r1, [pc, #28]	; 542480 <_ZNK12SoundManager14getMusicVolumeEv+0x30>
  542460:	e08f1001 	add	r1, pc, r1
  542464:	e1a04000 	mov	r4, r0
  542468:	e2850004 	add	r0, r5, #4	; 0x4
  54246c:	eb10044f 	bl	9435b0 <_ZNK3vox15VoxSoundPackXML11GetGroupUidEPKc>
  542470:	e1a01000 	mov	r1, r0
  542474:	e1a00004 	mov	r0, r4
  542478:	e8bd4070 	pop	{r4, r5, r6, lr}
  54247c:	ea0f3c0d 	b	9114b8 <_ZN3vox9VoxEngine12GetGroupGainEi>
  542480:	008044dc 	.word	0x008044dc
