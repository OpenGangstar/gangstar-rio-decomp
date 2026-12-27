/* _ZN14ScriptCommands6VarInc6createEP6Script
 * ScriptCommands::VarInc::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26428
 * Address: 0x00615aa0  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 26428
 * Status: analysis listing
 */

00615aa0 <_ZN14ScriptCommands6VarInc6createEP6Script>:
  615aa0:	e59f102c 	ldr	r1, [pc, #44]	; 615ad4 <_ZN14ScriptCommands6VarInc6createEP6Script+0x34>
  615aa4:	e30220fb 	movw	r2, #8443	; 0x20fb
  615aa8:	e92d4070 	push	{r4, r5, r6, lr}
  615aac:	e3a03001 	mov	r3, #1	; 0x1
  615ab0:	e1a04000 	mov	r4, r0
  615ab4:	e08f1001 	add	r1, pc, r1
  615ab8:	e3a00018 	mov	r0, #24	; 0x18
  615abc:	ebf5d9fa 	bl	38c2ac <_Z11CustomAllocjPKcii>
  615ac0:	e1a01004 	mov	r1, r4
  615ac4:	e1a05000 	mov	r5, r0
  615ac8:	eb000018 	bl	615b30 <_ZN14ScriptCommands6VarIncC1EP6Script>
  615acc:	e1a00005 	mov	r0, r5
  615ad0:	e8bd8070 	pop	{r4, r5, r6, pc}
  615ad4:	0073d930 	.word	0x0073d930
