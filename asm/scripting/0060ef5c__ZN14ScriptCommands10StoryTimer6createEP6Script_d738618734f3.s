/* _ZN14ScriptCommands10StoryTimer6createEP6Script
 * ScriptCommands::StoryTimer::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7859
 * Address: 0x0060ef5c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 7859
 * Status: analysis listing
 */

0060ef5c <_ZN14ScriptCommands10StoryTimer6createEP6Script>:
  60ef5c:	e59f102c 	ldr	r1, [pc, #44]	; 60ef90 <_ZN14ScriptCommands10StoryTimer6createEP6Script+0x34>
  60ef60:	e30127ac 	movw	r2, #6060	; 0x17ac
  60ef64:	e92d4070 	push	{r4, r5, r6, lr}
  60ef68:	e3a03001 	mov	r3, #1	; 0x1
  60ef6c:	e1a04000 	mov	r4, r0
  60ef70:	e08f1001 	add	r1, pc, r1
  60ef74:	e3a0001c 	mov	r0, #28	; 0x1c
  60ef78:	ebf5f4cb 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60ef7c:	e1a01004 	mov	r1, r4
  60ef80:	e1a05000 	mov	r5, r0
  60ef84:	eb000018 	bl	60efec <_ZN14ScriptCommands10StoryTimerC1EP6Script>
  60ef88:	e1a00005 	mov	r0, r5
  60ef8c:	e8bd8070 	pop	{r4, r5, r6, pc}
  60ef90:	00744474 	.word	0x00744474
