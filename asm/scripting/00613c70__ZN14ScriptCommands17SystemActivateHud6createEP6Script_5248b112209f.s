/* _ZN14ScriptCommands17SystemActivateHud6createEP6Script
 * ScriptCommands::SystemActivateHud::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1717
 * Address: 0x00613c70  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 1717
 * Status: analysis listing
 */

00613c70 <_ZN14ScriptCommands17SystemActivateHud6createEP6Script>:
  613c70:	e59f102c 	ldr	r1, [pc, #44]	; 613ca4 <_ZN14ScriptCommands17SystemActivateHud6createEP6Script+0x34>
  613c74:	e3012e12 	movw	r2, #7698	; 0x1e12
  613c78:	e92d4070 	push	{r4, r5, r6, lr}
  613c7c:	e3a03001 	mov	r3, #1	; 0x1
  613c80:	e1a04000 	mov	r4, r0
  613c84:	e08f1001 	add	r1, pc, r1
  613c88:	e3a00014 	mov	r0, #20	; 0x14
  613c8c:	ebf5e186 	bl	38c2ac <_Z11CustomAllocjPKcii>
  613c90:	e1a01004 	mov	r1, r4
  613c94:	e1a05000 	mov	r5, r0
  613c98:	eb000017 	bl	613cfc <_ZN14ScriptCommands17SystemActivateHudC1EP6Script>
  613c9c:	e1a00005 	mov	r0, r5
  613ca0:	e8bd8070 	pop	{r4, r5, r6, pc}
  613ca4:	0073f760 	.word	0x0073f760
