/* _Z26setAndroidAutoOrentationOnv
 * setAndroidAutoOrentationOn()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24838
 * Address: 0x0054782c  Size: 0xbc
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:setAndroidAutoOrentationOn
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24838
 * Status: analysis listing
 */

0054782c <_Z26setAndroidAutoOrentationOnv>:
  54782c:	e92d4010 	push	{r4, lr}
  547830:	e24dd008 	sub	sp, sp, #8	; 0x8
  547834:	e28d1008 	add	r1, sp, #8	; 0x8
  547838:	e3a03000 	mov	r3, #0	; 0x0
  54783c:	e1a02003 	mov	r2, r3
  547840:	e5213004 	str	r3, [r1, #-4]!
  547844:	e59f308c 	ldr	r3, [pc, #140]	; 5478d8 <_Z26setAndroidAutoOrentationOnv+0xac>
  547848:	e79f3003 	ldr	r3, [pc, r3]
  54784c:	e5933000 	ldr	r3, [r3]
  547850:	e1a00003 	mov	r0, r3
  547854:	e5933000 	ldr	r3, [r3]
  547858:	e1a0e00f 	mov	lr, pc
  54785c:	e593f010 	ldr	pc, [r3, #16]
  547860:	e59d3004 	ldr	r3, [sp, #4]
  547864:	e59f1070 	ldr	r1, [pc, #112]	; 5478dc <_Z26setAndroidAutoOrentationOnv+0xb0>
  547868:	e1a00003 	mov	r0, r3
  54786c:	e08f1001 	add	r1, pc, r1
  547870:	e5933000 	ldr	r3, [r3]
  547874:	e1a0e00f 	mov	lr, pc
  547878:	e593f018 	ldr	pc, [r3, #24]
  54787c:	e59d3004 	ldr	r3, [sp, #4]
  547880:	e1a01000 	mov	r1, r0
  547884:	e1a00003 	mov	r0, r3
  547888:	e5933000 	ldr	r3, [r3]
  54788c:	e1a0e00f 	mov	lr, pc
  547890:	e593f064 	ldr	pc, [r3, #100]
  547894:	e59d3004 	ldr	r3, [sp, #4]
  547898:	e59f2040 	ldr	r2, [pc, #64]	; 5478e0 <_Z26setAndroidAutoOrentationOnv+0xb4>
  54789c:	e593c000 	ldr	ip, [r3]
  5478a0:	e08f2002 	add	r2, pc, r2
  5478a4:	e1a04000 	mov	r4, r0
  5478a8:	e1a01000 	mov	r1, r0
  5478ac:	e1a00003 	mov	r0, r3
  5478b0:	e59f302c 	ldr	r3, [pc, #44]	; 5478e4 <_Z26setAndroidAutoOrentationOnv+0xb8>
  5478b4:	e08f3003 	add	r3, pc, r3
  5478b8:	e1a0e00f 	mov	lr, pc
  5478bc:	e59cf1c4 	ldr	pc, [ip, #452]
  5478c0:	e1a01004 	mov	r1, r4
  5478c4:	e1a02000 	mov	r2, r0
  5478c8:	e59d0004 	ldr	r0, [sp, #4]
  5478cc:	ebf8a7d5 	bl	371828 <_ZN7_JNIEnv20CallStaticVoidMethodEP7_jclassP10_jmethodIDz>
  5478d0:	e28dd008 	add	sp, sp, #8	; 0x8
  5478d4:	e8bd8010 	pop	{r4, pc}
  5478d8:	0093f958 	.word	0x0093f958
  5478dc:	007ff484 	.word	0x007ff484
  5478e0:	007ff5ec 	.word	0x007ff5ec
  5478e4:	00747ff4 	.word	0x00747ff4
