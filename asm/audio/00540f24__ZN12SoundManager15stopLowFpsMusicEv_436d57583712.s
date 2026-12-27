/* _ZN12SoundManager15stopLowFpsMusicEv
 * SoundManager::stopLowFpsMusic()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34708
 * Address: 0x00540f24  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 34708
 * Status: analysis listing
 */

00540f24 <_ZN12SoundManager15stopLowFpsMusicEv>:
  540f24:	e92d4070 	push	{r4, r5, r6, lr}
  540f28:	e2804070 	add	r4, r0, #112	; 0x70
  540f2c:	e1a01004 	mov	r1, r4
  540f30:	e3a02000 	mov	r2, #0	; 0x0
  540f34:	e1a05000 	mov	r5, r0
  540f38:	eb000161 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  540f3c:	e1a00005 	mov	r0, r5
  540f40:	e1a01004 	mov	r1, r4
  540f44:	e8bd4070 	pop	{r4, r5, r6, lr}
  540f48:	ea0000c0 	b	541250 <_ZN12SoundManager18resetEmitterHandleERN3vox13EmitterHandleE>
