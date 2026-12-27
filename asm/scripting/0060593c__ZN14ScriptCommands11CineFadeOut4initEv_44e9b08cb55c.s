/* _ZN14ScriptCommands11CineFadeOut4initEv
 * ScriptCommands::CineFadeOut::init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6961
 * Address: 0x0060593c  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 6961
 * Status: analysis listing
 */

0060593c <_ZN14ScriptCommands11CineFadeOut4initEv>:
  60593c:	e59f304c 	ldr	r3, [pc, #76]	; 605990 <_ZN14ScriptCommands11CineFadeOut4initEv+0x54>
  605940:	e92d4010 	push	{r4, lr}
  605944:	e79f3003 	ldr	r3, [pc, r3]
  605948:	e5d33000 	ldrb	r3, [r3]
  60594c:	e3530000 	cmp	r3, #0	; 0x0
  605950:	0a000002 	beq	605960 <_ZN14ScriptCommands11CineFadeOut4initEv+0x24>
  605954:	e59f0038 	ldr	r0, [pc, #56]	; 605994 <_ZN14ScriptCommands11CineFadeOut4initEv+0x58>
  605958:	e08f0000 	add	r0, pc, r0
  60595c:	eb0bfd69 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  605960:	e59f2030 	ldr	r2, [pc, #48]	; 605998 <_ZN14ScriptCommands11CineFadeOut4initEv+0x5c>
  605964:	e3a010ff 	mov	r1, #255	; 0xff
  605968:	e30f3c19 	movw	r3, #64537	; 0xfc19
  60596c:	e79f2002 	ldr	r2, [pc, r2]
  605970:	e34f3fff 	movt	r3, #65535	; 0xffff
  605974:	e5821000 	str	r1, [r2]
  605978:	e59f201c 	ldr	r2, [pc, #28]	; 60599c <_ZN14ScriptCommands11CineFadeOut4initEv+0x60>
  60597c:	e79f2002 	ldr	r2, [pc, r2]
  605980:	e5823000 	str	r3, [r2]
  605984:	ebf96d44 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  605988:	e8bd4010 	pop	{r4, lr}
  60598c:	eaf970d6 	b	461cec <_ZN12StoryManager18missionSkipFadeOutEv>
  605990:	00884044 	.word	0x00884044
  605994:	0074e760 	.word	0x0074e760
  605998:	008810dc 	.word	0x008810dc
  60599c:	008808dc 	.word	0x008808dc
