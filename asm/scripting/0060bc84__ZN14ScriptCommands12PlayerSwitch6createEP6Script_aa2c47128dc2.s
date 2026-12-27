/* _ZN14ScriptCommands12PlayerSwitch6createEP6Script
 * ScriptCommands::PlayerSwitch::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24819
 * Address: 0x0060bc84  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 24819
 * Status: analysis listing
 */

0060bc84 <_ZN14ScriptCommands12PlayerSwitch6createEP6Script>:
  60bc84:	e59f102c 	ldr	r1, [pc, #44]	; 60bcb8 <_ZN14ScriptCommands12PlayerSwitch6createEP6Script+0x34>
  60bc88:	e30124a2 	movw	r2, #5282	; 0x14a2
  60bc8c:	e92d4070 	push	{r4, r5, r6, lr}
  60bc90:	e3a03001 	mov	r3, #1	; 0x1
  60bc94:	e1a04000 	mov	r4, r0
  60bc98:	e08f1001 	add	r1, pc, r1
  60bc9c:	e3a00014 	mov	r0, #20	; 0x14
  60bca0:	ebf60181 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60bca4:	e1a01004 	mov	r1, r4
  60bca8:	e1a05000 	mov	r5, r0
  60bcac:	eb00001b 	bl	60bd20 <_ZN14ScriptCommands12PlayerSwitchC1EP6Script>
  60bcb0:	e1a00005 	mov	r0, r5
  60bcb4:	e8bd8070 	pop	{r4, r5, r6, pc}
  60bcb8:	0074774c 	.word	0x0074774c
