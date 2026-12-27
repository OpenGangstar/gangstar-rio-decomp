/* _ZN14ScriptCommands12SystemRandom5setupEv
 * ScriptCommands::SystemRandom::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31316
 * Address: 0x00612ad4  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 31316
 * Status: analysis listing
 */

00612ad4 <_ZN14ScriptCommands12SystemRandom5setupEv>:
  612ad4:	e92d4070 	push	{r4, r5, r6, lr}
  612ad8:	e1a04000 	mov	r4, r0
  612adc:	ebf57a81 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  612ae0:	e5945014 	ldr	r5, [r4, #20]
  612ae4:	e5943004 	ldr	r3, [r4, #4]
  612ae8:	e5941010 	ldr	r1, [r4, #16]
  612aec:	e5946018 	ldr	r6, [r4, #24]
  612af0:	e0651001 	rsb	r1, r5, r1
  612af4:	e5934018 	ldr	r4, [r3, #24]
  612af8:	ebf5bac3 	bl	38160c <__aeabi_idivmod>
  612afc:	e1a00004 	mov	r0, r4
  612b00:	e5943000 	ldr	r3, [r4]
  612b04:	e0812005 	add	r2, r1, r5
  612b08:	e1a01006 	mov	r1, r6
  612b0c:	e1a0e00f 	mov	lr, pc
  612b10:	e593f028 	ldr	pc, [r3, #40]
  612b14:	e8bd8070 	pop	{r4, r5, r6, pc}
