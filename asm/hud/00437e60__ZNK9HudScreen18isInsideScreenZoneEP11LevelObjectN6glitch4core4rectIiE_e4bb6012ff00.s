/* _ZNK9HudScreen18isInsideScreenZoneEP11LevelObjectN6glitch4core4rectIiEE
 * HudScreen::isInsideScreenZone(LevelObject*, glitch::core::rect<int>) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19492
 * Address: 0x00437e60  Size: 0x138
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudScreen
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19492
 * Status: analysis listing
 */

00437e60 <_ZNK9HudScreen18isInsideScreenZoneEP11LevelObjectN6glitch4core4rectIiEE>:
  437e60:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  437e64:	e1a04002 	mov	r4, r2
  437e68:	e59f2124 	ldr	r2, [pc, #292]	; 437f94 <_ZNK9HudScreen18isInsideScreenZoneEP11LevelObjectN6glitch4core4rectIiEE+0x134>
  437e6c:	e307cabc 	movw	ip, #31420	; 0x7abc
  437e70:	e340c001 	movt	ip, #1	; 0x1
  437e74:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  437e78:	e79f2002 	ldr	r2, [pc, r2]
  437e7c:	e5913000 	ldr	r3, [r1]
  437e80:	e1a0000d 	mov	r0, sp
  437e84:	e1a0600d 	mov	r6, sp
  437e88:	e5922000 	ldr	r2, [r2]
  437e8c:	e792200c 	ldr	r2, [r2, ip]
  437e90:	e5922018 	ldr	r2, [r2, #24]
  437e94:	e5927024 	ldr	r7, [r2, #36]
  437e98:	e5972000 	ldr	r2, [r7]
  437e9c:	e5925018 	ldr	r5, [r2, #24]
  437ea0:	e1a0e00f 	mov	lr, pc
  437ea4:	e593f06c 	ldr	pc, [r3, #108]
  437ea8:	eb0325bd 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  437eac:	eb033041 	bl	503fb8 <_ZNK13CameraManager9getCameraEv>
  437eb0:	e3500000 	cmp	r0, #0	; 0x0
  437eb4:	e58d0014 	str	r0, [sp, #20]
  437eb8:	0a000005 	beq	437ed4 <_ZNK9HudScreen18isInsideScreenZoneEP11LevelObjectN6glitch4core4rectIiEE+0x74>
  437ebc:	e5903000 	ldr	r3, [r0]
  437ec0:	e3a01001 	mov	r1, #1	; 0x1
  437ec4:	e513300c 	ldr	r3, [r3, #-12]
  437ec8:	e2833004 	add	r3, r3, #4	; 0x4
  437ecc:	e0800003 	add	r0, r0, r3
  437ed0:	ebfd3b5a 	bl	386c40 <__aeabi_uwrite8+0x610>
  437ed4:	e1a01007 	mov	r1, r7
  437ed8:	e1a0200d 	mov	r2, sp
  437edc:	e28d000c 	add	r0, sp, #12	; 0xc
  437ee0:	e28d3014 	add	r3, sp, #20	; 0x14
  437ee4:	e12fff35 	blx	r5
  437ee8:	e59d5014 	ldr	r5, [sp, #20]
  437eec:	e3550000 	cmp	r5, #0	; 0x0
  437ef0:	0a000007 	beq	437f14 <_ZNK9HudScreen18isInsideScreenZoneEP11LevelObjectN6glitch4core4rectIiEE+0xb4>
  437ef4:	e5953000 	ldr	r3, [r5]
  437ef8:	e3a01001 	mov	r1, #1	; 0x1
  437efc:	e513700c 	ldr	r7, [r3, #-12]
  437f00:	e0856007 	add	r6, r5, r7
  437f04:	e2860004 	add	r0, r6, #4	; 0x4
  437f08:	ebfd3b5a 	bl	386c78 <__aeabi_uwrite8+0x648>
  437f0c:	e3500000 	cmp	r0, #0	; 0x0
  437f10:	0a00000c 	beq	437f48 <_ZNK9HudScreen18isInsideScreenZoneEP11LevelObjectN6glitch4core4rectIiEE+0xe8>
  437f14:	e59d3010 	ldr	r3, [sp, #16]
  437f18:	e594200c 	ldr	r2, [r4, #12]
  437f1c:	e243100a 	sub	r1, r3, #10	; 0xa
  437f20:	e59dc00c 	ldr	ip, [sp, #12]
  437f24:	e1510002 	cmp	r1, r2
  437f28:	aa000003 	bge	437f3c <_ZNK9HudScreen18isInsideScreenZoneEP11LevelObjectN6glitch4core4rectIiEE+0xdc>
  437f2c:	e5942004 	ldr	r2, [r4, #4]
  437f30:	e283300a 	add	r3, r3, #10	; 0xa
  437f34:	e1530002 	cmp	r3, r2
  437f38:	ca00000b 	bgt	437f6c <_ZNK9HudScreen18isInsideScreenZoneEP11LevelObjectN6glitch4core4rectIiEE+0x10c>
  437f3c:	e3a00000 	mov	r0, #0	; 0x0
  437f40:	e28dd01c 	add	sp, sp, #28	; 0x1c
  437f44:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  437f48:	e1a00006 	mov	r0, r6
  437f4c:	e7953007 	ldr	r3, [r5, r7]
  437f50:	e1a0e00f 	mov	lr, pc
  437f54:	e593f008 	ldr	pc, [r3, #8]
  437f58:	e7953007 	ldr	r3, [r5, r7]
  437f5c:	e1a00006 	mov	r0, r6
  437f60:	e1a0e00f 	mov	lr, pc
  437f64:	e593f004 	ldr	pc, [r3, #4]
  437f68:	eaffffe9 	b	437f14 <_ZNK9HudScreen18isInsideScreenZoneEP11LevelObjectN6glitch4core4rectIiEE+0xb4>
  437f6c:	e5943008 	ldr	r3, [r4, #8]
  437f70:	e24c200a 	sub	r2, ip, #10	; 0xa
  437f74:	e1520003 	cmp	r2, r3
  437f78:	aaffffef 	bge	437f3c <_ZNK9HudScreen18isInsideScreenZoneEP11LevelObjectN6glitch4core4rectIiEE+0xdc>
  437f7c:	e5943000 	ldr	r3, [r4]
  437f80:	e28c000a 	add	r0, ip, #10	; 0xa
  437f84:	e1500003 	cmp	r0, r3
  437f88:	d3a00000 	movle	r0, #0	; 0x0
  437f8c:	c3a00001 	movgt	r0, #1	; 0x1
  437f90:	eaffffea 	b	437f40 <_ZNK9HudScreen18isInsideScreenZoneEP11LevelObjectN6glitch4core4rectIiEE+0xe0>
  437f94:	00a51e0c 	.word	0x00a51e0c
