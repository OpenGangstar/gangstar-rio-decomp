/* _ZN14ScriptCommands15SystemCloseMenu6createEP6Script
 * ScriptCommands::SystemCloseMenu::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1515
 * Address: 0x006138d8  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 1515
 * Status: analysis listing
 */

006138d8 <_ZN14ScriptCommands15SystemCloseMenu6createEP6Script>:
  6138d8:	e59f102c 	ldr	r1, [pc, #44]	; 61390c <_ZN14ScriptCommands15SystemCloseMenu6createEP6Script+0x34>
  6138dc:	e3012dd6 	movw	r2, #7638	; 0x1dd6
  6138e0:	e92d4070 	push	{r4, r5, r6, lr}
  6138e4:	e3a03001 	mov	r3, #1	; 0x1
  6138e8:	e1a04000 	mov	r4, r0
  6138ec:	e08f1001 	add	r1, pc, r1
  6138f0:	e3a00014 	mov	r0, #20	; 0x14
  6138f4:	ebf5e26c 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6138f8:	e1a01004 	mov	r1, r4
  6138fc:	e1a05000 	mov	r5, r0
  613900:	eb00001b 	bl	613974 <_ZN14ScriptCommands15SystemCloseMenuC1EP6Script>
  613904:	e1a00005 	mov	r0, r5
  613908:	e8bd8070 	pop	{r4, r5, r6, pc}
  61390c:	0073faf8 	.word	0x0073faf8
