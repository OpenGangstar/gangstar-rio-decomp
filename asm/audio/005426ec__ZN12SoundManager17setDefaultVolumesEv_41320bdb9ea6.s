/* _ZN12SoundManager17setDefaultVolumesEv
 * SoundManager::setDefaultVolumes()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22091
 * Address: 0x005426ec  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 22091
 * Status: analysis listing
 */

005426ec <_ZN12SoundManager17setDefaultVolumesEv>:
  5426ec:	e92d4070 	push	{r4, r5, r6, lr}
  5426f0:	e30c4ccd 	movw	r4, #52429	; 0xcccd
  5426f4:	e3434f4c 	movt	r4, #16204	; 0x3f4c
  5426f8:	e1a05000 	mov	r5, r0
  5426fc:	e1a01004 	mov	r1, r4
  542700:	ebffff5f 	bl	542484 <_ZN12SoundManager14setMusicVolumeEf>
  542704:	e1a00005 	mov	r0, r5
  542708:	e1a01004 	mov	r1, r4
  54270c:	ebffffa9 	bl	5425b8 <_ZN12SoundManager12setSfxVolumeEf>
  542710:	e1a00005 	mov	r0, r5
  542714:	e1a01004 	mov	r1, r4
  542718:	e8bd4070 	pop	{r4, r5, r6, lr}
  54271c:	eaffffd0 	b	542664 <_ZN12SoundManager12setVfxVolumeEf>
