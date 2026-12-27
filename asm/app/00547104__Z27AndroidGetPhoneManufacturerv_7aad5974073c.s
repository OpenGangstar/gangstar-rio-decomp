/* _Z27AndroidGetPhoneManufacturerv
 * AndroidGetPhoneManufacturer()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14466
 * Address: 0x00547104  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:AndroidGetPhoneManufacturer
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14466
 * Status: analysis listing
 */

00547104 <_Z27AndroidGetPhoneManufacturerv>:
  547104:	e59f30ac 	ldr	r3, [pc, #172]	; 5471b8 <_Z27AndroidGetPhoneManufacturerv+0xb4>
  547108:	e3a02000 	mov	r2, #0	; 0x0
  54710c:	e92d4030 	push	{r4, r5, lr}
  547110:	e79f3003 	ldr	r3, [pc, r3]
  547114:	e24dd00c 	sub	sp, sp, #12	; 0xc
  547118:	e5933000 	ldr	r3, [r3]
  54711c:	e28d1004 	add	r1, sp, #4	; 0x4
  547120:	e1a00003 	mov	r0, r3
  547124:	e5933000 	ldr	r3, [r3]
  547128:	e1a0e00f 	mov	lr, pc
  54712c:	e593f010 	ldr	pc, [r3, #16]
  547130:	e59d3004 	ldr	r3, [sp, #4]
  547134:	e59f1080 	ldr	r1, [pc, #128]	; 5471bc <_Z27AndroidGetPhoneManufacturerv+0xb8>
  547138:	e1a00003 	mov	r0, r3
  54713c:	e08f1001 	add	r1, pc, r1
  547140:	e5933000 	ldr	r3, [r3]
  547144:	e1a0e00f 	mov	lr, pc
  547148:	e593f018 	ldr	pc, [r3, #24]
  54714c:	e2504000 	subs	r4, r0, #0	; 0x0
  547150:	0a000015 	beq	5471ac <_Z27AndroidGetPhoneManufacturerv+0xa8>
  547154:	e59d3004 	ldr	r3, [sp, #4]
  547158:	e1a01004 	mov	r1, r4
  54715c:	e59f205c 	ldr	r2, [pc, #92]	; 5471c0 <_Z27AndroidGetPhoneManufacturerv+0xbc>
  547160:	e1a00003 	mov	r0, r3
  547164:	e593c000 	ldr	ip, [r3]
  547168:	e08f2002 	add	r2, pc, r2
  54716c:	e59f3050 	ldr	r3, [pc, #80]	; 5471c4 <_Z27AndroidGetPhoneManufacturerv+0xc0>
  547170:	e08f3003 	add	r3, pc, r3
  547174:	e1a0e00f 	mov	lr, pc
  547178:	e59cf1c4 	ldr	pc, [ip, #452]
  54717c:	e1a01004 	mov	r1, r4
  547180:	e1a02000 	mov	r2, r0
  547184:	e59d0004 	ldr	r0, [sp, #4]
  547188:	ebf8a972 	bl	371758 <_ZN7_JNIEnv22CallStaticObjectMethodEP7_jclassP10_jmethodIDz>
  54718c:	e59d3004 	ldr	r3, [sp, #4]
  547190:	e3a02000 	mov	r2, #0	; 0x0
  547194:	e1a01000 	mov	r1, r0
  547198:	e1a00003 	mov	r0, r3
  54719c:	e5933000 	ldr	r3, [r3]
  5471a0:	e1a0e00f 	mov	lr, pc
  5471a4:	e593f2a4 	ldr	pc, [r3, #676]
  5471a8:	e1a05000 	mov	r5, r0
  5471ac:	e1a00005 	mov	r0, r5
  5471b0:	e28dd00c 	add	sp, sp, #12	; 0xc
  5471b4:	e8bd8030 	pop	{r4, r5, pc}
  5471b8:	00940090 	.word	0x00940090
  5471bc:	007ffbb4 	.word	0x007ffbb4
  5471c0:	007ffc60 	.word	0x007ffc60
  5471c4:	00749160 	.word	0x00749160
