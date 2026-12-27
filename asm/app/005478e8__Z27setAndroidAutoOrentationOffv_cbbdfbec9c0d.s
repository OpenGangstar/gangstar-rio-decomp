/* _Z27setAndroidAutoOrentationOffv
 * setAndroidAutoOrentationOff()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25872
 * Address: 0x005478e8  Size: 0xbc
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:setAndroidAutoOrentationOff
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25872
 * Status: analysis listing
 */

005478e8 <_Z27setAndroidAutoOrentationOffv>:
  5478e8:	e92d4010 	push	{r4, lr}
  5478ec:	e24dd008 	sub	sp, sp, #8	; 0x8
  5478f0:	e28d1008 	add	r1, sp, #8	; 0x8
  5478f4:	e3a03000 	mov	r3, #0	; 0x0
  5478f8:	e1a02003 	mov	r2, r3
  5478fc:	e5213004 	str	r3, [r1, #-4]!
  547900:	e59f308c 	ldr	r3, [pc, #140]	; 547994 <_Z27setAndroidAutoOrentationOffv+0xac>
  547904:	e79f3003 	ldr	r3, [pc, r3]
  547908:	e5933000 	ldr	r3, [r3]
  54790c:	e1a00003 	mov	r0, r3
  547910:	e5933000 	ldr	r3, [r3]
  547914:	e1a0e00f 	mov	lr, pc
  547918:	e593f010 	ldr	pc, [r3, #16]
  54791c:	e59d3004 	ldr	r3, [sp, #4]
  547920:	e59f1070 	ldr	r1, [pc, #112]	; 547998 <_Z27setAndroidAutoOrentationOffv+0xb0>
  547924:	e1a00003 	mov	r0, r3
  547928:	e08f1001 	add	r1, pc, r1
  54792c:	e5933000 	ldr	r3, [r3]
  547930:	e1a0e00f 	mov	lr, pc
  547934:	e593f018 	ldr	pc, [r3, #24]
  547938:	e59d3004 	ldr	r3, [sp, #4]
  54793c:	e1a01000 	mov	r1, r0
  547940:	e1a00003 	mov	r0, r3
  547944:	e5933000 	ldr	r3, [r3]
  547948:	e1a0e00f 	mov	lr, pc
  54794c:	e593f064 	ldr	pc, [r3, #100]
  547950:	e59d3004 	ldr	r3, [sp, #4]
  547954:	e59f2040 	ldr	r2, [pc, #64]	; 54799c <_Z27setAndroidAutoOrentationOffv+0xb4>
  547958:	e593c000 	ldr	ip, [r3]
  54795c:	e08f2002 	add	r2, pc, r2
  547960:	e1a04000 	mov	r4, r0
  547964:	e1a01000 	mov	r1, r0
  547968:	e1a00003 	mov	r0, r3
  54796c:	e59f302c 	ldr	r3, [pc, #44]	; 5479a0 <_Z27setAndroidAutoOrentationOffv+0xb8>
  547970:	e08f3003 	add	r3, pc, r3
  547974:	e1a0e00f 	mov	lr, pc
  547978:	e59cf1c4 	ldr	pc, [ip, #452]
  54797c:	e1a01004 	mov	r1, r4
  547980:	e1a02000 	mov	r2, r0
  547984:	e59d0004 	ldr	r0, [sp, #4]
  547988:	ebf8a7a6 	bl	371828 <_ZN7_JNIEnv20CallStaticVoidMethodEP7_jclassP10_jmethodIDz>
  54798c:	e28dd008 	add	sp, sp, #8	; 0x8
  547990:	e8bd8010 	pop	{r4, pc}
  547994:	0093f89c 	.word	0x0093f89c
  547998:	007ff3c8 	.word	0x007ff3c8
  54799c:	007ff548 	.word	0x007ff548
  5479a0:	00747f38 	.word	0x00747f38
