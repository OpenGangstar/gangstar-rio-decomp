/* _ZNK15TouchScreenBase14getTouchIDListEPlj
 * TouchScreenBase::getTouchIDList(long*, unsigned int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25947
 * Address: 0x00530e48  Size: 0x1a0
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25947
 * Status: analysis listing
 */

00530e48 <_ZNK15TouchScreenBase14getTouchIDListEPlj>:
  530e48:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  530e4c:	e5d03034 	ldrb	r3, [r0, #52]
  530e50:	e1a06001 	mov	r6, r1
  530e54:	e3530000 	cmp	r3, #0	; 0x0
  530e58:	0a00005b 	beq	530fcc <_ZNK15TouchScreenBase14getTouchIDListEPlj+0x184>
  530e5c:	e3520000 	cmp	r2, #0	; 0x0
  530e60:	13a03000 	movne	r3, #0	; 0x0
  530e64:	13a04001 	movne	r4, #1	; 0x1
  530e68:	15813000 	strne	r3, [r1]
  530e6c:	0a000056 	beq	530fcc <_ZNK15TouchScreenBase14getTouchIDListEPlj+0x184>
  530e70:	e5d0306c 	ldrb	r3, [r0, #108]
  530e74:	e3530000 	cmp	r3, #0	; 0x0
  530e78:	0a000003 	beq	530e8c <_ZNK15TouchScreenBase14getTouchIDListEPlj+0x44>
  530e7c:	e1520004 	cmp	r2, r4
  530e80:	83a03001 	movhi	r3, #1	; 0x1
  530e84:	87863104 	strhi	r3, [r6, r4, lsl #2]
  530e88:	80844003 	addhi	r4, r4, r3
  530e8c:	e5d030a4 	ldrb	r3, [r0, #164]
  530e90:	e3530000 	cmp	r3, #0	; 0x0
  530e94:	0a000003 	beq	530ea8 <_ZNK15TouchScreenBase14getTouchIDListEPlj+0x60>
  530e98:	e1520004 	cmp	r2, r4
  530e9c:	83a03002 	movhi	r3, #2	; 0x2
  530ea0:	87863104 	strhi	r3, [r6, r4, lsl #2]
  530ea4:	82844001 	addhi	r4, r4, #1	; 0x1
  530ea8:	e5d030dc 	ldrb	r3, [r0, #220]
  530eac:	e3530000 	cmp	r3, #0	; 0x0
  530eb0:	0a000003 	beq	530ec4 <_ZNK15TouchScreenBase14getTouchIDListEPlj+0x7c>
  530eb4:	e1520004 	cmp	r2, r4
  530eb8:	83a03003 	movhi	r3, #3	; 0x3
  530ebc:	87863104 	strhi	r3, [r6, r4, lsl #2]
  530ec0:	82844001 	addhi	r4, r4, #1	; 0x1
  530ec4:	e5d03114 	ldrb	r3, [r0, #276]
  530ec8:	e3530000 	cmp	r3, #0	; 0x0
  530ecc:	0a000003 	beq	530ee0 <_ZNK15TouchScreenBase14getTouchIDListEPlj+0x98>
  530ed0:	e1520004 	cmp	r2, r4
  530ed4:	83a03004 	movhi	r3, #4	; 0x4
  530ed8:	87863104 	strhi	r3, [r6, r4, lsl #2]
  530edc:	82844001 	addhi	r4, r4, #1	; 0x1
  530ee0:	e5d0314c 	ldrb	r3, [r0, #332]
  530ee4:	e3530000 	cmp	r3, #0	; 0x0
  530ee8:	0a000003 	beq	530efc <_ZNK15TouchScreenBase14getTouchIDListEPlj+0xb4>
  530eec:	e1520004 	cmp	r2, r4
  530ef0:	83a03005 	movhi	r3, #5	; 0x5
  530ef4:	87863104 	strhi	r3, [r6, r4, lsl #2]
  530ef8:	82844001 	addhi	r4, r4, #1	; 0x1
  530efc:	e5d03184 	ldrb	r3, [r0, #388]
  530f00:	e3530000 	cmp	r3, #0	; 0x0
  530f04:	0a000003 	beq	530f18 <_ZNK15TouchScreenBase14getTouchIDListEPlj+0xd0>
  530f08:	e1520004 	cmp	r2, r4
  530f0c:	83a03006 	movhi	r3, #6	; 0x6
  530f10:	87863104 	strhi	r3, [r6, r4, lsl #2]
  530f14:	82844001 	addhi	r4, r4, #1	; 0x1
  530f18:	e5d031bc 	ldrb	r3, [r0, #444]
  530f1c:	e3530000 	cmp	r3, #0	; 0x0
  530f20:	0a000003 	beq	530f34 <_ZNK15TouchScreenBase14getTouchIDListEPlj+0xec>
  530f24:	e1520004 	cmp	r2, r4
  530f28:	83a03007 	movhi	r3, #7	; 0x7
  530f2c:	87863104 	strhi	r3, [r6, r4, lsl #2]
  530f30:	82844001 	addhi	r4, r4, #1	; 0x1
  530f34:	e0865104 	add	r5, r6, r4, lsl #2
  530f38:	e1560005 	cmp	r6, r5
  530f3c:	0a000020 	beq	530fc4 <_ZNK15TouchScreenBase14getTouchIDListEPlj+0x17c>
  530f40:	e0667005 	rsb	r7, r6, r5
  530f44:	e1a00006 	mov	r0, r6
  530f48:	e1a01005 	mov	r1, r5
  530f4c:	e1a02147 	asr	r2, r7, #2
  530f50:	e16f2f12 	clz	r2, r2
  530f54:	e262201f 	rsb	r2, r2, #31	; 0x1f
  530f58:	e1a02082 	lsl	r2, r2, #1
  530f5c:	ebfc8834 	bl	453034 <_ZSt16__introsort_loopIPliEvT_S1_T0_>
  530f60:	e3570043 	cmp	r7, #67	; 0x43
  530f64:	da00001a 	ble	530fd4 <_ZNK15TouchScreenBase14getTouchIDListEPlj+0x18c>
  530f68:	e2867040 	add	r7, r6, #64	; 0x40
  530f6c:	e1a00006 	mov	r0, r6
  530f70:	e1a01007 	mov	r1, r7
  530f74:	ebfc8bd8 	bl	453edc <_ZSt16__insertion_sortIPlEvT_S1_>
  530f78:	e1550007 	cmp	r5, r7
  530f7c:	0a000010 	beq	530fc4 <_ZNK15TouchScreenBase14getTouchIDListEPlj+0x17c>
  530f80:	e2866038 	add	r6, r6, #56	; 0x38
  530f84:	e1a01007 	mov	r1, r7
  530f88:	e5b63004 	ldr	r3, [r6, #4]!
  530f8c:	e497c004 	ldr	ip, [r7], #4
  530f90:	e15c0003 	cmp	ip, r3
  530f94:	aa000007 	bge	530fb8 <_ZNK15TouchScreenBase14getTouchIDListEPlj+0x170>
  530f98:	e1a00001 	mov	r0, r1
  530f9c:	e1a02006 	mov	r2, r6
  530fa0:	e5803000 	str	r3, [r0]
  530fa4:	e1a01002 	mov	r1, r2
  530fa8:	e5323004 	ldr	r3, [r2, #-4]!
  530fac:	e1a00001 	mov	r0, r1
  530fb0:	e15c0003 	cmp	ip, r3
  530fb4:	bafffff9 	blt	530fa0 <_ZNK15TouchScreenBase14getTouchIDListEPlj+0x158>
  530fb8:	e1550007 	cmp	r5, r7
  530fbc:	e581c000 	str	ip, [r1]
  530fc0:	1affffef 	bne	530f84 <_ZNK15TouchScreenBase14getTouchIDListEPlj+0x13c>
  530fc4:	e1a00004 	mov	r0, r4
  530fc8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  530fcc:	e3a04000 	mov	r4, #0	; 0x0
  530fd0:	eaffffa6 	b	530e70 <_ZNK15TouchScreenBase14getTouchIDListEPlj+0x28>
  530fd4:	e1a00006 	mov	r0, r6
  530fd8:	e1a01005 	mov	r1, r5
  530fdc:	ebfc8bbe 	bl	453edc <_ZSt16__insertion_sortIPlEvT_S1_>
  530fe0:	e1a00004 	mov	r0, r4
  530fe4:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
