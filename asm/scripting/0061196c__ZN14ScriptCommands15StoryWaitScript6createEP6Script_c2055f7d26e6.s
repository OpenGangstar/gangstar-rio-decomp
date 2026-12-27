/* _ZN14ScriptCommands15StoryWaitScript6createEP6Script
 * ScriptCommands::StoryWaitScript::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31061
 * Address: 0x0061196c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 31061
 * Status: analysis listing
 */

0061196c <_ZN14ScriptCommands15StoryWaitScript6createEP6Script>:
  61196c:	e59f102c 	ldr	r1, [pc, #44]	; 6119a0 <_ZN14ScriptCommands15StoryWaitScript6createEP6Script+0x34>
  611970:	e3012b64 	movw	r2, #7012	; 0x1b64
  611974:	e92d4070 	push	{r4, r5, r6, lr}
  611978:	e3a03001 	mov	r3, #1	; 0x1
  61197c:	e1a04000 	mov	r4, r0
  611980:	e08f1001 	add	r1, pc, r1
  611984:	e3a00018 	mov	r0, #24	; 0x18
  611988:	ebf5ea47 	bl	38c2ac <_Z11CustomAllocjPKcii>
  61198c:	e1a01004 	mov	r1, r4
  611990:	e1a05000 	mov	r5, r0
  611994:	eb000017 	bl	6119f8 <_ZN14ScriptCommands15StoryWaitScriptC1EP6Script>
  611998:	e1a00005 	mov	r0, r5
  61199c:	e8bd8070 	pop	{r4, r5, r6, pc}
  6119a0:	00741a64 	.word	0x00741a64
