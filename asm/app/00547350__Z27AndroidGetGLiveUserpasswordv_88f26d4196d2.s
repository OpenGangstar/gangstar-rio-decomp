/* _Z27AndroidGetGLiveUserpasswordv
 * AndroidGetGLiveUserpassword()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32655
 * Address: 0x00547350  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:AndroidGetGLiveUserpassword
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32655
 * Status: analysis listing
 */

00547350 <_Z27AndroidGetGLiveUserpasswordv>:
  547350:	e59f30ac 	ldr	r3, [pc, #172]	; 547404 <_Z27AndroidGetGLiveUserpasswordv+0xb4>
  547354:	e3a02000 	mov	r2, #0	; 0x0
  547358:	e92d4030 	push	{r4, r5, lr}
  54735c:	e79f3003 	ldr	r3, [pc, r3]
  547360:	e24dd00c 	sub	sp, sp, #12	; 0xc
  547364:	e5933000 	ldr	r3, [r3]
  547368:	e28d1004 	add	r1, sp, #4	; 0x4
  54736c:	e1a00003 	mov	r0, r3
  547370:	e5933000 	ldr	r3, [r3]
  547374:	e1a0e00f 	mov	lr, pc
  547378:	e593f010 	ldr	pc, [r3, #16]
  54737c:	e59d3004 	ldr	r3, [sp, #4]
  547380:	e59f1080 	ldr	r1, [pc, #128]	; 547408 <_Z27AndroidGetGLiveUserpasswordv+0xb8>
  547384:	e1a00003 	mov	r0, r3
  547388:	e08f1001 	add	r1, pc, r1
  54738c:	e5933000 	ldr	r3, [r3]
  547390:	e1a0e00f 	mov	lr, pc
  547394:	e593f018 	ldr	pc, [r3, #24]
  547398:	e2504000 	subs	r4, r0, #0	; 0x0
  54739c:	0a000015 	beq	5473f8 <_Z27AndroidGetGLiveUserpasswordv+0xa8>
  5473a0:	e59d3004 	ldr	r3, [sp, #4]
  5473a4:	e1a01004 	mov	r1, r4
  5473a8:	e59f205c 	ldr	r2, [pc, #92]	; 54740c <_Z27AndroidGetGLiveUserpasswordv+0xbc>
  5473ac:	e1a00003 	mov	r0, r3
  5473b0:	e593c000 	ldr	ip, [r3]
  5473b4:	e08f2002 	add	r2, pc, r2
  5473b8:	e59f3050 	ldr	r3, [pc, #80]	; 547410 <_Z27AndroidGetGLiveUserpasswordv+0xc0>
  5473bc:	e08f3003 	add	r3, pc, r3
  5473c0:	e1a0e00f 	mov	lr, pc
  5473c4:	e59cf1c4 	ldr	pc, [ip, #452]
  5473c8:	e1a01004 	mov	r1, r4
  5473cc:	e1a02000 	mov	r2, r0
  5473d0:	e59d0004 	ldr	r0, [sp, #4]
  5473d4:	ebf8a8df 	bl	371758 <_ZN7_JNIEnv22CallStaticObjectMethodEP7_jclassP10_jmethodIDz>
  5473d8:	e59d3004 	ldr	r3, [sp, #4]
  5473dc:	e3a02000 	mov	r2, #0	; 0x0
  5473e0:	e1a01000 	mov	r1, r0
  5473e4:	e1a00003 	mov	r0, r3
  5473e8:	e5933000 	ldr	r3, [r3]
  5473ec:	e1a0e00f 	mov	lr, pc
  5473f0:	e593f2a4 	ldr	pc, [r3, #676]
  5473f4:	e1a05000 	mov	r5, r0
  5473f8:	e1a00005 	mov	r0, r5
  5473fc:	e28dd00c 	add	sp, sp, #12	; 0xc
  547400:	e8bd8030 	pop	{r4, r5, pc}
  547404:	0093fe44 	.word	0x0093fe44
  547408:	007ff968 	.word	0x007ff968
  54740c:	007ffa54 	.word	0x007ffa54
  547410:	00748f14 	.word	0x00748f14
