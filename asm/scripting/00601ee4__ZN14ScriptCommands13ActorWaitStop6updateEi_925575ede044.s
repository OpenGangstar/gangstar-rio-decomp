/* _ZN14ScriptCommands13ActorWaitStop6updateEi
 * ScriptCommands::ActorWaitStop::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26630
 * Address: 0x00601ee4  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 26630
 * Status: analysis listing
 */

00601ee4 <_ZN14ScriptCommands13ActorWaitStop6updateEi>:
  601ee4:	e5d02014 	ldrb	r2, [r0, #20]
  601ee8:	e5903004 	ldr	r3, [r0, #4]
  601eec:	e3520000 	cmp	r2, #0	; 0x0
  601ef0:	e5933018 	ldr	r3, [r3, #24]
  601ef4:	0a000003 	beq	601f08 <_ZN14ScriptCommands13ActorWaitStop6updateEi+0x24>
  601ef8:	e3a03000 	mov	r3, #0	; 0x0
  601efc:	e5c03014 	strb	r3, [r0, #20]
  601f00:	e1a00003 	mov	r0, r3
  601f04:	e12fff1e 	bx	lr
  601f08:	e1a00003 	mov	r0, r3
  601f0c:	ea00000d 	b	601f48 <_ZN14ScriptCommands13ActorWaitStop9isStoppedEP9Character>
