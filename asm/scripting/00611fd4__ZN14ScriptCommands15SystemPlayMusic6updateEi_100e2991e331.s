/* _ZN14ScriptCommands15SystemPlayMusic6updateEi
 * ScriptCommands::SystemPlayMusic::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3673
 * Address: 0x00611fd4  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 3673
 * Status: analysis listing
 */

00611fd4 <_ZN14ScriptCommands15SystemPlayMusic6updateEi>:
  611fd4:	e92d4030 	push	{r4, r5, lr}
  611fd8:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  611fdc:	e1a05000 	mov	r5, r0
  611fe0:	ebf5fb52 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  611fe4:	e1a0400d 	mov	r4, sp
  611fe8:	e5953010 	ldr	r3, [r5, #16]
  611fec:	e5952014 	ldr	r2, [r5, #20]
  611ff0:	e3530001 	cmp	r3, #1	; 0x1
  611ff4:	13a03000 	movne	r3, #0	; 0x0
  611ff8:	03a03001 	moveq	r3, #1	; 0x1
  611ffc:	e1a01000 	mov	r1, r0
  612000:	e1a0000d 	mov	r0, sp
  612004:	eb001787 	bl	617e28 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x278>
  612008:	e1a0000d 	mov	r0, sp
  61200c:	eb0c19f9 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  612010:	e3a00001 	mov	r0, #1	; 0x1
  612014:	e28dd02c 	add	sp, sp, #44	; 0x2c
  612018:	e8bd8030 	pop	{r4, r5, pc}
