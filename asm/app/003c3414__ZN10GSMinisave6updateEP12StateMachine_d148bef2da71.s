/* _ZN10GSMinisave6updateEP12StateMachine
 * GSMinisave::update(StateMachine*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11512
 * Address: 0x003c3414  Size: 0xcc
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMinisave
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11512
 * Status: analysis listing
 */

003c3414 <_ZN10GSMinisave6updateEP12StateMachine>:
  3c3414:	e92d4010 	push	{r4, lr}
  3c3418:	e24dd058 	sub	sp, sp, #88	; 0x58
  3c341c:	ebff357a 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c3420:	e5d030bc 	ldrb	r3, [r0, #188]
  3c3424:	e3530000 	cmp	r3, #0	; 0x0
  3c3428:	1a000001 	bne	3c3434 <_ZN10GSMinisave6updateEP12StateMachine+0x20>
  3c342c:	e28dd058 	add	sp, sp, #88	; 0x58
  3c3430:	e8bd8010 	pop	{r4, pc}
  3c3434:	ebff3574 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c3438:	e59030c0 	ldr	r3, [r0, #192]
  3c343c:	e3530002 	cmp	r3, #2	; 0x2
  3c3440:	0a000011 	beq	3c348c <_ZN10GSMinisave6updateEP12StateMachine+0x78>
  3c3444:	ebff3639 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c3448:	e59f2088 	ldr	r2, [pc, #136]	; 3c34d8 <_ZN10GSMinisave6updateEP12StateMachine+0xc4>
  3c344c:	e3a03000 	mov	r3, #0	; 0x0
  3c3450:	e1a0400d 	mov	r4, sp
  3c3454:	e08f2002 	add	r2, pc, r2
  3c3458:	e1a01000 	mov	r1, r0
  3c345c:	e1a0000d 	mov	r0, sp
  3c3460:	eb015b4e 	bl	41a1a0 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1988>
  3c3464:	e1a0000d 	mov	r0, sp
  3c3468:	eb1554e2 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  3c346c:	ebff369a 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3c3470:	ebff8be2 	bl	3a6400 <_ZN12StateMachine8popStateEv>
  3c3474:	ebff3564 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c3478:	e3a03000 	mov	r3, #0	; 0x0
  3c347c:	e5c030f8 	strb	r3, [r0, #248]
  3c3480:	e5c030bc 	strb	r3, [r0, #188]
  3c3484:	e58030c0 	str	r3, [r0, #192]
  3c3488:	eaffffe7 	b	3c342c <_ZN10GSMinisave6updateEP12StateMachine+0x18>
  3c348c:	ebff3627 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c3490:	e59f2044 	ldr	r2, [pc, #68]	; 3c34dc <_ZN10GSMinisave6updateEP12StateMachine+0xc8>
  3c3494:	e28d4028 	add	r4, sp, #40	; 0x28
  3c3498:	e3a03000 	mov	r3, #0	; 0x0
  3c349c:	e08f2002 	add	r2, pc, r2
  3c34a0:	e1a01000 	mov	r1, r0
  3c34a4:	e1a00004 	mov	r0, r4
  3c34a8:	eb015b3c 	bl	41a1a0 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1988>
  3c34ac:	e1a00004 	mov	r0, r4
  3c34b0:	e28d4050 	add	r4, sp, #80	; 0x50
  3c34b4:	eb1554cf 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  3c34b8:	e1a00004 	mov	r0, r4
  3c34bc:	eb02500f 	bl	457500 <_ZN8SaveGameC1Ev>
  3c34c0:	e1a00004 	mov	r0, r4
  3c34c4:	eb02650b 	bl	45c8f8 <_ZN8SaveGame12MiniSaveLoadEv>
  3c34c8:	ebffd324 	bl	3b8160 <_ZN9GS3DStuff13streamingInitEv>
  3c34cc:	e1a00004 	mov	r0, r4
  3c34d0:	eb025025 	bl	45756c <_ZN8SaveGameD1Ev>
  3c34d4:	eaffffe4 	b	3c346c <_ZN10GSMinisave6updateEP12StateMachine+0x58>
  3c34d8:	00969eb8 	.word	0x00969eb8
  3c34dc:	00969e68 	.word	0x00969e68
