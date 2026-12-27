/* _ZN14ScriptCommands11TutorialPop6createEP6Script
 * ScriptCommands::TutorialPop::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9711
 * Address: 0x006151d4  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 9711
 * Status: analysis listing
 */

006151d4 <_ZN14ScriptCommands11TutorialPop6createEP6Script>:
  6151d4:	e59f102c 	ldr	r1, [pc, #44]	; 615208 <_ZN14ScriptCommands11TutorialPop6createEP6Script+0x34>
  6151d8:	e3012fb6 	movw	r2, #8118	; 0x1fb6
  6151dc:	e92d4070 	push	{r4, r5, r6, lr}
  6151e0:	e3a03001 	mov	r3, #1	; 0x1
  6151e4:	e1a04000 	mov	r4, r0
  6151e8:	e08f1001 	add	r1, pc, r1
  6151ec:	e3a00018 	mov	r0, #24	; 0x18
  6151f0:	ebf5dc2d 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6151f4:	e1a01004 	mov	r1, r4
  6151f8:	e1a05000 	mov	r5, r0
  6151fc:	eb000018 	bl	615264 <_ZN14ScriptCommands11TutorialPopC1EP6Script>
  615200:	e1a00005 	mov	r0, r5
  615204:	e8bd8070 	pop	{r4, r5, r6, pc}
  615208:	0073e1fc 	.word	0x0073e1fc
