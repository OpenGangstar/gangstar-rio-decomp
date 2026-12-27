/* _ZN11DataSharing14setSharedValueEPKcS1_
 * DataSharing::setSharedValue(char const*, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26380
 * Address: 0x0037f720  Size: 0x11c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataSharing
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26380
 * Status: analysis listing
 */

0037f720 <_ZN11DataSharing14setSharedValueEPKcS1_>:
  37f720:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  37f724:	e59f4100 	ldr	r4, [pc, #256]	; 37f82c <_ZN11DataSharing14setSharedValueEPKcS1_+0x10c>
  37f728:	e59fa100 	ldr	sl, [pc, #256]	; 37f830 <_ZN11DataSharing14setSharedValueEPKcS1_+0x110>
  37f72c:	e24dd010 	sub	sp, sp, #16	; 0x10
  37f730:	e08f4004 	add	r4, pc, r4
  37f734:	e28d5010 	add	r5, sp, #16	; 0x10
  37f738:	e3002006 	movw	r2, #6	; 0x6
  37f73c:	e1a08000 	mov	r8, r0
  37f740:	e794600a 	ldr	r6, [r4, sl]
  37f744:	e1a09001 	mov	r9, r1
  37f748:	e3402001 	movt	r2, #1	; 0x1
  37f74c:	e3a07000 	mov	r7, #0	; 0x0
  37f750:	e5257004 	str	r7, [r5, #-4]!
  37f754:	e1a01005 	mov	r1, r5
  37f758:	e5963000 	ldr	r3, [r6]
  37f75c:	e1a00003 	mov	r0, r3
  37f760:	e5933000 	ldr	r3, [r3]
  37f764:	e1a0e00f 	mov	lr, pc
  37f768:	e593f018 	ldr	pc, [r3, #24]
  37f76c:	e3700002 	cmn	r0, #2	; 0x2
  37f770:	1a000007 	bne	37f794 <_ZN11DataSharing14setSharedValueEPKcS1_+0x74>
  37f774:	e5963000 	ldr	r3, [r6]
  37f778:	e1a02007 	mov	r2, r7
  37f77c:	e1a01005 	mov	r1, r5
  37f780:	e3a07001 	mov	r7, #1	; 0x1
  37f784:	e1a00003 	mov	r0, r3
  37f788:	e5933000 	ldr	r3, [r3]
  37f78c:	e1a0e00f 	mov	lr, pc
  37f790:	e593f010 	ldr	pc, [r3, #16]
  37f794:	e1a00008 	mov	r0, r8
  37f798:	eb00011a 	bl	37fc08 <_ZN11DataSharing12charToStringEPKc>
  37f79c:	e1a06000 	mov	r6, r0
  37f7a0:	e1a00009 	mov	r0, r9
  37f7a4:	eb000117 	bl	37fc08 <_ZN11DataSharing12charToStringEPKc>
  37f7a8:	e59f2084 	ldr	r2, [pc, #132]	; 37f834 <_ZN11DataSharing14setSharedValueEPKcS1_+0x114>
  37f7ac:	e1a03006 	mov	r3, r6
  37f7b0:	e7941002 	ldr	r1, [r4, r2]
  37f7b4:	e59f207c 	ldr	r2, [pc, #124]	; 37f838 <_ZN11DataSharing14setSharedValueEPKcS1_+0x118>
  37f7b8:	e7942002 	ldr	r2, [r4, r2]
  37f7bc:	e1a05000 	mov	r5, r0
  37f7c0:	e59d000c 	ldr	r0, [sp, #12]
  37f7c4:	e58d5000 	str	r5, [sp]
  37f7c8:	e5922000 	ldr	r2, [r2]
  37f7cc:	e5911000 	ldr	r1, [r1]
  37f7d0:	ebffc814 	bl	371828 <_ZN7_JNIEnv20CallStaticVoidMethodEP7_jclassP10_jmethodIDz>
  37f7d4:	e59d300c 	ldr	r3, [sp, #12]
  37f7d8:	e1a01006 	mov	r1, r6
  37f7dc:	e1a00003 	mov	r0, r3
  37f7e0:	e5933000 	ldr	r3, [r3]
  37f7e4:	e1a0e00f 	mov	lr, pc
  37f7e8:	e593f05c 	ldr	pc, [r3, #92]
  37f7ec:	e59d300c 	ldr	r3, [sp, #12]
  37f7f0:	e1a01005 	mov	r1, r5
  37f7f4:	e1a00003 	mov	r0, r3
  37f7f8:	e5933000 	ldr	r3, [r3]
  37f7fc:	e1a0e00f 	mov	lr, pc
  37f800:	e593f05c 	ldr	pc, [r3, #92]
  37f804:	e3570000 	cmp	r7, #0	; 0x0
  37f808:	0a000005 	beq	37f824 <_ZN11DataSharing14setSharedValueEPKcS1_+0x104>
  37f80c:	e794300a 	ldr	r3, [r4, sl]
  37f810:	e5933000 	ldr	r3, [r3]
  37f814:	e1a00003 	mov	r0, r3
  37f818:	e5933000 	ldr	r3, [r3]
  37f81c:	e1a0e00f 	mov	lr, pc
  37f820:	e593f014 	ldr	pc, [r3, #20]
  37f824:	e28dd010 	add	sp, sp, #16	; 0x10
  37f828:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  37f82c:	00b05d74 	.word	0x00b05d74
  37f830:	000030c4 	.word	0x000030c4
  37f834:	00000ffc 	.word	0x00000ffc
  37f838:	00002374 	.word	0x00002374
