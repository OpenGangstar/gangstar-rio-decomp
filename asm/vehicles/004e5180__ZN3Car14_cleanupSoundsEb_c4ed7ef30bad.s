/* _ZN3Car14_cleanupSoundsEb
 * Car::_cleanupSounds(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34540
 * Address: 0x004e5180  Size: 0xcc
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Car; source candidate from embedded path
 * Source file candidate: Car.cpp
 * Section: .text
 * Alias symbol indices: 34540
 * Status: analysis listing
 */

004e5180 <_ZN3Car14_cleanupSoundsEb>:
  4e5180:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4e5184:	e1a04000 	mov	r4, r0
  4e5188:	eb050789 	bl	626fb4 <_ZN7Vehicle14_cleanupSoundsEb>
  4e518c:	e59f30b0 	ldr	r3, [pc, #176]	; 4e5244 <_ZN3Car14_cleanupSoundsEb+0xc4>
  4e5190:	e79f5003 	ldr	r5, [pc, r3]
  4e5194:	e5957000 	ldr	r7, [r5]
  4e5198:	e3570000 	cmp	r7, #0	; 0x0
  4e519c:	0a00001b 	beq	4e5210 <_ZN3Car14_cleanupSoundsEb+0x90>
  4e51a0:	e2846e83 	add	r6, r4, #2096	; 0x830
  4e51a4:	e2845b01 	add	r5, r4, #1024	; 0x400
  4e51a8:	e2866008 	add	r6, r6, #8	; 0x8
  4e51ac:	e30c2ccd 	movw	r2, #52429	; 0xcccd
  4e51b0:	e2855008 	add	r5, r5, #8	; 0x8
  4e51b4:	e1a00007 	mov	r0, r7
  4e51b8:	e1a01006 	mov	r1, r6
  4e51bc:	e3432e4c 	movt	r2, #15948	; 0x3e4c
  4e51c0:	eb0170bf 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  4e51c4:	e2844e43 	add	r4, r4, #1072	; 0x430
  4e51c8:	e1a00007 	mov	r0, r7
  4e51cc:	e1a01005 	mov	r1, r5
  4e51d0:	e3a02000 	mov	r2, #0	; 0x0
  4e51d4:	eb0170ba 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  4e51d8:	e3a02000 	mov	r2, #0	; 0x0
  4e51dc:	e1a00007 	mov	r0, r7
  4e51e0:	e1a01004 	mov	r1, r4
  4e51e4:	eb0170b6 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  4e51e8:	e1a00007 	mov	r0, r7
  4e51ec:	e1a01006 	mov	r1, r6
  4e51f0:	eb017016 	bl	541250 <_ZN12SoundManager18resetEmitterHandleERN3vox13EmitterHandleE>
  4e51f4:	e1a00007 	mov	r0, r7
  4e51f8:	e1a01005 	mov	r1, r5
  4e51fc:	eb017013 	bl	541250 <_ZN12SoundManager18resetEmitterHandleERN3vox13EmitterHandleE>
  4e5200:	e1a00007 	mov	r0, r7
  4e5204:	e1a01004 	mov	r1, r4
  4e5208:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  4e520c:	ea01700f 	b	541250 <_ZN12SoundManager18resetEmitterHandleERN3vox13EmitterHandleE>
  4e5210:	eb10ad30 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  4e5214:	e59f102c 	ldr	r1, [pc, #44]	; 4e5248 <_ZN3Car14_cleanupSoundsEb+0xc8>
  4e5218:	e30021df 	movw	r2, #479	; 0x1df
  4e521c:	e3a03001 	mov	r3, #1	; 0x1
  4e5220:	e08f1001 	add	r1, pc, r1
  4e5224:	e1a06000 	mov	r6, r0
  4e5228:	e3a00f56 	mov	r0, #344	; 0x158
  4e522c:	ebfa9c1e 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4e5230:	e1a01006 	mov	r1, r6
  4e5234:	e1a07000 	mov	r7, r0
  4e5238:	eb016cf4 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  4e523c:	e5857000 	str	r7, [r5]
  4e5240:	eaffffd6 	b	4e51a0 <_ZN3Car14_cleanupSoundsEb+0x20>
  4e5244:	009a1de8 	.word	0x009a1de8
  4e5248:	00844d18 	.word	0x00844d18
