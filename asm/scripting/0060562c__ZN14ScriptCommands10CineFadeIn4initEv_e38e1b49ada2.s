/* _ZN14ScriptCommands10CineFadeIn4initEv
 * ScriptCommands::CineFadeIn::init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3008
 * Address: 0x0060562c  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 3008
 * Status: analysis listing
 */

0060562c <_ZN14ScriptCommands10CineFadeIn4initEv>:
  60562c:	e59f3048 	ldr	r3, [pc, #72]	; 60567c <_ZN14ScriptCommands10CineFadeIn4initEv+0x50>
  605630:	e92d4010 	push	{r4, lr}
  605634:	e79f3003 	ldr	r3, [pc, r3]
  605638:	e5d33000 	ldrb	r3, [r3]
  60563c:	e3530000 	cmp	r3, #0	; 0x0
  605640:	0a000002 	beq	605650 <_ZN14ScriptCommands10CineFadeIn4initEv+0x24>
  605644:	e59f0034 	ldr	r0, [pc, #52]	; 605680 <_ZN14ScriptCommands10CineFadeIn4initEv+0x54>
  605648:	e08f0000 	add	r0, pc, r0
  60564c:	eb0bfe2d 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  605650:	e59f202c 	ldr	r2, [pc, #44]	; 605684 <_ZN14ScriptCommands10CineFadeIn4initEv+0x58>
  605654:	e30f3c19 	movw	r3, #64537	; 0xfc19
  605658:	e34f3fff 	movt	r3, #65535	; 0xffff
  60565c:	e79f2002 	ldr	r2, [pc, r2]
  605660:	e5823000 	str	r3, [r2]
  605664:	e59f201c 	ldr	r2, [pc, #28]	; 605688 <_ZN14ScriptCommands10CineFadeIn4initEv+0x5c>
  605668:	e79f2002 	ldr	r2, [pc, r2]
  60566c:	e5823000 	str	r3, [r2]
  605670:	ebf96e09 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  605674:	e8bd4010 	pop	{r4, lr}
  605678:	eaf9719f 	b	461cfc <_ZN12StoryManager20missionResumeFadeOutEv>
  60567c:	00884354 	.word	0x00884354
  605680:	0074e9e4 	.word	0x0074e9e4
  605684:	00880bfc 	.word	0x00880bfc
  605688:	008813e0 	.word	0x008813e0
