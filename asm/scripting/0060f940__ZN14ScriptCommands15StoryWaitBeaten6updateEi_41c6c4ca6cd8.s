/* _ZN14ScriptCommands15StoryWaitBeaten6updateEi
 * ScriptCommands::StoryWaitBeaten::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35147
 * Address: 0x0060f940  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 35147
 * Status: analysis listing
 */

0060f940 <_ZN14ScriptCommands15StoryWaitBeaten6updateEi>:
  60f940:	e59f3058 	ldr	r3, [pc, #88]	; 60f9a0 <_ZN14ScriptCommands15StoryWaitBeaten6updateEi+0x60>
  60f944:	e92d4070 	push	{r4, r5, r6, lr}
  60f948:	e79f3003 	ldr	r3, [pc, r3]
  60f94c:	e1a04000 	mov	r4, r0
  60f950:	e5d33000 	ldrb	r3, [r3]
  60f954:	e3530000 	cmp	r3, #0	; 0x0
  60f958:	0a000003 	beq	60f96c <_ZN14ScriptCommands15StoryWaitBeaten6updateEi+0x2c>
  60f95c:	e1a01000 	mov	r1, r0
  60f960:	e59f003c 	ldr	r0, [pc, #60]	; 60f9a4 <_ZN14ScriptCommands15StoryWaitBeaten6updateEi+0x64>
  60f964:	e08f0000 	add	r0, pc, r0
  60f968:	eb0bd566 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  60f96c:	ebf9454a 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  60f970:	e2844024 	add	r4, r4, #36	; 0x24
  60f974:	e3a02000 	mov	r2, #0	; 0x0
  60f978:	e3a03001 	mov	r3, #1	; 0x1
  60f97c:	e1a01004 	mov	r1, r4
  60f980:	e1a05000 	mov	r5, r0
  60f984:	ebf949b7 	bl	462068 <_ZN12StoryManager13updateHitListERSt6vectorIP11LevelObject13GameAllocatorIS2_EEbb>
  60f988:	e1a00005 	mov	r0, r5
  60f98c:	e1a01004 	mov	r1, r4
  60f990:	ebf94a69 	bl	46233c <_ZNK12StoryManager16getNumHitTargetsERSt6vectorIP11LevelObject13GameAllocatorIS2_EE>
  60f994:	e2700001 	rsbs	r0, r0, #1	; 0x1
  60f998:	33a00000 	movcc	r0, #0	; 0x0
  60f99c:	e8bd8070 	pop	{r4, r5, r6, pc}
  60f9a0:	0087a040 	.word	0x0087a040
  60f9a4:	0074504c 	.word	0x0074504c
