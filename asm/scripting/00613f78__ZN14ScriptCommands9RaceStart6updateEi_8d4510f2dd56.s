/* _ZN14ScriptCommands9RaceStart6updateEi
 * ScriptCommands::RaceStart::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10348
 * Address: 0x00613f78  Size: 0x238
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 10348
 * Status: analysis listing
 */

00613f78 <_ZN14ScriptCommands9RaceStart6updateEi>:
  613f78:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  613f7c:	e59f4204 	ldr	r4, [pc, #516]	; 614188 <_ZN14ScriptCommands9RaceStart6updateEi+0x210>
  613f80:	e59f3204 	ldr	r3, [pc, #516]	; 61418c <_ZN14ScriptCommands9RaceStart6updateEi+0x214>
  613f84:	e24dd050 	sub	sp, sp, #80	; 0x50
  613f88:	e08f4004 	add	r4, pc, r4
  613f8c:	e1a05000 	mov	r5, r0
  613f90:	e1a06001 	mov	r6, r1
  613f94:	e7943003 	ldr	r3, [r4, r3]
  613f98:	e5d33000 	ldrb	r3, [r3]
  613f9c:	e3530000 	cmp	r3, #0	; 0x0
  613fa0:	1a000008 	bne	613fc8 <_ZN14ScriptCommands9RaceStart6updateEi+0x50>
  613fa4:	ebf5f361 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  613fa8:	e1a08000 	mov	r8, r0
  613fac:	ebf5f296 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  613fb0:	e5903008 	ldr	r3, [r0, #8]
  613fb4:	e3530000 	cmp	r3, #0	; 0x0
  613fb8:	0a00000d 	beq	613ff4 <_ZN14ScriptCommands9RaceStart6updateEi+0x7c>
  613fbc:	e3a00000 	mov	r0, #0	; 0x0
  613fc0:	e28dd050 	add	sp, sp, #80	; 0x50
  613fc4:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  613fc8:	e1a01000 	mov	r1, r0
  613fcc:	e5902010 	ldr	r2, [r0, #16]
  613fd0:	e59f01b8 	ldr	r0, [pc, #440]	; 614190 <_ZN14ScriptCommands9RaceStart6updateEi+0x218>
  613fd4:	e08f0000 	add	r0, pc, r0
  613fd8:	eb0bc3ca 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  613fdc:	ebf5f353 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  613fe0:	e1a08000 	mov	r8, r0
  613fe4:	ebf5f288 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  613fe8:	e5903008 	ldr	r3, [r0, #8]
  613fec:	e3530000 	cmp	r3, #0	; 0x0
  613ff0:	1afffff1 	bne	613fbc <_ZN14ScriptCommands9RaceStart6updateEi+0x44>
  613ff4:	ebf5f309 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  613ff8:	ebfd0a3e 	bl	5568f8 <_ZNK13ScriptManager26areBlockingCommandsSkippedEv>
  613ffc:	e3500000 	cmp	r0, #0	; 0x0
  614000:	0a00002d 	beq	6140bc <_ZN14ScriptCommands9RaceStart6updateEi+0x144>
  614004:	e59f7188 	ldr	r7, [pc, #392]	; 614194 <_ZN14ScriptCommands9RaceStart6updateEi+0x21c>
  614008:	e59f2188 	ldr	r2, [pc, #392]	; 614198 <_ZN14ScriptCommands9RaceStart6updateEi+0x220>
  61400c:	e1a01008 	mov	r1, r8
  614010:	e3a03000 	mov	r3, #0	; 0x0
  614014:	e1a0000d 	mov	r0, sp
  614018:	e08f2002 	add	r2, pc, r2
  61401c:	e1a0600d 	mov	r6, sp
  614020:	eb000f80 	bl	617e28 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x278>
  614024:	e1a0000d 	mov	r0, sp
  614028:	eb0c11f2 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  61402c:	ebf9339a 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  614030:	e5953004 	ldr	r3, [r5, #4]
  614034:	e5931018 	ldr	r1, [r3, #24]
  614038:	e5905008 	ldr	r5, [r0, #8]
  61403c:	e1a00005 	mov	r0, r5
  614040:	ebf9af12 	bl	47fc90 <_ZN4Race13setPlayerPathEPK4Path>
  614044:	e1a00005 	mov	r0, r5
  614048:	ebf9b245 	bl	480964 <_ZN4Race2goEv>
  61404c:	ebf5f26e 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  614050:	e5903004 	ldr	r3, [r0, #4]
  614054:	e3530000 	cmp	r3, #0	; 0x0
  614058:	0a00000c 	beq	614090 <_ZN14ScriptCommands9RaceStart6updateEi+0x118>
  61405c:	ebf5f26a 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  614060:	e59f2134 	ldr	r2, [pc, #308]	; 61419c <_ZN14ScriptCommands9RaceStart6updateEi+0x224>
  614064:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  614068:	e30311f3 	movw	r1, #12787	; 0x31f3
  61406c:	e3403001 	movt	r3, #1	; 0x1
  614070:	e7942002 	ldr	r2, [r4, r2]
  614074:	e5922000 	ldr	r2, [r2]
  614078:	e5905004 	ldr	r5, [r0, #4]
  61407c:	e7920003 	ldr	r0, [r2, r3]
  614080:	ebfc4130 	bl	524548 <_ZNK13StringManager9getStringEi>
  614084:	e1a01000 	mov	r1, r0
  614088:	e1a00005 	mov	r0, r5
  61408c:	ebfea561 	bl	5bd618 <_ZN16InGameTextLayout12setRaceTimerEPKc>
  614090:	ebf5da98 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  614094:	ebf83a4a 	bl	4229c4 <_ZN11CHudManager4showEv>
  614098:	e7943007 	ldr	r3, [r4, r7]
  61409c:	e3a02e7d 	mov	r2, #2000	; 0x7d0
  6140a0:	e5832000 	str	r2, [r3]
  6140a4:	ebf5da93 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  6140a8:	ebf841b0 	bl	424770 <_ZN11CHudManager14activateScreenEv>
  6140ac:	ebf5da91 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  6140b0:	ebf83b6d 	bl	422e6c <_ZN11CHudManager6unlockEv>
  6140b4:	e3a00001 	mov	r0, #1	; 0x1
  6140b8:	eaffffc0 	b	613fc0 <_ZN14ScriptCommands9RaceStart6updateEi+0x48>
  6140bc:	e59f70d0 	ldr	r7, [pc, #208]	; 614194 <_ZN14ScriptCommands9RaceStart6updateEi+0x21c>
  6140c0:	e7942007 	ldr	r2, [r4, r7]
  6140c4:	e5923000 	ldr	r3, [r2]
  6140c8:	e3530000 	cmp	r3, #0	; 0x0
  6140cc:	daffffcd 	ble	614008 <_ZN14ScriptCommands9RaceStart6updateEi+0x90>
  6140d0:	e0666003 	rsb	r6, r6, r3
  6140d4:	e5826000 	str	r6, [r2]
  6140d8:	e3560000 	cmp	r6, #0	; 0x0
  6140dc:	b5820000 	strlt	r0, [r2]
  6140e0:	a3042dd3 	movwge	r2, #19923	; 0x4dd3
  6140e4:	a2866ffa 	addge	r6, r6, #1000	; 0x3e8
  6140e8:	a3412062 	movtge	r2, #4194	; 0x1062
  6140ec:	b3a03001 	movlt	r3, #1	; 0x1
  6140f0:	a1a03fc6 	asrge	r3, r6, #31
  6140f4:	a0c61692 	smullge	r1, r6, r2, r6
  6140f8:	e59f20a0 	ldr	r2, [pc, #160]	; 6141a0 <_ZN14ScriptCommands9RaceStart6updateEi+0x228>
  6140fc:	e7941002 	ldr	r1, [r4, r2]
  614100:	a0633346 	rsbge	r3, r3, r6, asr #6
  614104:	e5912000 	ldr	r2, [r1]
  614108:	e1520003 	cmp	r2, r3
  61410c:	0a000018 	beq	614174 <_ZN14ScriptCommands9RaceStart6updateEi+0x1fc>
  614110:	e59f408c 	ldr	r4, [pc, #140]	; 6141a4 <_ZN14ScriptCommands9RaceStart6updateEi+0x22c>
  614114:	e1a02003 	mov	r2, r3
  614118:	e5813000 	str	r3, [r1]
  61411c:	e59f1084 	ldr	r1, [pc, #132]	; 6141a8 <_ZN14ScriptCommands9RaceStart6updateEi+0x230>
  614120:	e08f4004 	add	r4, pc, r4
  614124:	e1a00004 	mov	r0, r4
  614128:	e08f1001 	add	r1, pc, r1
  61412c:	ebf57436 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  614130:	ebf5f235 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  614134:	e5903004 	ldr	r3, [r0, #4]
  614138:	e3530000 	cmp	r3, #0	; 0x0
  61413c:	0a000003 	beq	614150 <_ZN14ScriptCommands9RaceStart6updateEi+0x1d8>
  614140:	ebf5f231 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  614144:	e1a01004 	mov	r1, r4
  614148:	e5900004 	ldr	r0, [r0, #4]
  61414c:	ebfea531 	bl	5bd618 <_ZN16InGameTextLayout12setRaceTimerEPKc>
  614150:	e59f2054 	ldr	r2, [pc, #84]	; 6141ac <_ZN14ScriptCommands9RaceStart6updateEi+0x234>
  614154:	e28d4028 	add	r4, sp, #40	; 0x28
  614158:	e1a00004 	mov	r0, r4
  61415c:	e1a01008 	mov	r1, r8
  614160:	e08f2002 	add	r2, pc, r2
  614164:	e3a03000 	mov	r3, #0	; 0x0
  614168:	eb000f2e 	bl	617e28 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x278>
  61416c:	e1a00004 	mov	r0, r4
  614170:	eb0c11a0 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  614174:	ebf5da5f 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  614178:	ebf84180 	bl	424780 <_ZN11CHudManager16deactivateScreenEv>
  61417c:	ebf5da5d 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  614180:	ebf83b36 	bl	422e60 <_ZN11CHudManager4lockEv>
  614184:	eaffff8c 	b	613fbc <_ZN14ScriptCommands9RaceStart6updateEi+0x44>
  614188:	0087151c 	.word	0x0087151c
  61418c:	000044e4 	.word	0x000044e4
  614190:	00740d84 	.word	0x00740d84
  614194:	00002794 	.word	0x00002794
  614198:	00740d70 	.word	0x00740d70
  61419c:	000047e0 	.word	0x000047e0
  6141a0:	0000124c 	.word	0x0000124c
  6141a4:	00a1cc08 	.word	0x00a1cc08
  6141a8:	0073bc54 	.word	0x0073bc54
  6141ac:	00740c1c 	.word	0x00740c1c
