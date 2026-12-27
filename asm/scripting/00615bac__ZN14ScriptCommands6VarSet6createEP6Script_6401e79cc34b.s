/* _ZN14ScriptCommands6VarSet6createEP6Script
 * ScriptCommands::VarSet::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10829
 * Address: 0x00615bac  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 10829
 * Status: analysis listing
 */

00615bac <_ZN14ScriptCommands6VarSet6createEP6Script>:
  615bac:	e59f102c 	ldr	r1, [pc, #44]	; 615be0 <_ZN14ScriptCommands6VarSet6createEP6Script+0x34>
  615bb0:	e3022108 	movw	r2, #8456	; 0x2108
  615bb4:	e92d4070 	push	{r4, r5, r6, lr}
  615bb8:	e3a03001 	mov	r3, #1	; 0x1
  615bbc:	e1a04000 	mov	r4, r0
  615bc0:	e08f1001 	add	r1, pc, r1
  615bc4:	e3a00018 	mov	r0, #24	; 0x18
  615bc8:	ebf5d9b7 	bl	38c2ac <_Z11CustomAllocjPKcii>
  615bcc:	e1a01004 	mov	r1, r4
  615bd0:	e1a05000 	mov	r5, r0
  615bd4:	eb000018 	bl	615c3c <_ZN14ScriptCommands6VarSetC1EP6Script>
  615bd8:	e1a00005 	mov	r0, r5
  615bdc:	e8bd8070 	pop	{r4, r5, r6, pc}
  615be0:	0073d824 	.word	0x0073d824
