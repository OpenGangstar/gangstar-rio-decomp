/* _ZN14ScriptCommands16ActorSetInTurret5setupEv
 * ScriptCommands::ActorSetInTurret::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21571
 * Address: 0x00603000  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 21571
 * Status: analysis listing
 */

00603000 <_ZN14ScriptCommands16ActorSetInTurret5setupEv>:
  603000:	e59f30c8 	ldr	r3, [pc, #200]	; 6030d0 <_ZN14ScriptCommands16ActorSetInTurret5setupEv+0xd0>
  603004:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  603008:	e79f3003 	ldr	r3, [pc, r3]
  60300c:	e24dd014 	sub	sp, sp, #20	; 0x14
  603010:	e1a05000 	mov	r5, r0
  603014:	e5d33000 	ldrb	r3, [r3]
  603018:	e3530000 	cmp	r3, #0	; 0x0
  60301c:	1a000026 	bne	6030bc <_ZN14ScriptCommands16ActorSetInTurret5setupEv+0xbc>
  603020:	e2851010 	add	r1, r5, #16	; 0x10
  603024:	e5950004 	ldr	r0, [r5, #4]
  603028:	ebf9fe93 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60302c:	e2851014 	add	r1, r5, #20	; 0x14
  603030:	e3a08301 	mov	r8, #67108864	; 0x4000000
  603034:	e3a09000 	mov	r9, #0	; 0x0
  603038:	e1a04000 	mov	r4, r0
  60303c:	e5950004 	ldr	r0, [r5, #4]
  603040:	ebf9fe8d 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  603044:	e30028b8 	movw	r2, #2232	; 0x8b8
  603048:	e5943000 	ldr	r3, [r4]
  60304c:	e184a0d2 	ldrd	sl, [r4, r2]
  603050:	e18a6008 	orr	r6, sl, r8
  603054:	e18b7009 	orr	r7, fp, r9
  603058:	e18460f2 	strd	r6, [r4, r2]
  60305c:	e1a01000 	mov	r1, r0
  603060:	e1a05000 	mov	r5, r0
  603064:	e1a00004 	mov	r0, r4
  603068:	e1a0e00f 	mov	lr, pc
  60306c:	e593f088 	ldr	pc, [r3, #136]
  603070:	e1a00004 	mov	r0, r4
  603074:	ebfd9f22 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  603078:	e3500000 	cmp	r0, #0	; 0x0
  60307c:	0a00000c 	beq	6030b4 <_ZN14ScriptCommands16ActorSetInTurret5setupEv+0xb4>
  603080:	e5943b8c 	ldr	r3, [r4, #2956]
  603084:	e3530000 	cmp	r3, #0	; 0x0
  603088:	0a000009 	beq	6030b4 <_ZN14ScriptCommands16ActorSetInTurret5setupEv+0xb4>
  60308c:	e28d6004 	add	r6, sp, #4	; 0x4
  603090:	e1a01005 	mov	r1, r5
  603094:	e1a00006 	mov	r0, r6
  603098:	e5953000 	ldr	r3, [r5]
  60309c:	e1a0e00f 	mov	lr, pc
  6030a0:	e593f06c 	ldr	pc, [r3, #108]
  6030a4:	e1a00004 	mov	r0, r4
  6030a8:	e1a01006 	mov	r1, r6
  6030ac:	e3a02000 	mov	r2, #0	; 0x0
  6030b0:	ebfdc0e3 	bl	573444 <_ZN9Character11parkVehicleERKN6glitch4core8vector3dIfEEb>
  6030b4:	e28dd014 	add	sp, sp, #20	; 0x14
  6030b8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  6030bc:	e5901010 	ldr	r1, [r0, #16]
  6030c0:	e59f000c 	ldr	r0, [pc, #12]	; 6030d4 <_ZN14ScriptCommands16ActorSetInTurret5setupEv+0xd4>
  6030c4:	e08f0000 	add	r0, pc, r0
  6030c8:	eb0c078e 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  6030cc:	eaffffd3 	b	603020 <_ZN14ScriptCommands16ActorSetInTurret5setupEv+0x20>
  6030d0:	00886980 	.word	0x00886980
  6030d4:	00750c2c 	.word	0x00750c2c
