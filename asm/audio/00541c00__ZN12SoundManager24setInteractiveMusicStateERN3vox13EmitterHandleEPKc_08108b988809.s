/* _ZN12SoundManager24setInteractiveMusicStateERN3vox13EmitterHandleEPKc
 * SoundManager::setInteractiveMusicState(vox::EmitterHandle&, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9695
 * Address: 0x00541c00  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 9695
 * Status: analysis listing
 */

00541c00 <_ZN12SoundManager24setInteractiveMusicStateERN3vox13EmitterHandleEPKc>:
  541c00:	e92d4070 	push	{r4, r5, r6, lr}
  541c04:	e59030c4 	ldr	r3, [r0, #196]
  541c08:	e1a04000 	mov	r4, r0
  541c0c:	e1a05002 	mov	r5, r2
  541c10:	e3130002 	tst	r3, #2	; 0x2
  541c14:	e1a06001 	mov	r6, r1
  541c18:	08bd8070 	popeq	{r4, r5, r6, pc}
  541c1c:	e59000cc 	ldr	r0, [r0, #204]
  541c20:	eb0f3dde 	bl	9113a0 <_ZN3vox9VoxEngine7IsValidERNS_13EmitterHandleE>
  541c24:	e3500000 	cmp	r0, #0	; 0x0
  541c28:	08bd8070 	popeq	{r4, r5, r6, pc}
  541c2c:	e59400cc 	ldr	r0, [r4, #204]
  541c30:	e1a01006 	mov	r1, r6
  541c34:	e1a02005 	mov	r2, r5
  541c38:	e8bd4070 	pop	{r4, r5, r6, lr}
  541c3c:	ea0f3f21 	b	9118c8 <_ZN3vox9VoxEngine24SetInteractiveMusicStateERNS_13EmitterHandleEPKc>
