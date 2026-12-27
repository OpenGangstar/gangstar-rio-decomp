/* _ZN6Player18triggerInteractionEv
 * Player::triggerInteraction()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7309
 * Address: 0x004b70fc  Size: 0x98
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 7309
 * Status: analysis listing
 */

004b70fc <_ZN6Player18triggerInteractionEv>:
  4b70fc:	e92d4030 	push	{r4, r5, lr}
  4b7100:	e5903cd0 	ldr	r3, [r0, #3280]
  4b7104:	e24dd014 	sub	sp, sp, #20	; 0x14
  4b7108:	e1a04000 	mov	r4, r0
  4b710c:	e5933004 	ldr	r3, [r3, #4]
  4b7110:	e3530000 	cmp	r3, #0	; 0x0
  4b7114:	ba00001b 	blt	4b7188 <_ZN6Player18triggerInteractionEv+0x8c>
  4b7118:	ebfb66c0 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  4b711c:	e5943cd0 	ldr	r3, [r4, #3280]
  4b7120:	e3a02000 	mov	r2, #0	; 0x0
  4b7124:	e5931004 	ldr	r1, [r3, #4]
  4b7128:	eb027d74 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  4b712c:	e1a05000 	mov	r5, r0
  4b7130:	ebff3155 	bl	48368c <_ZN6Script3runEv>
  4b7134:	e3a01000 	mov	r1, #0	; 0x0
  4b7138:	e1a00005 	mov	r0, r5
  4b713c:	ebff303c 	bl	483234 <_ZN6Script6updateEi>
  4b7140:	ebfb4e6c 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b7144:	ebfdadb3 	bl	422818 <_ZN11CHudManager18notNearInteractionEv>
  4b7148:	e5943cd0 	ldr	r3, [r4, #3280]
  4b714c:	e3e01000 	mvn	r1, #0	; 0x0
  4b7150:	e5930000 	ldr	r0, [r3]
  4b7154:	ebfc5129 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  4b7158:	eeff7a00 	fconsts	s15, #240
  4b715c:	e5941cd0 	ldr	r1, [r4, #3280]
  4b7160:	e3e0c000 	mvn	ip, #0	; 0x0
  4b7164:	e59f0024 	ldr	r0, [pc, #36]	; 4b7190 <_ZN6Player18triggerInteractionEv+0x94>
  4b7168:	e1a0200c 	mov	r2, ip
  4b716c:	e1a0300c 	mov	r3, ip
  4b7170:	e5911000 	ldr	r1, [r1]
  4b7174:	e79f0000 	ldr	r0, [pc, r0]
  4b7178:	e58dc000 	str	ip, [sp]
  4b717c:	e58dc004 	str	ip, [sp, #4]
  4b7180:	edcd7a02 	fsts	s15, [sp, #8]
  4b7184:	eb049eb5 	bl	5dec60 <_ZN17GameObjectManager14SetInteractionEP11LevelObjectiiiif>
  4b7188:	e28dd014 	add	sp, sp, #20	; 0x14
  4b718c:	e8bd8030 	pop	{r4, r5, pc}
  4b7190:	009d1930 	.word	0x009d1930
