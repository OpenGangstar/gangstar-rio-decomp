/* _ZN11DataSharing4initEP7_jclass
 * DataSharing::init(_jclass*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2043
 * Address: 0x0037f544  Size: 0x1dc
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataSharing
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2043
 * Status: analysis listing
 */

0037f544 <_ZN11DataSharing4initEP7_jclass>:
  37f544:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  37f548:	e59f4194 	ldr	r4, [pc, #404]	; 37f6e4 <_ZN11DataSharing4initEP7_jclass+0x1a0>
  37f54c:	e59f6194 	ldr	r6, [pc, #404]	; 37f6e8 <_ZN11DataSharing4initEP7_jclass+0x1a4>
  37f550:	e24dd008 	sub	sp, sp, #8	; 0x8
  37f554:	e08f4004 	add	r4, pc, r4
  37f558:	e1a07000 	mov	r7, r0
  37f55c:	e7943006 	ldr	r3, [r4, r6]
  37f560:	e5935000 	ldr	r5, [r3]
  37f564:	e3550000 	cmp	r5, #0	; 0x0
  37f568:	0a000001 	beq	37f574 <_ZN11DataSharing4initEP7_jclass+0x30>
  37f56c:	e28dd008 	add	sp, sp, #8	; 0x8
  37f570:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  37f574:	e59f9170 	ldr	r9, [pc, #368]	; 37f6ec <_ZN11DataSharing4initEP7_jclass+0x1a8>
  37f578:	e28d8008 	add	r8, sp, #8	; 0x8
  37f57c:	e3002006 	movw	r2, #6	; 0x6
  37f580:	e5285004 	str	r5, [r8, #-4]!
  37f584:	e3402001 	movt	r2, #1	; 0x1
  37f588:	e794a009 	ldr	sl, [r4, r9]
  37f58c:	e1a01008 	mov	r1, r8
  37f590:	e59a3000 	ldr	r3, [sl]
  37f594:	e1a00003 	mov	r0, r3
  37f598:	e5933000 	ldr	r3, [r3]
  37f59c:	e1a0e00f 	mov	lr, pc
  37f5a0:	e593f018 	ldr	pc, [r3, #24]
  37f5a4:	e3700002 	cmn	r0, #2	; 0x2
  37f5a8:	1a000007 	bne	37f5cc <_ZN11DataSharing4initEP7_jclass+0x88>
  37f5ac:	e59a3000 	ldr	r3, [sl]
  37f5b0:	e1a02005 	mov	r2, r5
  37f5b4:	e1a01008 	mov	r1, r8
  37f5b8:	e3a05001 	mov	r5, #1	; 0x1
  37f5bc:	e1a00003 	mov	r0, r3
  37f5c0:	e5933000 	ldr	r3, [r3]
  37f5c4:	e1a0e00f 	mov	lr, pc
  37f5c8:	e593f010 	ldr	pc, [r3, #16]
  37f5cc:	e59d3004 	ldr	r3, [sp, #4]
  37f5d0:	e1a01007 	mov	r1, r7
  37f5d4:	e1a00003 	mov	r0, r3
  37f5d8:	e5933000 	ldr	r3, [r3]
  37f5dc:	e1a0e00f 	mov	lr, pc
  37f5e0:	e593f054 	ldr	pc, [r3, #84]
  37f5e4:	e7946006 	ldr	r6, [r4, r6]
  37f5e8:	e59dc004 	ldr	ip, [sp, #4]
  37f5ec:	e59f20fc 	ldr	r2, [pc, #252]	; 37f6f0 <_ZN11DataSharing4initEP7_jclass+0x1ac>
  37f5f0:	e08f2002 	add	r2, pc, r2
  37f5f4:	e1a03000 	mov	r3, r0
  37f5f8:	e5863000 	str	r3, [r6]
  37f5fc:	e59f30f0 	ldr	r3, [pc, #240]	; 37f6f4 <_ZN11DataSharing4initEP7_jclass+0x1b0>
  37f600:	e1a01000 	mov	r1, r0
  37f604:	e1a0000c 	mov	r0, ip
  37f608:	e59cc000 	ldr	ip, [ip]
  37f60c:	e08f3003 	add	r3, pc, r3
  37f610:	e1a0e00f 	mov	lr, pc
  37f614:	e59cf1c4 	ldr	pc, [ip, #452]
  37f618:	e59f30d8 	ldr	r3, [pc, #216]	; 37f6f8 <_ZN11DataSharing4initEP7_jclass+0x1b4>
  37f61c:	e59dc004 	ldr	ip, [sp, #4]
  37f620:	e59f20d4 	ldr	r2, [pc, #212]	; 37f6fc <_ZN11DataSharing4initEP7_jclass+0x1b8>
  37f624:	e794e003 	ldr	lr, [r4, r3]
  37f628:	e59f30d0 	ldr	r3, [pc, #208]	; 37f700 <_ZN11DataSharing4initEP7_jclass+0x1bc>
  37f62c:	e08f2002 	add	r2, pc, r2
  37f630:	e5961000 	ldr	r1, [r6]
  37f634:	e08f3003 	add	r3, pc, r3
  37f638:	e58e0000 	str	r0, [lr]
  37f63c:	e1a0000c 	mov	r0, ip
  37f640:	e59cc000 	ldr	ip, [ip]
  37f644:	e1a0e00f 	mov	lr, pc
  37f648:	e59cf1c4 	ldr	pc, [ip, #452]
  37f64c:	e59f30b0 	ldr	r3, [pc, #176]	; 37f704 <_ZN11DataSharing4initEP7_jclass+0x1c0>
  37f650:	e59dc004 	ldr	ip, [sp, #4]
  37f654:	e59f20ac 	ldr	r2, [pc, #172]	; 37f708 <_ZN11DataSharing4initEP7_jclass+0x1c4>
  37f658:	e794e003 	ldr	lr, [r4, r3]
  37f65c:	e59f30a8 	ldr	r3, [pc, #168]	; 37f70c <_ZN11DataSharing4initEP7_jclass+0x1c8>
  37f660:	e08f2002 	add	r2, pc, r2
  37f664:	e5961000 	ldr	r1, [r6]
  37f668:	e08f3003 	add	r3, pc, r3
  37f66c:	e58e0000 	str	r0, [lr]
  37f670:	e1a0000c 	mov	r0, ip
  37f674:	e59cc000 	ldr	ip, [ip]
  37f678:	e1a0e00f 	mov	lr, pc
  37f67c:	e59cf1c4 	ldr	pc, [ip, #452]
  37f680:	e59f3088 	ldr	r3, [pc, #136]	; 37f710 <_ZN11DataSharing4initEP7_jclass+0x1cc>
  37f684:	e59dc004 	ldr	ip, [sp, #4]
  37f688:	e59f2084 	ldr	r2, [pc, #132]	; 37f714 <_ZN11DataSharing4initEP7_jclass+0x1d0>
  37f68c:	e794e003 	ldr	lr, [r4, r3]
  37f690:	e59f3080 	ldr	r3, [pc, #128]	; 37f718 <_ZN11DataSharing4initEP7_jclass+0x1d4>
  37f694:	e08f2002 	add	r2, pc, r2
  37f698:	e5961000 	ldr	r1, [r6]
  37f69c:	e08f3003 	add	r3, pc, r3
  37f6a0:	e58e0000 	str	r0, [lr]
  37f6a4:	e1a0000c 	mov	r0, ip
  37f6a8:	e59cc000 	ldr	ip, [ip]
  37f6ac:	e1a0e00f 	mov	lr, pc
  37f6b0:	e59cf1c4 	ldr	pc, [ip, #452]
  37f6b4:	e59f3060 	ldr	r3, [pc, #96]	; 37f71c <_ZN11DataSharing4initEP7_jclass+0x1d8>
  37f6b8:	e3550000 	cmp	r5, #0	; 0x0
  37f6bc:	e7943003 	ldr	r3, [r4, r3]
  37f6c0:	e5830000 	str	r0, [r3]
  37f6c4:	0affffa8 	beq	37f56c <_ZN11DataSharing4initEP7_jclass+0x28>
  37f6c8:	e7943009 	ldr	r3, [r4, r9]
  37f6cc:	e5933000 	ldr	r3, [r3]
  37f6d0:	e1a00003 	mov	r0, r3
  37f6d4:	e5933000 	ldr	r3, [r3]
  37f6d8:	e1a0e00f 	mov	lr, pc
  37f6dc:	e593f014 	ldr	pc, [r3, #20]
  37f6e0:	eaffffa1 	b	37f56c <_ZN11DataSharing4initEP7_jclass+0x28>
  37f6e4:	00b05f50 	.word	0x00b05f50
  37f6e8:	00000ffc 	.word	0x00000ffc
  37f6ec:	000030c4 	.word	0x000030c4
  37f6f0:	009aa174 	.word	0x009aa174
  37f6f4:	00910acc 	.word	0x00910acc
  37f6f8:	00002374 	.word	0x00002374
  37f6fc:	009aa148 	.word	0x009aa148
  37f700:	00910ad8 	.word	0x00910ad8
  37f704:	00004694 	.word	0x00004694
  37f708:	009aa124 	.word	0x009aa124
  37f70c:	009102b0 	.word	0x009102b0
  37f710:	00001d58 	.word	0x00001d58
  37f714:	009aa104 	.word	0x009aa104
  37f718:	00910b24 	.word	0x00910b24
  37f71c:	00003bcc 	.word	0x00003bcc
