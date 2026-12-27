/* _Z18AndroidGetDeviceFWv
 * AndroidGetDeviceFW()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25349
 * Address: 0x00547040  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:AndroidGetDeviceFW
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25349
 * Status: analysis listing
 */

00547040 <_Z18AndroidGetDeviceFWv>:
  547040:	e59f30ac 	ldr	r3, [pc, #172]	; 5470f4 <_Z18AndroidGetDeviceFWv+0xb4>
  547044:	e3a02000 	mov	r2, #0	; 0x0
  547048:	e92d4030 	push	{r4, r5, lr}
  54704c:	e79f3003 	ldr	r3, [pc, r3]
  547050:	e24dd00c 	sub	sp, sp, #12	; 0xc
  547054:	e5933000 	ldr	r3, [r3]
  547058:	e28d1004 	add	r1, sp, #4	; 0x4
  54705c:	e1a00003 	mov	r0, r3
  547060:	e5933000 	ldr	r3, [r3]
  547064:	e1a0e00f 	mov	lr, pc
  547068:	e593f010 	ldr	pc, [r3, #16]
  54706c:	e59d3004 	ldr	r3, [sp, #4]
  547070:	e59f1080 	ldr	r1, [pc, #128]	; 5470f8 <_Z18AndroidGetDeviceFWv+0xb8>
  547074:	e1a00003 	mov	r0, r3
  547078:	e08f1001 	add	r1, pc, r1
  54707c:	e5933000 	ldr	r3, [r3]
  547080:	e1a0e00f 	mov	lr, pc
  547084:	e593f018 	ldr	pc, [r3, #24]
  547088:	e2504000 	subs	r4, r0, #0	; 0x0
  54708c:	0a000015 	beq	5470e8 <_Z18AndroidGetDeviceFWv+0xa8>
  547090:	e59d3004 	ldr	r3, [sp, #4]
  547094:	e1a01004 	mov	r1, r4
  547098:	e59f205c 	ldr	r2, [pc, #92]	; 5470fc <_Z18AndroidGetDeviceFWv+0xbc>
  54709c:	e1a00003 	mov	r0, r3
  5470a0:	e593c000 	ldr	ip, [r3]
  5470a4:	e08f2002 	add	r2, pc, r2
  5470a8:	e59f3050 	ldr	r3, [pc, #80]	; 547100 <_Z18AndroidGetDeviceFWv+0xc0>
  5470ac:	e08f3003 	add	r3, pc, r3
  5470b0:	e1a0e00f 	mov	lr, pc
  5470b4:	e59cf1c4 	ldr	pc, [ip, #452]
  5470b8:	e1a01004 	mov	r1, r4
  5470bc:	e1a02000 	mov	r2, r0
  5470c0:	e59d0004 	ldr	r0, [sp, #4]
  5470c4:	ebf8a9a3 	bl	371758 <_ZN7_JNIEnv22CallStaticObjectMethodEP7_jclassP10_jmethodIDz>
  5470c8:	e59d3004 	ldr	r3, [sp, #4]
  5470cc:	e3a02000 	mov	r2, #0	; 0x0
  5470d0:	e1a01000 	mov	r1, r0
  5470d4:	e1a00003 	mov	r0, r3
  5470d8:	e5933000 	ldr	r3, [r3]
  5470dc:	e1a0e00f 	mov	lr, pc
  5470e0:	e593f2a4 	ldr	pc, [r3, #676]
  5470e4:	e1a05000 	mov	r5, r0
  5470e8:	e1a00005 	mov	r0, r5
  5470ec:	e28dd00c 	add	sp, sp, #12	; 0xc
  5470f0:	e8bd8030 	pop	{r4, r5, pc}
  5470f4:	00940154 	.word	0x00940154
  5470f8:	007ffc78 	.word	0x007ffc78
  5470fc:	007ffd18 	.word	0x007ffd18
  547100:	00749224 	.word	0x00749224
