/* Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_processTouchpadAsPointer
 * Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_processTouchpadAsPointer
 * Annotated retail objdump listing for analysis.
 * Symbol index: 846
 * Address: 0x003731f8  Size: 0x118
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: JNI entry point of the game library class
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 846
 * Status: analysis listing
 */

003731f8 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_processTouchpadAsPointer>:
  3731f8:	e59f1104 	ldr	r1, [pc, #260]	; 373304 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_processTouchpadAsPointer+0x10c>
  3731fc:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  373200:	e08f1001 	add	r1, pc, r1
  373204:	e1a06003 	mov	r6, r3
  373208:	e5903000 	ldr	r3, [r0]
  37320c:	e1a04000 	mov	r4, r0
  373210:	e5dd5018 	ldrb	r5, [sp, #24]
  373214:	e1a0e00f 	mov	lr, pc
  373218:	e593f018 	ldr	pc, [r3, #24]
  37321c:	e5943000 	ldr	r3, [r4]
  373220:	e1a08000 	mov	r8, r0
  373224:	e1a00004 	mov	r0, r4
  373228:	e1a0e00f 	mov	lr, pc
  37322c:	e593f390 	ldr	pc, [r3, #912]
  373230:	e2507000 	subs	r7, r0, #0	; 0x0
  373234:	1a000026 	bne	3732d4 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_processTouchpadAsPointer+0xdc>
  373238:	e3580000 	cmp	r8, #0	; 0x0
  37323c:	0a000022 	beq	3732cc <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_processTouchpadAsPointer+0xd4>
  373240:	e59f20c0 	ldr	r2, [pc, #192]	; 373308 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_processTouchpadAsPointer+0x110>
  373244:	e1a01008 	mov	r1, r8
  373248:	e59f30bc 	ldr	r3, [pc, #188]	; 37330c <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_processTouchpadAsPointer+0x114>
  37324c:	e1a00004 	mov	r0, r4
  373250:	e08f2002 	add	r2, pc, r2
  373254:	e594c000 	ldr	ip, [r4]
  373258:	e08f3003 	add	r3, pc, r3
  37325c:	e1a0e00f 	mov	lr, pc
  373260:	e59cf084 	ldr	pc, [ip, #132]
  373264:	e2508000 	subs	r8, r0, #0	; 0x0
  373268:	0a000011 	beq	3732b4 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_processTouchpadAsPointer+0xbc>
  37326c:	e1a01006 	mov	r1, r6
  373270:	e1a02008 	mov	r2, r8
  373274:	e1a03005 	mov	r3, r5
  373278:	e1a00004 	mov	r0, r4
  37327c:	ebfff928 	bl	371724 <_ZN7_JNIEnv14CallVoidMethodEP8_jobjectP10_jmethodIDz>
  373280:	e5943000 	ldr	r3, [r4]
  373284:	e1a00004 	mov	r0, r4
  373288:	e1a0e00f 	mov	lr, pc
  37328c:	e593f390 	ldr	pc, [r3, #912]
  373290:	e3500000 	cmp	r0, #0	; 0x0
  373294:	03a00001 	moveq	r0, #1	; 0x1
  373298:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  37329c:	e1a00004 	mov	r0, r4
  3732a0:	e5943000 	ldr	r3, [r4]
  3732a4:	e1a0e00f 	mov	lr, pc
  3732a8:	e593f044 	ldr	pc, [r3, #68]
  3732ac:	e1a00007 	mov	r0, r7
  3732b0:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3732b4:	e5943000 	ldr	r3, [r4]
  3732b8:	e1a00004 	mov	r0, r4
  3732bc:	e1a0e00f 	mov	lr, pc
  3732c0:	e593f390 	ldr	pc, [r3, #912]
  3732c4:	e3500000 	cmp	r0, #0	; 0x0
  3732c8:	1a000007 	bne	3732ec <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_processTouchpadAsPointer+0xf4>
  3732cc:	e3a00000 	mov	r0, #0	; 0x0
  3732d0:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3732d4:	e1a00004 	mov	r0, r4
  3732d8:	e5943000 	ldr	r3, [r4]
  3732dc:	e1a0e00f 	mov	lr, pc
  3732e0:	e593f044 	ldr	pc, [r3, #68]
  3732e4:	e3a00000 	mov	r0, #0	; 0x0
  3732e8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3732ec:	e1a00004 	mov	r0, r4
  3732f0:	e5943000 	ldr	r3, [r4]
  3732f4:	e1a0e00f 	mov	lr, pc
  3732f8:	e593f044 	ldr	pc, [r3, #68]
  3732fc:	e1a00008 	mov	r0, r8
  373300:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  373304:	0091c964 	.word	0x0091c964
  373308:	0091c92c 	.word	0x0091c92c
  37330c:	0091c6e8 	.word	0x0091c6e8
