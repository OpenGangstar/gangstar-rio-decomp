/* _Z21AndroidGetDeviceModelv
 * AndroidGetDeviceModel()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6839
 * Address: 0x00546f7c  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:AndroidGetDeviceModel
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6839
 * Status: analysis listing
 */

00546f7c <_Z21AndroidGetDeviceModelv>:
  546f7c:	e59f30ac 	ldr	r3, [pc, #172]	; 547030 <_Z21AndroidGetDeviceModelv+0xb4>
  546f80:	e3a02000 	mov	r2, #0	; 0x0
  546f84:	e92d4030 	push	{r4, r5, lr}
  546f88:	e79f3003 	ldr	r3, [pc, r3]
  546f8c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  546f90:	e5933000 	ldr	r3, [r3]
  546f94:	e28d1004 	add	r1, sp, #4	; 0x4
  546f98:	e1a00003 	mov	r0, r3
  546f9c:	e5933000 	ldr	r3, [r3]
  546fa0:	e1a0e00f 	mov	lr, pc
  546fa4:	e593f010 	ldr	pc, [r3, #16]
  546fa8:	e59d3004 	ldr	r3, [sp, #4]
  546fac:	e59f1080 	ldr	r1, [pc, #128]	; 547034 <_Z21AndroidGetDeviceModelv+0xb8>
  546fb0:	e1a00003 	mov	r0, r3
  546fb4:	e08f1001 	add	r1, pc, r1
  546fb8:	e5933000 	ldr	r3, [r3]
  546fbc:	e1a0e00f 	mov	lr, pc
  546fc0:	e593f018 	ldr	pc, [r3, #24]
  546fc4:	e2504000 	subs	r4, r0, #0	; 0x0
  546fc8:	0a000015 	beq	547024 <_Z21AndroidGetDeviceModelv+0xa8>
  546fcc:	e59d3004 	ldr	r3, [sp, #4]
  546fd0:	e1a01004 	mov	r1, r4
  546fd4:	e59f205c 	ldr	r2, [pc, #92]	; 547038 <_Z21AndroidGetDeviceModelv+0xbc>
  546fd8:	e1a00003 	mov	r0, r3
  546fdc:	e593c000 	ldr	ip, [r3]
  546fe0:	e08f2002 	add	r2, pc, r2
  546fe4:	e59f3050 	ldr	r3, [pc, #80]	; 54703c <_Z21AndroidGetDeviceModelv+0xc0>
  546fe8:	e08f3003 	add	r3, pc, r3
  546fec:	e1a0e00f 	mov	lr, pc
  546ff0:	e59cf1c4 	ldr	pc, [ip, #452]
  546ff4:	e1a01004 	mov	r1, r4
  546ff8:	e1a02000 	mov	r2, r0
  546ffc:	e59d0004 	ldr	r0, [sp, #4]
  547000:	ebf8a9d4 	bl	371758 <_ZN7_JNIEnv22CallStaticObjectMethodEP7_jclassP10_jmethodIDz>
  547004:	e59d3004 	ldr	r3, [sp, #4]
  547008:	e3a02000 	mov	r2, #0	; 0x0
  54700c:	e1a01000 	mov	r1, r0
  547010:	e1a00003 	mov	r0, r3
  547014:	e5933000 	ldr	r3, [r3]
  547018:	e1a0e00f 	mov	lr, pc
  54701c:	e593f2a4 	ldr	pc, [r3, #676]
  547020:	e1a05000 	mov	r5, r0
  547024:	e1a00005 	mov	r0, r5
  547028:	e28dd00c 	add	sp, sp, #12	; 0xc
  54702c:	e8bd8030 	pop	{r4, r5, pc}
  547030:	00940218 	.word	0x00940218
  547034:	007ffd3c 	.word	0x007ffd3c
  547038:	007ffdcc 	.word	0x007ffdcc
  54703c:	007492e8 	.word	0x007492e8
