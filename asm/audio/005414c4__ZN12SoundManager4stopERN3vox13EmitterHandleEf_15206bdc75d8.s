/* _ZN12SoundManager4stopERN3vox13EmitterHandleEf
 * SoundManager::stop(vox::EmitterHandle&, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6204
 * Address: 0x005414c4  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 6204
 * Status: analysis listing
 */

005414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>:
  5414c4:	e92d4070 	push	{r4, r5, r6, lr}
  5414c8:	e59030c4 	ldr	r3, [r0, #196]
  5414cc:	e1a04000 	mov	r4, r0
  5414d0:	e1a05002 	mov	r5, r2
  5414d4:	e3130002 	tst	r3, #2	; 0x2
  5414d8:	e1a06001 	mov	r6, r1
  5414dc:	08bd8070 	popeq	{r4, r5, r6, pc}
  5414e0:	e59000cc 	ldr	r0, [r0, #204]
  5414e4:	eb0f3fad 	bl	9113a0 <_ZN3vox9VoxEngine7IsValidERNS_13EmitterHandleE>
  5414e8:	e3500000 	cmp	r0, #0	; 0x0
  5414ec:	08bd8070 	popeq	{r4, r5, r6, pc}
  5414f0:	e59400cc 	ldr	r0, [r4, #204]
  5414f4:	e1a01006 	mov	r1, r6
  5414f8:	e1a02005 	mov	r2, r5
  5414fc:	e8bd4070 	pop	{r4, r5, r6, lr}
  541500:	ea0f3f49 	b	91122c <_ZN3vox9VoxEngine4StopERNS_13EmitterHandleEf>
