/* _ZN6Parrot14_cleanupSoundsEv
 * Parrot::_cleanupSounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1687
 * Address: 0x004f99f4  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Parrot
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1687
 * Status: analysis listing
 */

004f99f4 <_ZN6Parrot14_cleanupSoundsEv>:
  4f99f4:	e59f306c 	ldr	r3, [pc, #108]	; 4f9a68 <_ZN6Parrot14_cleanupSoundsEv+0x74>
  4f99f8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4f99fc:	e79f4003 	ldr	r4, [pc, r3]
  4f9a00:	e1a05000 	mov	r5, r0
  4f9a04:	e5947000 	ldr	r7, [r4]
  4f9a08:	e3570000 	cmp	r7, #0	; 0x0
  4f9a0c:	0a000008 	beq	4f9a34 <_ZN6Parrot14_cleanupSoundsEv+0x40>
  4f9a10:	e2855e11 	add	r5, r5, #272	; 0x110
  4f9a14:	e1a00007 	mov	r0, r7
  4f9a18:	e1a01005 	mov	r1, r5
  4f9a1c:	e3a02000 	mov	r2, #0	; 0x0
  4f9a20:	eb011ea7 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  4f9a24:	e1a00007 	mov	r0, r7
  4f9a28:	e1a01005 	mov	r1, r5
  4f9a2c:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  4f9a30:	ea011e06 	b	541250 <_ZN12SoundManager18resetEmitterHandleERN3vox13EmitterHandleE>
  4f9a34:	eb105b27 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  4f9a38:	e59f102c 	ldr	r1, [pc, #44]	; 4f9a6c <_ZN6Parrot14_cleanupSoundsEv+0x78>
  4f9a3c:	e30021df 	movw	r2, #479	; 0x1df
  4f9a40:	e3a03001 	mov	r3, #1	; 0x1
  4f9a44:	e08f1001 	add	r1, pc, r1
  4f9a48:	e1a06000 	mov	r6, r0
  4f9a4c:	e3a00f56 	mov	r0, #344	; 0x158
  4f9a50:	ebfa4a15 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4f9a54:	e1a01006 	mov	r1, r6
  4f9a58:	e1a07000 	mov	r7, r0
  4f9a5c:	eb011aeb 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  4f9a60:	e5847000 	str	r7, [r4]
  4f9a64:	eaffffe9 	b	4f9a10 <_ZN6Parrot14_cleanupSoundsEv+0x1c>
  4f9a68:	0098d57c 	.word	0x0098d57c
  4f9a6c:	008304f4 	.word	0x008304f4
