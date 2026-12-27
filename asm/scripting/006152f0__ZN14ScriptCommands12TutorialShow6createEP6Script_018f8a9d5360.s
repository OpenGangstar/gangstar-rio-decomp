/* _ZN14ScriptCommands12TutorialShow6createEP6Script
 * ScriptCommands::TutorialShow::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25856
 * Address: 0x006152f0  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 25856
 * Status: analysis listing
 */

006152f0 <_ZN14ScriptCommands12TutorialShow6createEP6Script>:
  6152f0:	e59f102c 	ldr	r1, [pc, #44]	; 615324 <_ZN14ScriptCommands12TutorialShow6createEP6Script+0x34>
  6152f4:	e3012fc8 	movw	r2, #8136	; 0x1fc8
  6152f8:	e92d4070 	push	{r4, r5, r6, lr}
  6152fc:	e3a03001 	mov	r3, #1	; 0x1
  615300:	e1a04000 	mov	r4, r0
  615304:	e08f1001 	add	r1, pc, r1
  615308:	e3a00018 	mov	r0, #24	; 0x18
  61530c:	ebf5dbe6 	bl	38c2ac <_Z11CustomAllocjPKcii>
  615310:	e1a01004 	mov	r1, r4
  615314:	e1a05000 	mov	r5, r0
  615318:	eb000018 	bl	615380 <_ZN14ScriptCommands12TutorialShowC1EP6Script>
  61531c:	e1a00005 	mov	r0, r5
  615320:	e8bd8070 	pop	{r4, r5, r6, pc}
  615324:	0073e0e0 	.word	0x0073e0e0
