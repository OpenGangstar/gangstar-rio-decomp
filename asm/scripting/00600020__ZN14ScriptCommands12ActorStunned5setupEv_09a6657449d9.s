/* _ZN14ScriptCommands12ActorStunned5setupEv
 * ScriptCommands::ActorStunned::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12534
 * Address: 0x00600020  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 12534
 * Status: analysis listing
 */

00600020 <_ZN14ScriptCommands12ActorStunned5setupEv>:
  600020:	e59f1054 	ldr	r1, [pc, #84]	; 60007c <_ZN14ScriptCommands12ActorStunned5setupEv+0x5c>
  600024:	e3073abc 	movw	r3, #31420	; 0x7abc
  600028:	e92d4070 	push	{r4, r5, r6, lr}
  60002c:	e79f1001 	ldr	r1, [pc, r1]
  600030:	e3403001 	movt	r3, #1	; 0x1
  600034:	e5902004 	ldr	r2, [r0, #4]
  600038:	e5911000 	ldr	r1, [r1]
  60003c:	e1a04000 	mov	r4, r0
  600040:	e5922018 	ldr	r2, [r2, #24]
  600044:	e7913003 	ldr	r3, [r1, r3]
  600048:	e59258e4 	ldr	r5, [r2, #2276]
  60004c:	e593301c 	ldr	r3, [r3, #28]
  600050:	e1a00003 	mov	r0, r3
  600054:	e5933000 	ldr	r3, [r3]
  600058:	e1a0e00f 	mov	lr, pc
  60005c:	e593f010 	ldr	pc, [r3, #16]
  600060:	e2853e7d 	add	r3, r5, #2000	; 0x7d0
  600064:	e1500003 	cmp	r0, r3
  600068:	23a02000 	movcs	r2, #0	; 0x0
  60006c:	25943004 	ldrcs	r3, [r4, #4]
  600070:	25933018 	ldrcs	r3, [r3, #24]
  600074:	258328e4 	strcs	r2, [r3, #2276]
  600078:	e8bd8070 	pop	{r4, r5, r6, pc}
  60007c:	00889c58 	.word	0x00889c58
