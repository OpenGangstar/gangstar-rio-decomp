/* _ZN14ScriptCommands13BehaviorDebug5setupEv
 * ScriptCommands::BehaviorDebug::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13116
 * Address: 0x00615eb4  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 13116
 * Status: analysis listing
 */

00615eb4 <_ZN14ScriptCommands13BehaviorDebug5setupEv>:
  615eb4:	e5903014 	ldr	r3, [r0, #20]
  615eb8:	e3530001 	cmp	r3, #1	; 0x1
  615ebc:	0a000009 	beq	615ee8 <_ZN14ScriptCommands13BehaviorDebug5setupEv+0x34>
  615ec0:	e3530002 	cmp	r3, #2	; 0x2
  615ec4:	0a000004 	beq	615edc <_ZN14ScriptCommands13BehaviorDebug5setupEv+0x28>
  615ec8:	e3530000 	cmp	r3, #0	; 0x0
  615ecc:	112fff1e 	bxne	lr
  615ed0:	e59f001c 	ldr	r0, [pc, #28]	; 615ef4 <_ZN14ScriptCommands13BehaviorDebug5setupEv+0x40>
  615ed4:	e08f0000 	add	r0, pc, r0
  615ed8:	eaf56a3a 	b	3707c8 <_ZN3glf11GlobalsBaseD1Ev-0xd80>
  615edc:	e59f0014 	ldr	r0, [pc, #20]	; 615ef8 <_ZN14ScriptCommands13BehaviorDebug5setupEv+0x44>
  615ee0:	e08f0000 	add	r0, pc, r0
  615ee4:	eaf56a37 	b	3707c8 <_ZN3glf11GlobalsBaseD1Ev-0xd80>
  615ee8:	e59f000c 	ldr	r0, [pc, #12]	; 615efc <_ZN14ScriptCommands13BehaviorDebug5setupEv+0x48>
  615eec:	e08f0000 	add	r0, pc, r0
  615ef0:	eaf56a34 	b	3707c8 <_ZN3glf11GlobalsBaseD1Ev-0xd80>
  615ef4:	0073f024 	.word	0x0073f024
  615ef8:	0073f044 	.word	0x0073f044
  615efc:	0073f020 	.word	0x0073f020
