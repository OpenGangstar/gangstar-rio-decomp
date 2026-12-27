/* _ZN11LevelObject18updateSunOcclusionEv
 * LevelObject::updateSunOcclusion()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32005
 * Address: 0x003cbd50  Size: 0xc0
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 32005
 * Status: analysis listing
 */

003cbd50 <_ZN11LevelObject18updateSunOcclusionEv>:
  3cbd50:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3cbd54:	e24dd018 	sub	sp, sp, #24	; 0x18
  3cbd58:	e5903000 	ldr	r3, [r0]
  3cbd5c:	e1a04000 	mov	r4, r0
  3cbd60:	e1a0e00f 	mov	lr, pc
  3cbd64:	e593f0e8 	ldr	pc, [r3, #232]
  3cbd68:	e2507000 	subs	r7, r0, #0	; 0x0
  3cbd6c:	03a005fe 	moveq	r0, #1065353216	; 0x3f800000
  3cbd70:	0a000021 	beq	3cbdfc <_ZN11LevelObject18updateSunOcclusionEv+0xac>
  3cbd74:	e59f3090 	ldr	r3, [pc, #144]	; 3cbe0c <_ZN11LevelObject18updateSunOcclusionEv+0xbc>
  3cbd78:	e79f3003 	ldr	r3, [pc, r3]
  3cbd7c:	e5933000 	ldr	r3, [r3]
  3cbd80:	e1530004 	cmp	r3, r4
  3cbd84:	0a00001e 	beq	3cbe04 <_ZN11LevelObject18updateSunOcclusionEv+0xb4>
  3cbd88:	e1a00003 	mov	r0, r3
  3cbd8c:	e5933000 	ldr	r3, [r3]
  3cbd90:	e1a0e00f 	mov	lr, pc
  3cbd94:	e593f140 	ldr	pc, [r3, #320]
  3cbd98:	e1540000 	cmp	r4, r0
  3cbd9c:	13a08000 	movne	r8, #0	; 0x0
  3cbda0:	0a000017 	beq	3cbe04 <_ZN11LevelObject18updateSunOcclusionEv+0xb4>
  3cbda4:	e5d43020 	ldrb	r3, [r4, #32]
  3cbda8:	e28d600c 	add	r6, sp, #12	; 0xc
  3cbdac:	e1a01004 	mov	r1, r4
  3cbdb0:	e1a00006 	mov	r0, r6
  3cbdb4:	e2433001 	sub	r3, r3, #1	; 0x1
  3cbdb8:	e6ef3073 	uxtb	r3, r3
  3cbdbc:	e5c43020 	strb	r3, [r4, #32]
  3cbdc0:	e3530000 	cmp	r3, #0	; 0x0
  3cbdc4:	03a03008 	moveq	r3, #8	; 0x8
  3cbdc8:	05c43020 	strbeq	r3, [r4, #32]
  3cbdcc:	e5943000 	ldr	r3, [r4]
  3cbdd0:	13a05000 	movne	r5, #0	; 0x0
  3cbdd4:	03a05001 	moveq	r5, #1	; 0x1
  3cbdd8:	e1a0e00f 	mov	lr, pc
  3cbddc:	e593f06c 	ldr	pc, [r3, #108]
  3cbde0:	e2843018 	add	r3, r4, #24	; 0x18
  3cbde4:	e1a00007 	mov	r0, r7
  3cbde8:	e1a01006 	mov	r1, r6
  3cbdec:	e1a02008 	mov	r2, r8
  3cbdf0:	e284401c 	add	r4, r4, #28	; 0x1c
  3cbdf4:	e88d0030 	stm	sp, {r4, r5}
  3cbdf8:	ebffff90 	bl	3cbc40 <_ZN11LevelObject12SunOcclusion6updateEN6glitch4core8vector3dIfEEbRPK18SunOcclusionVolumeRfb>
  3cbdfc:	e28dd018 	add	sp, sp, #24	; 0x18
  3cbe00:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3cbe04:	e3a08001 	mov	r8, #1	; 0x1
  3cbe08:	eaffffe5 	b	3cbda4 <_ZN11LevelObject18updateSunOcclusionEv+0x54>
  3cbe0c:	00abce74 	.word	0x00abce74
