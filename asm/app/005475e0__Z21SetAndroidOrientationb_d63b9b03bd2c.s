/* _Z21SetAndroidOrientationb
 * SetAndroidOrientation(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3354
 * Address: 0x005475e0  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:SetAndroidOrientation
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3354
 * Status: analysis listing
 */

005475e0 <_Z21SetAndroidOrientationb>:
  5475e0:	e92d4030 	push	{r4, r5, lr}
  5475e4:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5475e8:	e28d1008 	add	r1, sp, #8	; 0x8
  5475ec:	e3a03000 	mov	r3, #0	; 0x0
  5475f0:	e1a02003 	mov	r2, r3
  5475f4:	e1a05000 	mov	r5, r0
  5475f8:	e5213004 	str	r3, [r1, #-4]!
  5475fc:	e59f3090 	ldr	r3, [pc, #144]	; 547694 <_Z21SetAndroidOrientationb+0xb4>
  547600:	e79f3003 	ldr	r3, [pc, r3]
  547604:	e5933000 	ldr	r3, [r3]
  547608:	e1a00003 	mov	r0, r3
  54760c:	e5933000 	ldr	r3, [r3]
  547610:	e1a0e00f 	mov	lr, pc
  547614:	e593f010 	ldr	pc, [r3, #16]
  547618:	e59d3004 	ldr	r3, [sp, #4]
  54761c:	e59f1074 	ldr	r1, [pc, #116]	; 547698 <_Z21SetAndroidOrientationb+0xb8>
  547620:	e1a00003 	mov	r0, r3
  547624:	e08f1001 	add	r1, pc, r1
  547628:	e5933000 	ldr	r3, [r3]
  54762c:	e1a0e00f 	mov	lr, pc
  547630:	e593f018 	ldr	pc, [r3, #24]
  547634:	e59d3004 	ldr	r3, [sp, #4]
  547638:	e1a01000 	mov	r1, r0
  54763c:	e1a00003 	mov	r0, r3
  547640:	e5933000 	ldr	r3, [r3]
  547644:	e1a0e00f 	mov	lr, pc
  547648:	e593f064 	ldr	pc, [r3, #100]
  54764c:	e59d3004 	ldr	r3, [sp, #4]
  547650:	e59f2044 	ldr	r2, [pc, #68]	; 54769c <_Z21SetAndroidOrientationb+0xbc>
  547654:	e593c000 	ldr	ip, [r3]
  547658:	e08f2002 	add	r2, pc, r2
  54765c:	e1a04000 	mov	r4, r0
  547660:	e1a01000 	mov	r1, r0
  547664:	e1a00003 	mov	r0, r3
  547668:	e59f3030 	ldr	r3, [pc, #48]	; 5476a0 <_Z21SetAndroidOrientationb+0xc0>
  54766c:	e08f3003 	add	r3, pc, r3
  547670:	e1a0e00f 	mov	lr, pc
  547674:	e59cf1c4 	ldr	pc, [ip, #452]
  547678:	e1a01004 	mov	r1, r4
  54767c:	e1a03005 	mov	r3, r5
  547680:	e1a02000 	mov	r2, r0
  547684:	e59d0004 	ldr	r0, [sp, #4]
  547688:	ebf8a866 	bl	371828 <_ZN7_JNIEnv20CallStaticVoidMethodEP7_jclassP10_jmethodIDz>
  54768c:	e28dd00c 	add	sp, sp, #12	; 0xc
  547690:	e8bd8030 	pop	{r4, r5, pc}
  547694:	0093fba0 	.word	0x0093fba0
  547698:	007ff6cc 	.word	0x007ff6cc
  54769c:	007ff7ec 	.word	0x007ff7ec
  5476a0:	007483c0 	.word	0x007483c0
