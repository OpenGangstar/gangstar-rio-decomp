/* _ZN14ScriptCommands15ActorTurnToward5setupEv
 * ScriptCommands::ActorTurnToward::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35328
 * Address: 0x00602e40  Size: 0xc8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 35328
 * Status: analysis listing
 */

00602e40 <_ZN14ScriptCommands15ActorTurnToward5setupEv>:
  602e40:	e92d4030 	push	{r4, r5, lr}
  602e44:	e5901010 	ldr	r1, [r0, #16]
  602e48:	e5900004 	ldr	r0, [r0, #4]
  602e4c:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  602e50:	e3510006 	cmp	r1, #6	; 0x6
  602e54:	e5904018 	ldr	r4, [r0, #24]
  602e58:	0a00000d 	beq	602e94 <_ZN14ScriptCommands15ActorTurnToward5setupEv+0x54>
  602e5c:	ebf9ffd4 	bl	482db4 <_ZNK6Script10findObjectEi>
  602e60:	e3500000 	cmp	r0, #0	; 0x0
  602e64:	0a000008 	beq	602e8c <_ZN14ScriptCommands15ActorTurnToward5setupEv+0x4c>
  602e68:	e5903000 	ldr	r3, [r0]
  602e6c:	e28d5010 	add	r5, sp, #16	; 0x10
  602e70:	e1a01000 	mov	r1, r0
  602e74:	e1a00005 	mov	r0, r5
  602e78:	e1a0e00f 	mov	lr, pc
  602e7c:	e593f06c 	ldr	pc, [r3, #108]
  602e80:	e1a00004 	mov	r0, r4
  602e84:	e1a01005 	mov	r1, r5
  602e88:	ebfdb63d 	bl	570784 <_ZN9Character18setTurnTowardPointERKN6glitch4core8vector3dIfEE>
  602e8c:	e28dd02c 	add	sp, sp, #44	; 0x2c
  602e90:	e8bd8030 	pop	{r4, r5, pc}
  602e94:	e59439c0 	ldr	r3, [r4, #2496]
  602e98:	e3530000 	cmp	r3, #0	; 0x0
  602e9c:	1afffffa 	bne	602e8c <_ZN14ScriptCommands15ActorTurnToward5setupEv+0x4c>
  602ea0:	e5943850 	ldr	r3, [r4, #2128]
  602ea4:	e3530000 	cmp	r3, #0	; 0x0
  602ea8:	11a01003 	movne	r1, r3
  602eac:	128d501c 	addne	r5, sp, #28	; 0x1c
  602eb0:	15933000 	ldrne	r3, [r3]
  602eb4:	1affffee 	bne	602e74 <_ZN14ScriptCommands15ActorTurnToward5setupEv+0x34>
  602eb8:	e2843e93 	add	r3, r4, #2352	; 0x930
  602ebc:	e2833004 	add	r3, r3, #4	; 0x4
  602ec0:	edd37a00 	flds	s15, [r3]
  602ec4:	eef57ac0 	fcmpezs	s15
  602ec8:	eef1fa10 	fmstat
  602ecc:	daffffee 	ble	602e8c <_ZN14ScriptCommands15ActorTurnToward5setupEv+0x4c>
  602ed0:	e5943930 	ldr	r3, [r4, #2352]
  602ed4:	e5942000 	ldr	r2, [r4]
  602ed8:	e1a00003 	mov	r0, r3
  602edc:	e5933000 	ldr	r3, [r3]
  602ee0:	e5925084 	ldr	r5, [r2, #132]
  602ee4:	e1a0e00f 	mov	lr, pc
  602ee8:	e593f070 	ldr	pc, [r3, #112]
  602eec:	e1a0c00d 	mov	ip, sp
  602ef0:	e890000f 	ldm	r0, {r0, r1, r2, r3}
  602ef4:	e88c000f 	stm	ip, {r0, r1, r2, r3}
  602ef8:	e1a00004 	mov	r0, r4
  602efc:	e1a0100d 	mov	r1, sp
  602f00:	e12fff35 	blx	r5
  602f04:	eaffffe0 	b	602e8c <_ZN14ScriptCommands15ActorTurnToward5setupEv+0x4c>
