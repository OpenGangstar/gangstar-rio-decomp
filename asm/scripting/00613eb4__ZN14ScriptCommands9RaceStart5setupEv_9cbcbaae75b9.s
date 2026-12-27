/* _ZN14ScriptCommands9RaceStart5setupEv
 * ScriptCommands::RaceStart::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29298
 * Address: 0x00613eb4  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 29298
 * Status: analysis listing
 */

00613eb4 <_ZN14ScriptCommands9RaceStart5setupEv>:
  613eb4:	e92d4070 	push	{r4, r5, r6, lr}
  613eb8:	e5905004 	ldr	r5, [r0, #4]
  613ebc:	e2801010 	add	r1, r0, #16	; 0x10
  613ec0:	e1a04000 	mov	r4, r0
  613ec4:	e1a00005 	mov	r0, r5
  613ec8:	ebf9baeb 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  613ecc:	e59f3098 	ldr	r3, [pc, #152]	; 613f6c <_ZN14ScriptCommands9RaceStart5setupEv+0xb8>
  613ed0:	e3002bb8 	movw	r2, #3000	; 0xbb8
  613ed4:	e79f3003 	ldr	r3, [pc, r3]
  613ed8:	e5850018 	str	r0, [r5, #24]
  613edc:	e5832000 	str	r2, [r3]
  613ee0:	ebf933ed 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  613ee4:	e5943004 	ldr	r3, [r4, #4]
  613ee8:	e5931018 	ldr	r1, [r3, #24]
  613eec:	e5900008 	ldr	r0, [r0, #8]
  613ef0:	ebf9af66 	bl	47fc90 <_ZN4Race13setPlayerPathEPK4Path>
  613ef4:	ebf933e8 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  613ef8:	e5900008 	ldr	r0, [r0, #8]
  613efc:	ebf9b295 	bl	480958 <_ZN4Race5readyEv>
  613f00:	e59f3068 	ldr	r3, [pc, #104]	; 613f70 <_ZN14ScriptCommands9RaceStart5setupEv+0xbc>
  613f04:	e79f4003 	ldr	r4, [pc, r3]
  613f08:	e5945000 	ldr	r5, [r4]
  613f0c:	e3550000 	cmp	r5, #0	; 0x0
  613f10:	0a00000b 	beq	613f44 <_ZN14ScriptCommands9RaceStart5setupEv+0x90>
  613f14:	e1a00005 	mov	r0, r5
  613f18:	ebf8f586 	bl	451538 <_ZN18WantedLevelManager16storeWantedLevelEv>
  613f1c:	e1a00005 	mov	r0, r5
  613f20:	ebf8f5a6 	bl	4515c0 <_ZN18WantedLevelManager16resetWantedLevelEv>
  613f24:	e1a00005 	mov	r0, r5
  613f28:	e3a01000 	mov	r1, #0	; 0x0
  613f2c:	ebf8f607 	bl	451750 <_ZN18WantedLevelManager4lockEi>
  613f30:	ebf933d9 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  613f34:	e30311f4 	movw	r1, #12788	; 0x31f4
  613f38:	e3a02001 	mov	r2, #1	; 0x1
  613f3c:	e8bd4070 	pop	{r4, r5, r6, lr}
  613f40:	eaf93765 	b	461cdc <_ZN12StoryManager16missionObjectiveEib>
  613f44:	e59f1028 	ldr	r1, [pc, #40]	; 613f74 <_ZN14ScriptCommands9RaceStart5setupEv+0xc0>
  613f48:	e3a02085 	mov	r2, #133	; 0x85
  613f4c:	e3a03001 	mov	r3, #1	; 0x1
  613f50:	e3a00080 	mov	r0, #128	; 0x80
  613f54:	e08f1001 	add	r1, pc, r1
  613f58:	ebf5e0d3 	bl	38c2ac <_Z11CustomAllocjPKcii>
  613f5c:	e1a05000 	mov	r5, r0
  613f60:	ebf8f3ca 	bl	450e90 <_ZN18WantedLevelManagerC1Ev>
  613f64:	e5845000 	str	r5, [r4]
  613f68:	eaffffe9 	b	613f14 <_ZN14ScriptCommands9RaceStart5setupEv+0x60>
  613f6c:	00873d64 	.word	0x00873d64
  613f70:	008741f4 	.word	0x008741f4
  613f74:	00716010 	.word	0x00716010
