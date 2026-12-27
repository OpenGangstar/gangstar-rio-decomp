/* _ZN13ScriptManager16loadDialogSoundsEv
 * ScriptManager::loadDialogSounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17358
 * Address: 0x00554678  Size: 0x1a8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 17358
 * Status: analysis listing
 */

00554678 <_ZN13ScriptManager16loadDialogSoundsEv>:
  554678:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  55467c:	e59f818c 	ldr	r8, [pc, #396]	; 554810 <_ZN13ScriptManager16loadDialogSoundsEv+0x198>
  554680:	e59fa18c 	ldr	sl, [pc, #396]	; 554814 <_ZN13ScriptManager16loadDialogSoundsEv+0x19c>
  554684:	e24dd00c 	sub	sp, sp, #12	; 0xc
  554688:	e08f8008 	add	r8, pc, r8
  55468c:	e59f1184 	ldr	r1, [pc, #388]	; 554818 <_ZN13ScriptManager16loadDialogSoundsEv+0x1a0>
  554690:	e2804e49 	add	r4, r0, #1168	; 0x490
  554694:	e1a05000 	mov	r5, r0
  554698:	e798300a 	ldr	r3, [r8, sl]
  55469c:	e08f1001 	add	r1, pc, r1
  5546a0:	e5933000 	ldr	r3, [r3]
  5546a4:	e1a00003 	mov	r0, r3
  5546a8:	e5933000 	ldr	r3, [r3]
  5546ac:	e1a0e00f 	mov	lr, pc
  5546b0:	e593f01c 	ldr	pc, [r3, #28]
  5546b4:	e3a03000 	mov	r3, #0	; 0x0
  5546b8:	e2841004 	add	r1, r4, #4	; 0x4
  5546bc:	e3a02004 	mov	r2, #4	; 0x4
  5546c0:	e58d0004 	str	r0, [sp, #4]
  5546c4:	e590c000 	ldr	ip, [r0]
  5546c8:	e1a0e00f 	mov	lr, pc
  5546cc:	e59cf014 	ldr	pc, [ip, #20]
  5546d0:	e3a03001 	mov	r3, #1	; 0x1
  5546d4:	e3530000 	cmp	r3, #0	; 0x0
  5546d8:	e58d3000 	str	r3, [sp]
  5546dc:	1a00000f 	bne	554720 <_ZN13ScriptManager16loadDialogSoundsEv+0xa8>
  5546e0:	e2843006 	add	r3, r4, #6	; 0x6
  5546e4:	e2844005 	add	r4, r4, #5	; 0x5
  5546e8:	e5d31001 	ldrb	r1, [r3, #1]
  5546ec:	e1540003 	cmp	r4, r3
  5546f0:	e5542001 	ldrb	r2, [r4, #-1]
  5546f4:	e0212002 	eor	r2, r1, r2
  5546f8:	e5442001 	strb	r2, [r4, #-1]
  5546fc:	e5d31001 	ldrb	r1, [r3, #1]
  554700:	e0222001 	eor	r2, r2, r1
  554704:	e5c32001 	strb	r2, [r3, #1]
  554708:	e5541001 	ldrb	r1, [r4, #-1]
  55470c:	e2433001 	sub	r3, r3, #1	; 0x1
  554710:	e0222001 	eor	r2, r2, r1
  554714:	e5442001 	strb	r2, [r4, #-1]
  554718:	e2844001 	add	r4, r4, #1	; 0x1
  55471c:	3afffff1 	bcc	5546e8 <_ZN13ScriptManager16loadDialogSoundsEv+0x70>
  554720:	e5950494 	ldr	r0, [r5, #1172]
  554724:	e3500000 	cmp	r0, #0	; 0x0
  554728:	1a000008 	bne	554750 <_ZN13ScriptManager16loadDialogSoundsEv+0xd8>
  55472c:	e798300a 	ldr	r3, [r8, sl]
  554730:	e28d1004 	add	r1, sp, #4	; 0x4
  554734:	e5933000 	ldr	r3, [r3]
  554738:	e1a00003 	mov	r0, r3
  55473c:	e5933000 	ldr	r3, [r3]
  554740:	e1a0e00f 	mov	lr, pc
  554744:	e593f014 	ldr	pc, [r3, #20]
  554748:	e28dd00c 	add	sp, sp, #12	; 0xc
  55474c:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  554750:	e59f10c4 	ldr	r1, [pc, #196]	; 55481c <_ZN13ScriptManager16loadDialogSoundsEv+0x1a4>
  554754:	e3a03002 	mov	r3, #2	; 0x2
  554758:	e1a00100 	lsl	r0, r0, #2
  55475c:	e300238b 	movw	r2, #907	; 0x38b
  554760:	e08f1001 	add	r1, pc, r1
  554764:	ebf8ded0 	bl	38c2ac <_Z11CustomAllocjPKcii>
  554768:	e5953494 	ldr	r3, [r5, #1172]
  55476c:	e3530000 	cmp	r3, #0	; 0x0
  554770:	e5850498 	str	r0, [r5, #1176]
  554774:	daffffec 	ble	55472c <_ZN13ScriptManager16loadDialogSoundsEv+0xb4>
  554778:	e3a04000 	mov	r4, #0	; 0x0
  55477c:	e3a07001 	mov	r7, #1	; 0x1
  554780:	e59dc004 	ldr	ip, [sp, #4]
  554784:	e1a06104 	lsl	r6, r4, #2
  554788:	e0801006 	add	r1, r0, r6
  55478c:	e3a03000 	mov	r3, #0	; 0x0
  554790:	e1a0000c 	mov	r0, ip
  554794:	e3a02004 	mov	r2, #4	; 0x4
  554798:	e59cc000 	ldr	ip, [ip]
  55479c:	e1a0e00f 	mov	lr, pc
  5547a0:	e59cf014 	ldr	pc, [ip, #20]
  5547a4:	e3570000 	cmp	r7, #0	; 0x0
  5547a8:	e58d7000 	str	r7, [sp]
  5547ac:	e5953498 	ldr	r3, [r5, #1176]
  5547b0:	1a000010 	bne	5547f8 <_ZN13ScriptManager16loadDialogSoundsEv+0x180>
  5547b4:	e0836006 	add	r6, r3, r6
  5547b8:	e2863002 	add	r3, r6, #2	; 0x2
  5547bc:	e2866001 	add	r6, r6, #1	; 0x1
  5547c0:	e5d31001 	ldrb	r1, [r3, #1]
  5547c4:	e1560003 	cmp	r6, r3
  5547c8:	e5562001 	ldrb	r2, [r6, #-1]
  5547cc:	e0212002 	eor	r2, r1, r2
  5547d0:	e5462001 	strb	r2, [r6, #-1]
  5547d4:	e5d31001 	ldrb	r1, [r3, #1]
  5547d8:	e0222001 	eor	r2, r2, r1
  5547dc:	e5c32001 	strb	r2, [r3, #1]
  5547e0:	e5561001 	ldrb	r1, [r6, #-1]
  5547e4:	e2433001 	sub	r3, r3, #1	; 0x1
  5547e8:	e0222001 	eor	r2, r2, r1
  5547ec:	e5462001 	strb	r2, [r6, #-1]
  5547f0:	e2866001 	add	r6, r6, #1	; 0x1
  5547f4:	3afffff1 	bcc	5547c0 <_ZN13ScriptManager16loadDialogSoundsEv+0x148>
  5547f8:	e5953494 	ldr	r3, [r5, #1172]
  5547fc:	e2844001 	add	r4, r4, #1	; 0x1
  554800:	e1530004 	cmp	r3, r4
  554804:	daffffc8 	ble	55472c <_ZN13ScriptManager16loadDialogSoundsEv+0xb4>
  554808:	e5950498 	ldr	r0, [r5, #1176]
  55480c:	eaffffdb 	b	554780 <_ZN13ScriptManager16loadDialogSoundsEv+0x108>
  554810:	00930e1c 	.word	0x00930e1c
  554814:	00000dcc 	.word	0x00000dcc
  554818:	007f76cc 	.word	0x007f76cc
  55481c:	007f743c 	.word	0x007f743c
