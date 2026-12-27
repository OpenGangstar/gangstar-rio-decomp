/* _Z22isAndroidFirstLaunchedv
 * isAndroidFirstLaunched()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22894
 * Address: 0x00547768  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:isAndroidFirstLaunched
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22894
 * Status: analysis listing
 */

00547768 <_Z22isAndroidFirstLaunchedv>:
  547768:	e92d4010 	push	{r4, lr}
  54776c:	e24dd008 	sub	sp, sp, #8	; 0x8
  547770:	e28d1008 	add	r1, sp, #8	; 0x8
  547774:	e3a03000 	mov	r3, #0	; 0x0
  547778:	e1a02003 	mov	r2, r3
  54777c:	e5213004 	str	r3, [r1, #-4]!
  547780:	e59f3094 	ldr	r3, [pc, #148]	; 54781c <_Z22isAndroidFirstLaunchedv+0xb4>
  547784:	e79f3003 	ldr	r3, [pc, r3]
  547788:	e5933000 	ldr	r3, [r3]
  54778c:	e1a00003 	mov	r0, r3
  547790:	e5933000 	ldr	r3, [r3]
  547794:	e1a0e00f 	mov	lr, pc
  547798:	e593f010 	ldr	pc, [r3, #16]
  54779c:	e59d3004 	ldr	r3, [sp, #4]
  5477a0:	e59f1078 	ldr	r1, [pc, #120]	; 547820 <_Z22isAndroidFirstLaunchedv+0xb8>
  5477a4:	e1a00003 	mov	r0, r3
  5477a8:	e08f1001 	add	r1, pc, r1
  5477ac:	e5933000 	ldr	r3, [r3]
  5477b0:	e1a0e00f 	mov	lr, pc
  5477b4:	e593f018 	ldr	pc, [r3, #24]
  5477b8:	e59d3004 	ldr	r3, [sp, #4]
  5477bc:	e1a01000 	mov	r1, r0
  5477c0:	e1a00003 	mov	r0, r3
  5477c4:	e5933000 	ldr	r3, [r3]
  5477c8:	e1a0e00f 	mov	lr, pc
  5477cc:	e593f064 	ldr	pc, [r3, #100]
  5477d0:	e59d3004 	ldr	r3, [sp, #4]
  5477d4:	e59f2048 	ldr	r2, [pc, #72]	; 547824 <_Z22isAndroidFirstLaunchedv+0xbc>
  5477d8:	e593c000 	ldr	ip, [r3]
  5477dc:	e08f2002 	add	r2, pc, r2
  5477e0:	e1a04000 	mov	r4, r0
  5477e4:	e1a01000 	mov	r1, r0
  5477e8:	e1a00003 	mov	r0, r3
  5477ec:	e59f3034 	ldr	r3, [pc, #52]	; 547828 <_Z22isAndroidFirstLaunchedv+0xc0>
  5477f0:	e08f3003 	add	r3, pc, r3
  5477f4:	e1a0e00f 	mov	lr, pc
  5477f8:	e59cf1c4 	ldr	pc, [ip, #452]
  5477fc:	e1a01004 	mov	r1, r4
  547800:	e1a02000 	mov	r2, r0
  547804:	e59d0004 	ldr	r0, [sp, #4]
  547808:	ebf8a7df 	bl	37178c <_ZN7_JNIEnv23CallStaticBooleanMethodEP7_jclassP10_jmethodIDz>
  54780c:	e2500000 	subs	r0, r0, #0	; 0x0
  547810:	13a00001 	movne	r0, #1	; 0x1
  547814:	e28dd008 	add	sp, sp, #8	; 0x8
  547818:	e8bd8010 	pop	{r4, pc}
  54781c:	0093fa1c 	.word	0x0093fa1c
  547820:	007ff548 	.word	0x007ff548
  547824:	007ff6a0 	.word	0x007ff6a0
  547828:	007481a0 	.word	0x007481a0
