/* _ZN13GhettoBlaster14_cleanupSoundsEv
 * GhettoBlaster::_cleanupSounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5655
 * Address: 0x004f8580  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GhettoBlaster
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5655
 * Status: analysis listing
 */

004f8580 <_ZN13GhettoBlaster14_cleanupSoundsEv>:
  4f8580:	e59f306c 	ldr	r3, [pc, #108]	; 4f85f4 <_ZN13GhettoBlaster14_cleanupSoundsEv+0x74>
  4f8584:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4f8588:	e79f4003 	ldr	r4, [pc, r3]
  4f858c:	e1a05000 	mov	r5, r0
  4f8590:	e5947000 	ldr	r7, [r4]
  4f8594:	e3570000 	cmp	r7, #0	; 0x0
  4f8598:	0a000008 	beq	4f85c0 <_ZN13GhettoBlaster14_cleanupSoundsEv+0x40>
  4f859c:	e2855f56 	add	r5, r5, #344	; 0x158
  4f85a0:	e1a00007 	mov	r0, r7
  4f85a4:	e1a01005 	mov	r1, r5
  4f85a8:	e3a02000 	mov	r2, #0	; 0x0
  4f85ac:	eb0123c4 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  4f85b0:	e1a00007 	mov	r0, r7
  4f85b4:	e1a01005 	mov	r1, r5
  4f85b8:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  4f85bc:	ea012323 	b	541250 <_ZN12SoundManager18resetEmitterHandleERN3vox13EmitterHandleE>
  4f85c0:	eb106044 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  4f85c4:	e59f102c 	ldr	r1, [pc, #44]	; 4f85f8 <_ZN13GhettoBlaster14_cleanupSoundsEv+0x78>
  4f85c8:	e30021df 	movw	r2, #479	; 0x1df
  4f85cc:	e3a03001 	mov	r3, #1	; 0x1
  4f85d0:	e08f1001 	add	r1, pc, r1
  4f85d4:	e1a06000 	mov	r6, r0
  4f85d8:	e3a00f56 	mov	r0, #344	; 0x158
  4f85dc:	ebfa4f32 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4f85e0:	e1a01006 	mov	r1, r6
  4f85e4:	e1a07000 	mov	r7, r0
  4f85e8:	eb012008 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  4f85ec:	e5847000 	str	r7, [r4]
  4f85f0:	eaffffe9 	b	4f859c <_ZN13GhettoBlaster14_cleanupSoundsEv+0x1c>
  4f85f4:	0098e9f0 	.word	0x0098e9f0
  4f85f8:	00831968 	.word	0x00831968
