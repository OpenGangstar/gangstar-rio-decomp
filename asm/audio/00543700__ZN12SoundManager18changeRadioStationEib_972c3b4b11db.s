/* _ZN12SoundManager18changeRadioStationEib
 * SoundManager::changeRadioStation(int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 196
 * Address: 0x00543700  Size: 0xdc
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 196
 * Status: analysis listing
 */

00543700 <_ZN12SoundManager18changeRadioStationEib>:
  543700:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  543704:	e59030c4 	ldr	r3, [r0, #196]
  543708:	e24dd034 	sub	sp, sp, #52	; 0x34
  54370c:	e1a04000 	mov	r4, r0
  543710:	e2133001 	ands	r3, r3, #1	; 0x1
  543714:	e1a05001 	mov	r5, r1
  543718:	e1a07002 	mov	r7, r2
  54371c:	1a00000f 	bne	543760 <_ZN12SoundManager18changeRadioStationEib+0x60>
  543720:	e3510000 	cmp	r1, #0	; 0x0
  543724:	e5841134 	str	r1, [r4, #308]
  543728:	b1a02003 	movlt	r2, r3
  54372c:	b5803134 	strlt	r3, [r0, #308]
  543730:	ba000000 	blt	543738 <_ZN12SoundManager18changeRadioStationEib+0x38>
  543734:	e1a02005 	mov	r2, r5
  543738:	e5943124 	ldr	r3, [r4, #292]
  54373c:	e1530002 	cmp	r3, r2
  543740:	d2433001 	suble	r3, r3, #1	; 0x1
  543744:	d5843134 	strle	r3, [r4, #308]
  543748:	ebf91cea 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  54374c:	e1a01005 	mov	r1, r5
  543750:	e59000a4 	ldr	r0, [r0, #164]
  543754:	ebfbcf51 	bl	4374a0 <_ZN5Radio10setStationEi>
  543758:	e28dd034 	add	sp, sp, #52	; 0x34
  54375c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  543760:	e2806098 	add	r6, r0, #152	; 0x98
  543764:	eb000034 	bl	54383c <_ZN12SoundManager24recordRadioListeningTimeEv>
  543768:	e1a00004 	mov	r0, r4
  54376c:	e1a01006 	mov	r1, r6
  543770:	e3a02000 	mov	r2, #0	; 0x0
  543774:	ebfff752 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  543778:	e3570000 	cmp	r7, #0	; 0x0
  54377c:	1a000005 	bne	543798 <_ZN12SoundManager18changeRadioStationEib+0x98>
  543780:	e3550000 	cmp	r5, #0	; 0x0
  543784:	e5845134 	str	r5, [r4, #308]
  543788:	b3a02000 	movlt	r2, #0	; 0x0
  54378c:	b5842134 	strlt	r2, [r4, #308]
  543790:	aaffffe7 	bge	543734 <_ZN12SoundManager18changeRadioStationEib+0x34>
  543794:	eaffffe7 	b	543738 <_ZN12SoundManager18changeRadioStationEib+0x38>
  543798:	e59f2038 	ldr	r2, [pc, #56]	; 5437d8 <_ZN12SoundManager18changeRadioStationEib+0xd8>
  54379c:	e28d7008 	add	r7, sp, #8	; 0x8
  5437a0:	e3a03000 	mov	r3, #0	; 0x0
  5437a4:	e1a00007 	mov	r0, r7
  5437a8:	e08f2002 	add	r2, pc, r2
  5437ac:	e1a01004 	mov	r1, r4
  5437b0:	eddf7a07 	flds	s15, [pc, #28]
  5437b4:	edcd7a00 	fsts	s15, [sp]
  5437b8:	eb002b7b 	bl	54e5ac <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x210>
  5437bc:	e1a00006 	mov	r0, r6
  5437c0:	e1a01007 	mov	r1, r7
  5437c4:	eb0f546e 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  5437c8:	e1a00007 	mov	r0, r7
  5437cc:	eb0f5409 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  5437d0:	eaffffea 	b	543780 <_ZN12SoundManager18changeRadioStationEib+0x80>
  5437d4:	3e4ccccd 	.word	0x3e4ccccd
  5437d8:	008031f4 	.word	0x008031f4
