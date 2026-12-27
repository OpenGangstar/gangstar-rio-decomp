/* _ZN9MenuFlash9stopSoundERKN7gameswf7FlashFX10SoundEventE
 * MenuFlash::stopSound(gameswf::FlashFX::SoundEvent const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4394
 * Address: 0x005b9af0  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuFlash
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4394
 * Status: analysis listing
 */

005b9af0 <_ZN9MenuFlash9stopSoundERKN7gameswf7FlashFX10SoundEventE>:
  5b9af0:	e59f3074 	ldr	r3, [pc, #116]	; 5b9b6c <_ZN9MenuFlash9stopSoundERKN7gameswf7FlashFX10SoundEventE+0x7c>
  5b9af4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5b9af8:	e79f4003 	ldr	r4, [pc, r3]
  5b9afc:	e1a05001 	mov	r5, r1
  5b9b00:	e5947000 	ldr	r7, [r4]
  5b9b04:	e3570000 	cmp	r7, #0	; 0x0
  5b9b08:	0a000005 	beq	5b9b24 <_ZN9MenuFlash9stopSoundERKN7gameswf7FlashFX10SoundEventE+0x34>
  5b9b0c:	e1a00007 	mov	r0, r7
  5b9b10:	e5951000 	ldr	r1, [r5]
  5b9b14:	e3a02000 	mov	r2, #0	; 0x0
  5b9b18:	ebfe1e79 	bl	541504 <_ZN12SoundManager4stopEPKcf>
  5b9b1c:	e3a00000 	mov	r0, #0	; 0x0
  5b9b20:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5b9b24:	eb0d5aeb 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  5b9b28:	e59f1040 	ldr	r1, [pc, #64]	; 5b9b70 <_ZN9MenuFlash9stopSoundERKN7gameswf7FlashFX10SoundEventE+0x80>
  5b9b2c:	e3a03001 	mov	r3, #1	; 0x1
  5b9b30:	e30021df 	movw	r2, #479	; 0x1df
  5b9b34:	e08f1001 	add	r1, pc, r1
  5b9b38:	e1a06000 	mov	r6, r0
  5b9b3c:	e3a00f56 	mov	r0, #344	; 0x158
  5b9b40:	ebf749d9 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5b9b44:	e1a01006 	mov	r1, r6
  5b9b48:	e1a07000 	mov	r7, r0
  5b9b4c:	ebfe1aaf 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  5b9b50:	e5847000 	str	r7, [r4]
  5b9b54:	e1a00007 	mov	r0, r7
  5b9b58:	e5951000 	ldr	r1, [r5]
  5b9b5c:	e3a02000 	mov	r2, #0	; 0x0
  5b9b60:	ebfe1e67 	bl	541504 <_ZN12SoundManager4stopEPKcf>
  5b9b64:	e3a00000 	mov	r0, #0	; 0x0
  5b9b68:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5b9b6c:	008cd480 	.word	0x008cd480
  5b9b70:	00770404 	.word	0x00770404
