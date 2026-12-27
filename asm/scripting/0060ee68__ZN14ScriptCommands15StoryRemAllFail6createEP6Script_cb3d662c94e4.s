/* _ZN14ScriptCommands15StoryRemAllFail6createEP6Script
 * ScriptCommands::StoryRemAllFail::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26914
 * Address: 0x0060ee68  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 26914
 * Status: analysis listing
 */

0060ee68 <_ZN14ScriptCommands15StoryRemAllFail6createEP6Script>:
  60ee68:	e59f102c 	ldr	r1, [pc, #44]	; 60ee9c <_ZN14ScriptCommands15StoryRemAllFail6createEP6Script+0x34>
  60ee6c:	e301279f 	movw	r2, #6047	; 0x179f
  60ee70:	e92d4070 	push	{r4, r5, r6, lr}
  60ee74:	e3a03001 	mov	r3, #1	; 0x1
  60ee78:	e1a04000 	mov	r4, r0
  60ee7c:	e08f1001 	add	r1, pc, r1
  60ee80:	e3a00010 	mov	r0, #16	; 0x10
  60ee84:	ebf5f508 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60ee88:	e1a01004 	mov	r1, r4
  60ee8c:	e1a05000 	mov	r5, r0
  60ee90:	eb000014 	bl	60eee8 <_ZN14ScriptCommands15StoryRemAllFailC1EP6Script>
  60ee94:	e1a00005 	mov	r0, r5
  60ee98:	e8bd8070 	pop	{r4, r5, r6, pc}
  60ee9c:	00744568 	.word	0x00744568
