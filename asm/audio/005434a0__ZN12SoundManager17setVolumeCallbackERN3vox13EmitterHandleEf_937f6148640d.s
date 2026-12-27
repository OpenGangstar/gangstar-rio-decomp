/* _ZN12SoundManager17setVolumeCallbackERN3vox13EmitterHandleEf
 * SoundManager::setVolumeCallback(vox::EmitterHandle&, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 892
 * Address: 0x005434a0  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 892
 * Status: analysis listing
 */

005434a0 <_ZN12SoundManager17setVolumeCallbackERN3vox13EmitterHandleEf>:
  5434a0:	e92d4070 	push	{r4, r5, r6, lr}
  5434a4:	e1a04000 	mov	r4, r0
  5434a8:	e1a05001 	mov	r5, r1
  5434ac:	ebf9361f 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  5434b0:	e1a01004 	mov	r1, r4
  5434b4:	ebfff6aa 	bl	540f64 <_ZNK12SoundManager7isValidERN3vox13EmitterHandleE>
  5434b8:	e3500000 	cmp	r0, #0	; 0x0
  5434bc:	08bd8070 	popeq	{r4, r5, r6, pc}
  5434c0:	ebf9361a 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  5434c4:	e1a01004 	mov	r1, r4
  5434c8:	e1a02005 	mov	r2, r5
  5434cc:	e8bd4070 	pop	{r4, r5, r6, lr}
  5434d0:	eafffbd1 	b	54241c <_ZN12SoundManager9setVolumeERN3vox13EmitterHandleEf>
