/* _Z23AndroidGetGLiveUsernamev
 * AndroidGetGLiveUsername()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22227
 * Address: 0x0054728c  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:AndroidGetGLiveUsername
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22227
 * Status: analysis listing
 */

0054728c <_Z23AndroidGetGLiveUsernamev>:
  54728c:	e59f30ac 	ldr	r3, [pc, #172]	; 547340 <_Z23AndroidGetGLiveUsernamev+0xb4>
  547290:	e3a02000 	mov	r2, #0	; 0x0
  547294:	e92d4030 	push	{r4, r5, lr}
  547298:	e79f3003 	ldr	r3, [pc, r3]
  54729c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5472a0:	e5933000 	ldr	r3, [r3]
  5472a4:	e28d1004 	add	r1, sp, #4	; 0x4
  5472a8:	e1a00003 	mov	r0, r3
  5472ac:	e5933000 	ldr	r3, [r3]
  5472b0:	e1a0e00f 	mov	lr, pc
  5472b4:	e593f010 	ldr	pc, [r3, #16]
  5472b8:	e59d3004 	ldr	r3, [sp, #4]
  5472bc:	e59f1080 	ldr	r1, [pc, #128]	; 547344 <_Z23AndroidGetGLiveUsernamev+0xb8>
  5472c0:	e1a00003 	mov	r0, r3
  5472c4:	e08f1001 	add	r1, pc, r1
  5472c8:	e5933000 	ldr	r3, [r3]
  5472cc:	e1a0e00f 	mov	lr, pc
  5472d0:	e593f018 	ldr	pc, [r3, #24]
  5472d4:	e2504000 	subs	r4, r0, #0	; 0x0
  5472d8:	0a000015 	beq	547334 <_Z23AndroidGetGLiveUsernamev+0xa8>
  5472dc:	e59d3004 	ldr	r3, [sp, #4]
  5472e0:	e1a01004 	mov	r1, r4
  5472e4:	e59f205c 	ldr	r2, [pc, #92]	; 547348 <_Z23AndroidGetGLiveUsernamev+0xbc>
  5472e8:	e1a00003 	mov	r0, r3
  5472ec:	e593c000 	ldr	ip, [r3]
  5472f0:	e08f2002 	add	r2, pc, r2
  5472f4:	e59f3050 	ldr	r3, [pc, #80]	; 54734c <_Z23AndroidGetGLiveUsernamev+0xc0>
  5472f8:	e08f3003 	add	r3, pc, r3
  5472fc:	e1a0e00f 	mov	lr, pc
  547300:	e59cf1c4 	ldr	pc, [ip, #452]
  547304:	e1a01004 	mov	r1, r4
  547308:	e1a02000 	mov	r2, r0
  54730c:	e59d0004 	ldr	r0, [sp, #4]
  547310:	ebf8a910 	bl	371758 <_ZN7_JNIEnv22CallStaticObjectMethodEP7_jclassP10_jmethodIDz>
  547314:	e59d3004 	ldr	r3, [sp, #4]
  547318:	e3a02000 	mov	r2, #0	; 0x0
  54731c:	e1a01000 	mov	r1, r0
  547320:	e1a00003 	mov	r0, r3
  547324:	e5933000 	ldr	r3, [r3]
  547328:	e1a0e00f 	mov	lr, pc
  54732c:	e593f2a4 	ldr	pc, [r3, #676]
  547330:	e1a05000 	mov	r5, r0
  547334:	e1a00005 	mov	r0, r5
  547338:	e28dd00c 	add	sp, sp, #12	; 0xc
  54733c:	e8bd8030 	pop	{r4, r5, pc}
  547340:	0093ff08 	.word	0x0093ff08
  547344:	007ffa2c 	.word	0x007ffa2c
  547348:	007ffb04 	.word	0x007ffb04
  54734c:	00748fd8 	.word	0x00748fd8
