/* _ZN14ScriptCommands16ScriptPlayRandom6createEP6Script
 * ScriptCommands::ScriptPlayRandom::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 268
 * Address: 0x0060dee4  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 268
 * Status: analysis listing
 */

0060dee4 <_ZN14ScriptCommands16ScriptPlayRandom6createEP6Script>:
  60dee4:	e59f102c 	ldr	r1, [pc, #44]	; 60df18 <_ZN14ScriptCommands16ScriptPlayRandom6createEP6Script+0x34>
  60dee8:	e30126b8 	movw	r2, #5816	; 0x16b8
  60deec:	e92d4070 	push	{r4, r5, r6, lr}
  60def0:	e3a03001 	mov	r3, #1	; 0x1
  60def4:	e1a04000 	mov	r4, r0
  60def8:	e08f1001 	add	r1, pc, r1
  60defc:	e3a0001c 	mov	r0, #28	; 0x1c
  60df00:	ebf5f8e9 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60df04:	e1a01004 	mov	r1, r4
  60df08:	e1a05000 	mov	r5, r0
  60df0c:	eb000046 	bl	60e02c <_ZN14ScriptCommands16ScriptPlayRandomC1EP6Script>
  60df10:	e1a00005 	mov	r0, r5
  60df14:	e8bd8070 	pop	{r4, r5, r6, pc}
  60df18:	007454ec 	.word	0x007454ec
