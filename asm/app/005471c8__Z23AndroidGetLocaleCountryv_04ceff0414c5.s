/* _Z23AndroidGetLocaleCountryv
 * AndroidGetLocaleCountry()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14250
 * Address: 0x005471c8  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:AndroidGetLocaleCountry
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14250
 * Status: analysis listing
 */

005471c8 <_Z23AndroidGetLocaleCountryv>:
  5471c8:	e59f30ac 	ldr	r3, [pc, #172]	; 54727c <_Z23AndroidGetLocaleCountryv+0xb4>
  5471cc:	e3a02000 	mov	r2, #0	; 0x0
  5471d0:	e92d4030 	push	{r4, r5, lr}
  5471d4:	e79f3003 	ldr	r3, [pc, r3]
  5471d8:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5471dc:	e5933000 	ldr	r3, [r3]
  5471e0:	e28d1004 	add	r1, sp, #4	; 0x4
  5471e4:	e1a00003 	mov	r0, r3
  5471e8:	e5933000 	ldr	r3, [r3]
  5471ec:	e1a0e00f 	mov	lr, pc
  5471f0:	e593f010 	ldr	pc, [r3, #16]
  5471f4:	e59d3004 	ldr	r3, [sp, #4]
  5471f8:	e59f1080 	ldr	r1, [pc, #128]	; 547280 <_Z23AndroidGetLocaleCountryv+0xb8>
  5471fc:	e1a00003 	mov	r0, r3
  547200:	e08f1001 	add	r1, pc, r1
  547204:	e5933000 	ldr	r3, [r3]
  547208:	e1a0e00f 	mov	lr, pc
  54720c:	e593f018 	ldr	pc, [r3, #24]
  547210:	e2504000 	subs	r4, r0, #0	; 0x0
  547214:	0a000015 	beq	547270 <_Z23AndroidGetLocaleCountryv+0xa8>
  547218:	e59d3004 	ldr	r3, [sp, #4]
  54721c:	e1a01004 	mov	r1, r4
  547220:	e59f205c 	ldr	r2, [pc, #92]	; 547284 <_Z23AndroidGetLocaleCountryv+0xbc>
  547224:	e1a00003 	mov	r0, r3
  547228:	e593c000 	ldr	ip, [r3]
  54722c:	e08f2002 	add	r2, pc, r2
  547230:	e59f3050 	ldr	r3, [pc, #80]	; 547288 <_Z23AndroidGetLocaleCountryv+0xc0>
  547234:	e08f3003 	add	r3, pc, r3
  547238:	e1a0e00f 	mov	lr, pc
  54723c:	e59cf1c4 	ldr	pc, [ip, #452]
  547240:	e1a01004 	mov	r1, r4
  547244:	e1a02000 	mov	r2, r0
  547248:	e59d0004 	ldr	r0, [sp, #4]
  54724c:	ebf8a941 	bl	371758 <_ZN7_JNIEnv22CallStaticObjectMethodEP7_jclassP10_jmethodIDz>
  547250:	e59d3004 	ldr	r3, [sp, #4]
  547254:	e3a02000 	mov	r2, #0	; 0x0
  547258:	e1a01000 	mov	r1, r0
  54725c:	e1a00003 	mov	r0, r3
  547260:	e5933000 	ldr	r3, [r3]
  547264:	e1a0e00f 	mov	lr, pc
  547268:	e593f2a4 	ldr	pc, [r3, #676]
  54726c:	e1a05000 	mov	r5, r0
  547270:	e1a00005 	mov	r0, r5
  547274:	e28dd00c 	add	sp, sp, #12	; 0xc
  547278:	e8bd8030 	pop	{r4, r5, pc}
  54727c:	0093ffcc 	.word	0x0093ffcc
  547280:	007ffaf0 	.word	0x007ffaf0
  547284:	007ffbb4 	.word	0x007ffbb4
  547288:	0074909c 	.word	0x0074909c
