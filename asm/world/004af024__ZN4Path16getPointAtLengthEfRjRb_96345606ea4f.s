/* _ZN4Path16getPointAtLengthEfRjRb
 * Path::getPointAtLength(float, unsigned int&, bool&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26386
 * Address: 0x004af024  Size: 0x14c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Path
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26386
 * Status: analysis listing
 */

004af024 <_ZN4Path16getPointAtLengthEfRjRb>:
  4af024:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4af028:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  4af02c:	e1a04001 	mov	r4, r1
  4af030:	e3a0c000 	mov	ip, #0	; 0x0
  4af034:	e59d6030 	ldr	r6, [sp, #48]
  4af038:	e1a07003 	mov	r7, r3
  4af03c:	e28d1018 	add	r1, sp, #24	; 0x18
  4af040:	e1a05000 	mov	r5, r0
  4af044:	e28400b0 	add	r0, r4, #176	; 0xb0
  4af048:	e5c6c000 	strb	ip, [r6]
  4af04c:	e594e0b4 	ldr	lr, [r4, #180]
  4af050:	e59430b0 	ldr	r3, [r4, #176]
  4af054:	e521200c 	str	r2, [r1, #-12]!
  4af058:	e1a0200c 	mov	r2, ip
  4af05c:	e063300e 	rsb	r3, r3, lr
  4af060:	e28dc014 	add	ip, sp, #20	; 0x14
  4af064:	e58dc000 	str	ip, [sp]
  4af068:	e28dc010 	add	ip, sp, #16	; 0x10
  4af06c:	e1a03143 	asr	r3, r3, #2
  4af070:	e58dc004 	str	ip, [sp, #4]
  4af074:	e2433001 	sub	r3, r3, #1	; 0x1
  4af078:	ebffff49 	bl	4aeda4 <_Z10find_rangeRKSt6vectorIf13GameAllocatorIfEERKfjjRjS7_>
  4af07c:	e59d3014 	ldr	r3, [sp, #20]
  4af080:	e59d2010 	ldr	r2, [sp, #16]
  4af084:	e1530002 	cmp	r3, r2
  4af088:	e5873000 	str	r3, [r7]
  4af08c:	0a00001f 	beq	4af110 <_ZN4Path16getPointAtLengthEfRjRb+0xec>
  4af090:	e59460b0 	ldr	r6, [r4, #176]
  4af094:	eddd3a03 	flds	s7, [sp, #12]
  4af098:	e083c083 	add	ip, r3, r3, lsl #1
  4af09c:	e0820082 	add	r0, r2, r2, lsl #1
  4af0a0:	e0863103 	add	r3, r6, r3, lsl #2
  4af0a4:	e0862102 	add	r2, r6, r2, lsl #2
  4af0a8:	edd35a00 	flds	s11, [r3]
  4af0ac:	edd27a00 	flds	s15, [r2]
  4af0b0:	ee777ae5 	fsubs	s15, s15, s11
  4af0b4:	e59410a4 	ldr	r1, [r4, #164]
  4af0b8:	e081310c 	add	r3, r1, ip, lsl #2
  4af0bc:	e0812100 	add	r2, r1, r0, lsl #2
  4af0c0:	ed936a02 	flds	s12, [r3, #8]
  4af0c4:	edd36a00 	flds	s13, [r3]
  4af0c8:	ed937a01 	flds	s14, [r3, #4]
  4af0cc:	ed925a00 	flds	s10, [r2]
  4af0d0:	edd24a02 	flds	s9, [r2, #8]
  4af0d4:	ed924a01 	flds	s8, [r2, #4]
  4af0d8:	ee735ae5 	fsubs	s11, s7, s11
  4af0dc:	eec57aa7 	fdivs	s15, s11, s15
  4af0e0:	ee355a66 	fsubs	s10, s10, s13
  4af0e4:	ee745a47 	fsubs	s11, s8, s14
  4af0e8:	ee744ac6 	fsubs	s9, s9, s12
  4af0ec:	ee476a85 	fmacs	s13, s15, s10
  4af0f0:	ee076aa4 	fmacs	s12, s15, s9
  4af0f4:	edc56a00 	fsts	s13, [r5]
  4af0f8:	ee077aa5 	fmacs	s14, s15, s11
  4af0fc:	ed856a02 	fsts	s12, [r5, #8]
  4af100:	ed857a01 	fsts	s14, [r5, #4]
  4af104:	e1a00005 	mov	r0, r5
  4af108:	e28dd01c 	add	sp, sp, #28	; 0x1c
  4af10c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4af110:	e3530000 	cmp	r3, #0	; 0x0
  4af114:	1a000004 	bne	4af12c <_ZN4Path16getPointAtLengthEfRjRb+0x108>
  4af118:	e1530002 	cmp	r3, r2
  4af11c:	e3a01001 	mov	r1, #1	; 0x1
  4af120:	e5c61000 	strb	r1, [r6]
  4af124:	0a000007 	beq	4af148 <_ZN4Path16getPointAtLengthEfRjRb+0x124>
  4af128:	eaffffd8 	b	4af090 <_ZN4Path16getPointAtLengthEfRjRb+0x6c>
  4af12c:	e59400b4 	ldr	r0, [r4, #180]
  4af130:	e59410b0 	ldr	r1, [r4, #176]
  4af134:	e0611000 	rsb	r1, r1, r0
  4af138:	e1a01141 	asr	r1, r1, #2
  4af13c:	e2411001 	sub	r1, r1, #1	; 0x1
  4af140:	e1530001 	cmp	r3, r1
  4af144:	0afffff3 	beq	4af118 <_ZN4Path16getPointAtLengthEfRjRb+0xf4>
  4af148:	e59410a4 	ldr	r1, [r4, #164]
  4af14c:	e0833083 	add	r3, r3, r3, lsl #1
  4af150:	e0812103 	add	r2, r1, r3, lsl #2
  4af154:	edd27a00 	flds	s15, [r2]
  4af158:	edc57a00 	fsts	s15, [r5]
  4af15c:	edd27a01 	flds	s15, [r2, #4]
  4af160:	edc57a01 	fsts	s15, [r5, #4]
  4af164:	edd27a02 	flds	s15, [r2, #8]
  4af168:	edc57a02 	fsts	s15, [r5, #8]
  4af16c:	eaffffe4 	b	4af104 <_ZN4Path16getPointAtLengthEfRjRb+0xe0>
