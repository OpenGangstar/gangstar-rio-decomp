/* _Z29isAndroidOrientationAvailablev
 * isAndroidOrientationAvailable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27987
 * Address: 0x005476a4  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:isAndroidOrientationAvailable
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27987
 * Status: analysis listing
 */

005476a4 <_Z29isAndroidOrientationAvailablev>:
  5476a4:	e92d4010 	push	{r4, lr}
  5476a8:	e24dd008 	sub	sp, sp, #8	; 0x8
  5476ac:	e28d1008 	add	r1, sp, #8	; 0x8
  5476b0:	e3a03000 	mov	r3, #0	; 0x0
  5476b4:	e1a02003 	mov	r2, r3
  5476b8:	e5213004 	str	r3, [r1, #-4]!
  5476bc:	e59f3094 	ldr	r3, [pc, #148]	; 547758 <_Z29isAndroidOrientationAvailablev+0xb4>
  5476c0:	e79f3003 	ldr	r3, [pc, r3]
  5476c4:	e5933000 	ldr	r3, [r3]
  5476c8:	e1a00003 	mov	r0, r3
  5476cc:	e5933000 	ldr	r3, [r3]
  5476d0:	e1a0e00f 	mov	lr, pc
  5476d4:	e593f010 	ldr	pc, [r3, #16]
  5476d8:	e59d3004 	ldr	r3, [sp, #4]
  5476dc:	e59f1078 	ldr	r1, [pc, #120]	; 54775c <_Z29isAndroidOrientationAvailablev+0xb8>
  5476e0:	e1a00003 	mov	r0, r3
  5476e4:	e08f1001 	add	r1, pc, r1
  5476e8:	e5933000 	ldr	r3, [r3]
  5476ec:	e1a0e00f 	mov	lr, pc
  5476f0:	e593f018 	ldr	pc, [r3, #24]
  5476f4:	e59d3004 	ldr	r3, [sp, #4]
  5476f8:	e1a01000 	mov	r1, r0
  5476fc:	e1a00003 	mov	r0, r3
  547700:	e5933000 	ldr	r3, [r3]
  547704:	e1a0e00f 	mov	lr, pc
  547708:	e593f064 	ldr	pc, [r3, #100]
  54770c:	e59d3004 	ldr	r3, [sp, #4]
  547710:	e59f2048 	ldr	r2, [pc, #72]	; 547760 <_Z29isAndroidOrientationAvailablev+0xbc>
  547714:	e593c000 	ldr	ip, [r3]
  547718:	e08f2002 	add	r2, pc, r2
  54771c:	e1a04000 	mov	r4, r0
  547720:	e1a01000 	mov	r1, r0
  547724:	e1a00003 	mov	r0, r3
  547728:	e59f3034 	ldr	r3, [pc, #52]	; 547764 <_Z29isAndroidOrientationAvailablev+0xc0>
  54772c:	e08f3003 	add	r3, pc, r3
  547730:	e1a0e00f 	mov	lr, pc
  547734:	e59cf1c4 	ldr	pc, [ip, #452]
  547738:	e1a01004 	mov	r1, r4
  54773c:	e1a02000 	mov	r2, r0
  547740:	e59d0004 	ldr	r0, [sp, #4]
  547744:	ebf8a810 	bl	37178c <_ZN7_JNIEnv23CallStaticBooleanMethodEP7_jclassP10_jmethodIDz>
  547748:	e2500000 	subs	r0, r0, #0	; 0x0
  54774c:	13a00001 	movne	r0, #1	; 0x1
  547750:	e28dd008 	add	sp, sp, #8	; 0x8
  547754:	e8bd8010 	pop	{r4, pc}
  547758:	0093fae0 	.word	0x0093fae0
  54775c:	007ff60c 	.word	0x007ff60c
  547760:	007ff744 	.word	0x007ff744
  547764:	00748264 	.word	0x00748264
