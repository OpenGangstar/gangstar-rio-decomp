/* _ZN12SoundManager16setPitchCallbackERN3vox13EmitterHandleEf
 * SoundManager::setPitchCallback(vox::EmitterHandle&, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7806
 * Address: 0x005434d4  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 7806
 * Status: analysis listing
 */

005434d4 <_ZN12SoundManager16setPitchCallbackERN3vox13EmitterHandleEf>:
  5434d4:	e92d4070 	push	{r4, r5, r6, lr}
  5434d8:	e1a04000 	mov	r4, r0
  5434dc:	e1a05001 	mov	r5, r1
  5434e0:	ebf93612 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  5434e4:	e1a01004 	mov	r1, r4
  5434e8:	ebfff69d 	bl	540f64 <_ZNK12SoundManager7isValidERN3vox13EmitterHandleE>
  5434ec:	e3500000 	cmp	r0, #0	; 0x0
  5434f0:	08bd8070 	popeq	{r4, r5, r6, pc}
  5434f4:	ebf9360d 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  5434f8:	e1a01004 	mov	r1, r4
  5434fc:	e1a02005 	mov	r2, r5
  543500:	e8bd4070 	pop	{r4, r5, r6, lr}
  543504:	eafffca1 	b	542790 <_ZN12SoundManager8setPitchERN3vox13EmitterHandleEf>
