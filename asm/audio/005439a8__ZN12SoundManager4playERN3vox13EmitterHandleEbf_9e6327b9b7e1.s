/* _ZN12SoundManager4playERN3vox13EmitterHandleEbf
 * SoundManager::play(vox::EmitterHandle&, bool, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23241
 * Address: 0x005439a8  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 23241
 * Status: analysis listing
 */

005439a8 <_ZN12SoundManager4playERN3vox13EmitterHandleEbf>:
  5439a8:	e92d4070 	push	{r4, r5, r6, lr}
  5439ac:	e1a06001 	mov	r6, r1
  5439b0:	e1a05002 	mov	r5, r2
  5439b4:	e1a04003 	mov	r4, r3
  5439b8:	ebfffb46 	bl	5426d8 <_ZN12SoundManager11isSuspendedEv>
  5439bc:	e3500000 	cmp	r0, #0	; 0x0
  5439c0:	18bd8070 	popne	{r4, r5, r6, pc}
  5439c4:	eb0f3343 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  5439c8:	e1a01006 	mov	r1, r6
  5439cc:	e1a02005 	mov	r2, r5
  5439d0:	e1a03004 	mov	r3, r4
  5439d4:	e8bd4070 	pop	{r4, r5, r6, lr}
  5439d8:	ea0f360c 	b	911210 <_ZN3vox9VoxEngine4PlayERNS_13EmitterHandleEbf>
