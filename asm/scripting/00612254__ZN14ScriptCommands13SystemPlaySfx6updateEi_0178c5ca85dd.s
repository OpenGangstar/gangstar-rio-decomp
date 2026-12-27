/* _ZN14ScriptCommands13SystemPlaySfx6updateEi
 * ScriptCommands::SystemPlaySfx::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 854
 * Address: 0x00612254  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 854
 * Status: analysis listing
 */

00612254 <_ZN14ScriptCommands13SystemPlaySfx6updateEi>:
  612254:	e92d4030 	push	{r4, r5, lr}
  612258:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  61225c:	e1a05000 	mov	r5, r0
  612260:	ebf5fab2 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  612264:	e3a03000 	mov	r3, #0	; 0x0
  612268:	e1a0400d 	mov	r4, sp
  61226c:	e5952010 	ldr	r2, [r5, #16]
  612270:	e1a01000 	mov	r1, r0
  612274:	e1a0000d 	mov	r0, sp
  612278:	eb0016ea 	bl	617e28 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x278>
  61227c:	e1a0000d 	mov	r0, sp
  612280:	eb0c195c 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  612284:	e3a00001 	mov	r0, #1	; 0x1
  612288:	e28dd02c 	add	sp, sp, #44	; 0x2c
  61228c:	e8bd8030 	pop	{r4, r5, pc}
