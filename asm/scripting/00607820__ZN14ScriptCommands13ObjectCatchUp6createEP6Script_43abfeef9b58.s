/* _ZN14ScriptCommands13ObjectCatchUp6createEP6Script
 * ScriptCommands::ObjectCatchUp::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4865
 * Address: 0x00607820  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 4865
 * Status: analysis listing
 */

00607820 <_ZN14ScriptCommands13ObjectCatchUp6createEP6Script>:
  607820:	e59f102c 	ldr	r1, [pc, #44]	; 607854 <_ZN14ScriptCommands13ObjectCatchUp6createEP6Script+0x34>
  607824:	e3a02a01 	mov	r2, #4096	; 0x1000
  607828:	e92d4070 	push	{r4, r5, r6, lr}
  60782c:	e3a03001 	mov	r3, #1	; 0x1
  607830:	e1a04000 	mov	r4, r0
  607834:	e08f1001 	add	r1, pc, r1
  607838:	e3a00024 	mov	r0, #36	; 0x24
  60783c:	ebf6129a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  607840:	e1a01004 	mov	r1, r4
  607844:	e1a05000 	mov	r5, r0
  607848:	eb00001f 	bl	6078cc <_ZN14ScriptCommands13ObjectCatchUpC1EP6Script>
  60784c:	e1a00005 	mov	r0, r5
  607850:	e8bd8070 	pop	{r4, r5, r6, pc}
  607854:	0074bbb0 	.word	0x0074bbb0
