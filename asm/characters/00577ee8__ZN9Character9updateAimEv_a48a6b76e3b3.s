/* _ZN9Character9updateAimEv
 * Character::updateAim()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 977
 * Address: 0x00577ee8  Size: 0x1dc
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 977
 * Status: analysis listing
 */

00577ee8 <_ZN9Character9updateAimEv>:
  577ee8:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  577eec:	e5903000 	ldr	r3, [r0]
  577ef0:	e1a04000 	mov	r4, r0
  577ef4:	e1a0e00f 	mov	lr, pc
  577ef8:	e593f144 	ldr	pc, [r3, #324]
  577efc:	e3500000 	cmp	r0, #0	; 0x0
  577f00:	0a000002 	beq	577f10 <_ZN9Character9updateAimEv+0x28>
  577f04:	e3a03000 	mov	r3, #0	; 0x0
  577f08:	e5c439b6 	strb	r3, [r4, #2486]
  577f0c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  577f10:	e284006c 	add	r0, r4, #108	; 0x6c
  577f14:	e3a010a3 	mov	r1, #163	; 0xa3
  577f18:	ebfd5518 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  577f1c:	e2505000 	subs	r5, r0, #0	; 0x0
  577f20:	1afffff7 	bne	577f04 <_ZN9Character9updateAimEv+0x1c>
  577f24:	e59439c0 	ldr	r3, [r4, #2496]
  577f28:	e3530000 	cmp	r3, #0	; 0x0
  577f2c:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  577f30:	e1a00004 	mov	r0, r4
  577f34:	ebfffe4f 	bl	577878 <_ZN9Character10computeAimEv>
  577f38:	e2842d26 	add	r2, r4, #2432	; 0x980
  577f3c:	e2822008 	add	r2, r2, #8	; 0x8
  577f40:	ed9f7a5d 	flds	s14, [pc, #372]
  577f44:	edd27a00 	flds	s15, [r2]
  577f48:	eef47ac7 	fcmpes	s15, s14
  577f4c:	eef1fa10 	fmstat
  577f50:	5a00002f 	bpl	578014 <_ZN9Character9updateAimEv+0x12c>
  577f54:	e300c8b8 	movw	ip, #2232	; 0x8b8
  577f58:	e3a03001 	mov	r3, #1	; 0x1
  577f5c:	e5c439b6 	strb	r3, [r4, #2486]
  577f60:	e3a08001 	mov	r8, #1	; 0x1
  577f64:	e18400dc 	ldrd	r0, [r4, ip]
  577f68:	e3a09000 	mov	r9, #0	; 0x0
  577f6c:	e0006008 	and	r6, r0, r8
  577f70:	e0017009 	and	r7, r1, r9
  577f74:	e1962007 	orrs	r2, r6, r7
  577f78:	1a00000d 	bne	577fb4 <_ZN9Character9updateAimEv+0xcc>
  577f7c:	e5d439b0 	ldrb	r3, [r4, #2480]
  577f80:	e3530000 	cmp	r3, #0	; 0x0
  577f84:	1a000007 	bne	577fa8 <_ZN9Character9updateAimEv+0xc0>
  577f88:	e1a00004 	mov	r0, r4
  577f8c:	eb0068ce 	bl	5922cc <_ZNK9Character10isInTurretEv>
  577f90:	e3001fdb 	movw	r1, #4059	; 0xfdb
  577f94:	e3441049 	movt	r1, #16457	; 0x4049
  577f98:	e2202001 	eor	r2, r0, #1	; 0x1
  577f9c:	e1a00004 	mov	r0, r4
  577fa0:	e6ef2072 	uxtb	r2, r2
  577fa4:	eb000bc5 	bl	57aec0 <_ZN9Character6rotateEfb>
  577fa8:	e1a00004 	mov	r0, r4
  577fac:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  577fb0:	eaffff5a 	b	577d20 <_ZN9Character8applyAimEv>
  577fb4:	e5d429b2 	ldrb	r2, [r4, #2482]
  577fb8:	e5c43550 	strb	r3, [r4, #1360]
  577fbc:	e0222003 	eor	r2, r2, r3
  577fc0:	e584352c 	str	r3, [r4, #1324]
  577fc4:	e3520000 	cmp	r2, #0	; 0x0
  577fc8:	e5c429b2 	strb	r2, [r4, #2482]
  577fcc:	1a000016 	bne	57802c <_ZN9Character9updateAimEv+0x144>
  577fd0:	e3a06702 	mov	r6, #524288	; 0x80000
  577fd4:	e3a07000 	mov	r7, #0	; 0x0
  577fd8:	e0002006 	and	r2, r0, r6
  577fdc:	e0013007 	and	r3, r1, r7
  577fe0:	e3520702 	cmp	r2, #524288	; 0x80000
  577fe4:	0a00001c 	beq	57805c <_ZN9Character9updateAimEv+0x174>
  577fe8:	e3e02601 	mvn	r2, #1048576	; 0x100000
  577fec:	e3e03000 	mvn	r3, #0	; 0x0
  577ff0:	e0006002 	and	r6, r0, r2
  577ff4:	e0017003 	and	r7, r1, r3
  577ff8:	e3a02501 	mov	r2, #4194304	; 0x400000
  577ffc:	e3a03000 	mov	r3, #0	; 0x0
  578000:	e1860002 	orr	r0, r6, r2
  578004:	e1871003 	orr	r1, r7, r3
  578008:	e30038b8 	movw	r3, #2232	; 0x8b8
  57800c:	e18400f3 	strd	r0, [r4, r3]
  578010:	eaffffd9 	b	577f7c <_ZN9Character9updateAimEv+0x94>
  578014:	ed9f7a29 	flds	s14, [pc, #164]
  578018:	eef47ac7 	fcmpes	s15, s14
  57801c:	eef1fa10 	fmstat
  578020:	d5c459b6 	strble	r5, [r4, #2486]
  578024:	daffffdf 	ble	577fa8 <_ZN9Character9updateAimEv+0xc0>
  578028:	eaffffc9 	b	577f54 <_ZN9Character9updateAimEv+0x6c>
  57802c:	e3a06602 	mov	r6, #2097152	; 0x200000
  578030:	e3a07000 	mov	r7, #0	; 0x0
  578034:	e0002006 	and	r2, r0, r6
  578038:	e0013007 	and	r3, r1, r7
  57803c:	e3520602 	cmp	r2, #2097152	; 0x200000
  578040:	0a000011 	beq	57808c <_ZN9Character9updateAimEv+0x1a4>
  578044:	e3e02501 	mvn	r2, #4194304	; 0x400000
  578048:	e3e03000 	mvn	r3, #0	; 0x0
  57804c:	e0006002 	and	r6, r0, r2
  578050:	e0017003 	and	r7, r1, r3
  578054:	e3a02601 	mov	r2, #1048576	; 0x100000
  578058:	eaffffe7 	b	577ffc <_ZN9Character9updateAimEv+0x114>
  57805c:	e3530000 	cmp	r3, #0	; 0x0
  578060:	1affffe0 	bne	577fe8 <_ZN9Character9updateAimEv+0x100>
  578064:	e3e02702 	mvn	r2, #524288	; 0x80000
  578068:	e3e03000 	mvn	r3, #0	; 0x0
  57806c:	e0006002 	and	r6, r0, r2
  578070:	e0017003 	and	r7, r1, r3
  578074:	e3a00602 	mov	r0, #2097152	; 0x200000
  578078:	e3a01000 	mov	r1, #0	; 0x0
  57807c:	e1862000 	orr	r2, r6, r0
  578080:	e1873001 	orr	r3, r7, r1
  578084:	e18420fc 	strd	r2, [r4, ip]
  578088:	eaffffbb 	b	577f7c <_ZN9Character9updateAimEv+0x94>
  57808c:	e3530000 	cmp	r3, #0	; 0x0
  578090:	1affffeb 	bne	578044 <_ZN9Character9updateAimEv+0x15c>
  578094:	e3e02602 	mvn	r2, #2097152	; 0x200000
  578098:	e3e03000 	mvn	r3, #0	; 0x0
  57809c:	e0006002 	and	r6, r0, r2
  5780a0:	e0017003 	and	r7, r1, r3
  5780a4:	e3a00702 	mov	r0, #524288	; 0x80000
  5780a8:	e3a01000 	mov	r1, #0	; 0x0
  5780ac:	e1862000 	orr	r2, r6, r0
  5780b0:	e1873001 	orr	r3, r7, r1
  5780b4:	e18420fc 	strd	r2, [r4, ip]
  5780b8:	eaffffaf 	b	577f7c <_ZN9Character9updateAimEv+0x94>
  5780bc:	bfc90fdb 	.word	0xbfc90fdb
  5780c0:	3fc90fdb 	.word	0x3fc90fdb
