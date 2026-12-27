/* _ZN14ScriptCommands13ItemRemoveAll6createEP6Script
 * ScriptCommands::ItemRemoveAll::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20349
 * Address: 0x00606afc  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 20349
 * Status: analysis listing
 */

00606afc <_ZN14ScriptCommands13ItemRemoveAll6createEP6Script>:
  606afc:	e59f102c 	ldr	r1, [pc, #44]	; 606b30 <_ZN14ScriptCommands13ItemRemoveAll6createEP6Script+0x34>
  606b00:	e3002f07 	movw	r2, #3847	; 0xf07
  606b04:	e92d4070 	push	{r4, r5, r6, lr}
  606b08:	e3a03001 	mov	r3, #1	; 0x1
  606b0c:	e1a04000 	mov	r4, r0
  606b10:	e08f1001 	add	r1, pc, r1
  606b14:	e3a00010 	mov	r0, #16	; 0x10
  606b18:	ebf615e3 	bl	38c2ac <_Z11CustomAllocjPKcii>
  606b1c:	e1a01004 	mov	r1, r4
  606b20:	e1a05000 	mov	r5, r0
  606b24:	eb000014 	bl	606b7c <_ZN14ScriptCommands13ItemRemoveAllC1EP6Script>
  606b28:	e1a00005 	mov	r0, r5
  606b2c:	e8bd8070 	pop	{r4, r5, r6, pc}
  606b30:	0074c8d4 	.word	0x0074c8d4
