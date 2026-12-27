/* _Z10grabAnyOneb
 * grabAnyOne(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12490
 * Address: 0x0056265c  Size: 0x140
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:grabAnyOne
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12490
 * Status: analysis listing
 */

0056265c <_Z10grabAnyOneb>:
  56265c:	e59f3134 	ldr	r3, [pc, #308]	; 562798 <_Z10grabAnyOneb+0x13c>
  562660:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  562664:	e79f6003 	ldr	r6, [pc, r3]
  562668:	e24dd008 	sub	sp, sp, #8	; 0x8
  56266c:	e1a0a000 	mov	sl, r0
  562670:	e1a08001 	mov	r8, r1
  562674:	e28d7004 	add	r7, sp, #4	; 0x4
  562678:	e2869b01 	add	r9, r6, #1024	; 0x400
  56267c:	e5962028 	ldr	r2, [r6, #40]
  562680:	e596302c 	ldr	r3, [r6, #44]
  562684:	e0623003 	rsb	r3, r2, r3
  562688:	e1a031c3 	asr	r3, r3, #3
  56268c:	e0831103 	add	r1, r3, r3, lsl #2
  562690:	e0811201 	add	r1, r1, r1, lsl #4
  562694:	e0811401 	add	r1, r1, r1, lsl #8
  562698:	e0811801 	add	r1, r1, r1, lsl #16
  56269c:	e0833081 	add	r3, r3, r1, lsl #1
  5626a0:	e3530000 	cmp	r3, #0	; 0x0
  5626a4:	13a04000 	movne	r4, #0	; 0x0
  5626a8:	11a05004 	movne	r5, r4
  5626ac:	1a00000b 	bne	5626e0 <_Z10grabAnyOneb+0x84>
  5626b0:	ea000028 	b	562758 <_Z10grabAnyOneb+0xfc>
  5626b4:	e5962028 	ldr	r2, [r6, #40]
  5626b8:	e596302c 	ldr	r3, [r6, #44]
  5626bc:	e0623003 	rsb	r3, r2, r3
  5626c0:	e1a031c3 	asr	r3, r3, #3
  5626c4:	e0831103 	add	r1, r3, r3, lsl #2
  5626c8:	e0811201 	add	r1, r1, r1, lsl #4
  5626cc:	e0811401 	add	r1, r1, r1, lsl #8
  5626d0:	e0811801 	add	r1, r1, r1, lsl #16
  5626d4:	e0833081 	add	r3, r3, r1, lsl #1
  5626d8:	e1550003 	cmp	r5, r3
  5626dc:	2a00001d 	bcs	562758 <_Z10grabAnyOneb+0xfc>
  5626e0:	e7921004 	ldr	r1, [r2, r4]
  5626e4:	e1a00007 	mov	r0, r7
  5626e8:	e1a02008 	mov	r2, r8
  5626ec:	e2855001 	add	r5, r5, #1	; 0x1
  5626f0:	eb0002bd 	bl	5631ec <_Z12grabAllInOnePKcb>
  5626f4:	e59d3004 	ldr	r3, [sp, #4]
  5626f8:	e2844018 	add	r4, r4, #24	; 0x18
  5626fc:	e3530000 	cmp	r3, #0	; 0x0
  562700:	0affffeb 	beq	5626b4 <_Z10grabAnyOneb+0x58>
  562704:	e58a3000 	str	r3, [sl]
  562708:	e3a01001 	mov	r1, #1	; 0x1
  56270c:	e5932000 	ldr	r2, [r3]
  562710:	e512000c 	ldr	r0, [r2, #-12]
  562714:	e2800004 	add	r0, r0, #4	; 0x4
  562718:	e0830000 	add	r0, r3, r0
  56271c:	ebf89147 	bl	386c40 <__aeabi_uwrite8+0x610>
  562720:	e59d4004 	ldr	r4, [sp, #4]
  562724:	e3540000 	cmp	r4, #0	; 0x0
  562728:	0a000007 	beq	56274c <_Z10grabAnyOneb+0xf0>
  56272c:	e5943000 	ldr	r3, [r4]
  562730:	e3a01001 	mov	r1, #1	; 0x1
  562734:	e513600c 	ldr	r6, [r3, #-12]
  562738:	e0845006 	add	r5, r4, r6
  56273c:	e2850004 	add	r0, r5, #4	; 0x4
  562740:	ebf8914c 	bl	386c78 <__aeabi_uwrite8+0x648>
  562744:	e3500000 	cmp	r0, #0	; 0x0
  562748:	0a000009 	beq	562774 <_Z10grabAnyOneb+0x118>
  56274c:	e1a0000a 	mov	r0, sl
  562750:	e28dd008 	add	sp, sp, #8	; 0x8
  562754:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  562758:	e2866040 	add	r6, r6, #64	; 0x40
  56275c:	e1560009 	cmp	r6, r9
  562760:	1affffc5 	bne	56267c <_Z10grabAnyOneb+0x20>
  562764:	e1a0000a 	mov	r0, sl
  562768:	e3a01000 	mov	r1, #0	; 0x0
  56276c:	eb00da05 	bl	598f88 <_ZSt22__uninitialized_move_aIPN12CharacterTab10ModuleInfoES2_13GameAllocatorIS1_EET0_T_S6_S5_RT1_+0xd14>
  562770:	eafffff5 	b	56274c <_Z10grabAnyOneb+0xf0>
  562774:	e1a00005 	mov	r0, r5
  562778:	e7943006 	ldr	r3, [r4, r6]
  56277c:	e1a0e00f 	mov	lr, pc
  562780:	e593f008 	ldr	pc, [r3, #8]
  562784:	e7943006 	ldr	r3, [r4, r6]
  562788:	e1a00005 	mov	r0, r5
  56278c:	e1a0e00f 	mov	lr, pc
  562790:	e593f004 	ldr	pc, [r3, #4]
  562794:	eaffffec 	b	56274c <_Z10grabAnyOneb+0xf0>
  562798:	00925fb0 	.word	0x00925fb0
