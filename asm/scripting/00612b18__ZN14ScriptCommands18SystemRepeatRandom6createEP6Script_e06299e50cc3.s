/* _ZN14ScriptCommands18SystemRepeatRandom6createEP6Script
 * ScriptCommands::SystemRepeatRandom::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30970
 * Address: 0x00612b18  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 30970
 * Status: analysis listing
 */

00612b18 <_ZN14ScriptCommands18SystemRepeatRandom6createEP6Script>:
  612b18:	e59f102c 	ldr	r1, [pc, #44]	; 612b4c <_ZN14ScriptCommands18SystemRepeatRandom6createEP6Script+0x34>
  612b1c:	e3012c89 	movw	r2, #7305	; 0x1c89
  612b20:	e92d4070 	push	{r4, r5, r6, lr}
  612b24:	e3a03001 	mov	r3, #1	; 0x1
  612b28:	e1a04000 	mov	r4, r0
  612b2c:	e08f1001 	add	r1, pc, r1
  612b30:	e3a00020 	mov	r0, #32	; 0x20
  612b34:	ebf5e5dc 	bl	38c2ac <_Z11CustomAllocjPKcii>
  612b38:	e1a01004 	mov	r1, r4
  612b3c:	e1a05000 	mov	r5, r0
  612b40:	eb000019 	bl	612bac <_ZN14ScriptCommands18SystemRepeatRandomC1EP6Script>
  612b44:	e1a00005 	mov	r0, r5
  612b48:	e8bd8070 	pop	{r4, r5, r6, pc}
  612b4c:	007408b8 	.word	0x007408b8
