/* _ZN14ScriptCommands20StoryWaitWantedLevel6updateEi
 * ScriptCommands::StoryWaitWantedLevel::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12003
 * Address: 0x0060eb84  Size: 0x9c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 12003
 * Status: analysis listing
 */

0060eb84 <_ZN14ScriptCommands20StoryWaitWantedLevel6updateEi>:
  60eb84:	e59f3088 	ldr	r3, [pc, #136]	; 60ec14 <_ZN14ScriptCommands20StoryWaitWantedLevel6updateEi+0x90>
  60eb88:	e92d4010 	push	{r4, lr}
  60eb8c:	e79f3003 	ldr	r3, [pc, r3]
  60eb90:	e1a04000 	mov	r4, r0
  60eb94:	e5d33000 	ldrb	r3, [r3]
  60eb98:	e3530000 	cmp	r3, #0	; 0x0
  60eb9c:	1a000016 	bne	60ebfc <_ZN14ScriptCommands20StoryWaitWantedLevel6updateEi+0x78>
  60eba0:	e59f3070 	ldr	r3, [pc, #112]	; 60ec18 <_ZN14ScriptCommands20StoryWaitWantedLevel6updateEi+0x94>
  60eba4:	e79f3003 	ldr	r3, [pc, r3]
  60eba8:	e5d33000 	ldrb	r3, [r3]
  60ebac:	e3530000 	cmp	r3, #0	; 0x0
  60ebb0:	13a00000 	movne	r0, #0	; 0x0
  60ebb4:	18bd8010 	popne	{r4, pc}
  60ebb8:	e5d43010 	ldrb	r3, [r4, #16]
  60ebbc:	e3530000 	cmp	r3, #0	; 0x0
  60ebc0:	1a000006 	bne	60ebe0 <_ZN14ScriptCommands20StoryWaitWantedLevel6updateEi+0x5c>
  60ebc4:	ebf608e6 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  60ebc8:	e5943014 	ldr	r3, [r4, #20]
  60ebcc:	e5900004 	ldr	r0, [r0, #4]
  60ebd0:	e1530000 	cmp	r3, r0
  60ebd4:	b3a00000 	movlt	r0, #0	; 0x0
  60ebd8:	a3a00001 	movge	r0, #1	; 0x1
  60ebdc:	e8bd8010 	pop	{r4, pc}
  60ebe0:	ebf608df 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  60ebe4:	e5943014 	ldr	r3, [r4, #20]
  60ebe8:	e5900004 	ldr	r0, [r0, #4]
  60ebec:	e1530000 	cmp	r3, r0
  60ebf0:	c3a00000 	movgt	r0, #0	; 0x0
  60ebf4:	d3a00001 	movle	r0, #1	; 0x1
  60ebf8:	e8bd8010 	pop	{r4, pc}
  60ebfc:	e1a01000 	mov	r1, r0
  60ec00:	e5902014 	ldr	r2, [r0, #20]
  60ec04:	e59f0010 	ldr	r0, [pc, #16]	; 60ec1c <_ZN14ScriptCommands20StoryWaitWantedLevel6updateEi+0x98>
  60ec08:	e08f0000 	add	r0, pc, r0
  60ec0c:	eb0bd8bd 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  60ec10:	eaffffe2 	b	60eba0 <_ZN14ScriptCommands20StoryWaitWantedLevel6updateEi+0x1c>
  60ec14:	0087adfc 	.word	0x0087adfc
  60ec18:	00878040 	.word	0x00878040
  60ec1c:	00745cac 	.word	0x00745cac
