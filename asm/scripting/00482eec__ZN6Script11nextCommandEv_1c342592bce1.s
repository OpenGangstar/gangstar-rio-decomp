/* _ZN6Script11nextCommandEv
 * Script::nextCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12559
 * Address: 0x00482eec  Size: 0x12c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script; source candidate from embedded path
 * Source file candidate: Script.cpp
 * Section: .text
 * Alias symbol indices: 12559
 * Status: analysis listing
 */

00482eec <_ZN6Script11nextCommandEv>:
  482eec:	e92d4010 	push	{r4, lr}
  482ef0:	e9900006 	ldmib	r0, {r1, r2}
  482ef4:	e1a04000 	mov	r4, r0
  482ef8:	e2413001 	sub	r3, r1, #1	; 0x1
  482efc:	e1520003 	cmp	r2, r3
  482f00:	aa000019 	bge	482f6c <_ZN6Script11nextCommandEv+0x80>
  482f04:	e2823001 	add	r3, r2, #1	; 0x1
  482f08:	e5803008 	str	r3, [r0, #8]
  482f0c:	e1530001 	cmp	r3, r1
  482f10:	aa000015 	bge	482f6c <_ZN6Script11nextCommandEv+0x80>
  482f14:	e5900014 	ldr	r0, [r0, #20]
  482f18:	e7903103 	ldr	r3, [r0, r3, lsl #2]
  482f1c:	e3530000 	cmp	r3, #0	; 0x0
  482f20:	0282c002 	addeq	ip, r2, #2	; 0x2
  482f24:	01a0210c 	lsleq	r2, ip, #2
  482f28:	0a000012 	beq	482f78 <_ZN6Script11nextCommandEv+0x8c>
  482f2c:	e1a00003 	mov	r0, r3
  482f30:	e5933000 	ldr	r3, [r3]
  482f34:	e1a0e00f 	mov	lr, pc
  482f38:	e593f000 	ldr	pc, [r3]
  482f3c:	e59f30cc 	ldr	r3, [pc, #204]	; 483010 <_ZN6Script11nextCommandEv+0x124>
  482f40:	e79f3003 	ldr	r3, [pc, r3]
  482f44:	e5d33000 	ldrb	r3, [r3]
  482f48:	e3530000 	cmp	r3, #0	; 0x0
  482f4c:	1a000024 	bne	482fe4 <_ZN6Script11nextCommandEv+0xf8>
  482f50:	e59f30bc 	ldr	r3, [pc, #188]	; 483014 <_ZN6Script11nextCommandEv+0x128>
  482f54:	e79f3003 	ldr	r3, [pc, r3]
  482f58:	e5d33000 	ldrb	r3, [r3]
  482f5c:	e3530000 	cmp	r3, #0	; 0x0
  482f60:	1a00000d 	bne	482f9c <_ZN6Script11nextCommandEv+0xb0>
  482f64:	e3a00001 	mov	r0, #1	; 0x1
  482f68:	e8bd8010 	pop	{r4, pc}
  482f6c:	e5841008 	str	r1, [r4, #8]
  482f70:	e3a00000 	mov	r0, #0	; 0x0
  482f74:	e8bd8010 	pop	{r4, pc}
  482f78:	e15c0001 	cmp	ip, r1
  482f7c:	e584c008 	str	ip, [r4, #8]
  482f80:	e28cc001 	add	ip, ip, #1	; 0x1
  482f84:	aafffff8 	bge	482f6c <_ZN6Script11nextCommandEv+0x80>
  482f88:	e7903002 	ldr	r3, [r0, r2]
  482f8c:	e2822004 	add	r2, r2, #4	; 0x4
  482f90:	e3530000 	cmp	r3, #0	; 0x0
  482f94:	1affffe4 	bne	482f2c <_ZN6Script11nextCommandEv+0x40>
  482f98:	eafffff6 	b	482f78 <_ZN6Script11nextCommandEv+0x8c>
  482f9c:	ebfc369a 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  482fa0:	e5903004 	ldr	r3, [r0, #4]
  482fa4:	e3530000 	cmp	r3, #0	; 0x0
  482fa8:	0affffed 	beq	482f64 <_ZN6Script11nextCommandEv+0x78>
  482fac:	ebfc3696 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  482fb0:	e5943014 	ldr	r3, [r4, #20]
  482fb4:	e5942008 	ldr	r2, [r4, #8]
  482fb8:	e7932102 	ldr	r2, [r3, r2, lsl #2]
  482fbc:	e5923000 	ldr	r3, [r2]
  482fc0:	e5904004 	ldr	r4, [r0, #4]
  482fc4:	e1a00002 	mov	r0, r2
  482fc8:	e1a0e00f 	mov	lr, pc
  482fcc:	e593f028 	ldr	pc, [r3, #40]
  482fd0:	e1a01000 	mov	r1, r0
  482fd4:	e1a00004 	mov	r0, r4
  482fd8:	eb04ea6e 	bl	5bd998 <_ZN16InGameTextLayout15setRacePositionEPKc>
  482fdc:	e3a00001 	mov	r0, #1	; 0x1
  482fe0:	e8bd8010 	pop	{r4, pc}
  482fe4:	e5940008 	ldr	r0, [r4, #8]
  482fe8:	e3a01001 	mov	r1, #1	; 0x1
  482fec:	e5943014 	ldr	r3, [r4, #20]
  482ff0:	e1a02001 	mov	r2, r1
  482ff4:	e7933100 	ldr	r3, [r3, r0, lsl #2]
  482ff8:	e1a00003 	mov	r0, r3
  482ffc:	e5933000 	ldr	r3, [r3]
  483000:	e1a0e00f 	mov	lr, pc
  483004:	e593f02c 	ldr	pc, [r3, #44]
  483008:	e3a00001 	mov	r0, #1	; 0x1
  48300c:	e8bd8010 	pop	{r4, pc}
  483010:	00a0551c 	.word	0x00a0551c
  483014:	00a03e94 	.word	0x00a03e94
