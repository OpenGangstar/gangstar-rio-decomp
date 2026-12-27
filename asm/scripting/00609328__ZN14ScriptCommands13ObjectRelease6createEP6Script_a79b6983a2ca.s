/* _ZN14ScriptCommands13ObjectRelease6createEP6Script
 * ScriptCommands::ObjectRelease::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4397
 * Address: 0x00609328  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 4397
 * Status: analysis listing
 */

00609328 <_ZN14ScriptCommands13ObjectRelease6createEP6Script>:
  609328:	e59f102c 	ldr	r1, [pc, #44]	; 60935c <_ZN14ScriptCommands13ObjectRelease6createEP6Script+0x34>
  60932c:	e30121b5 	movw	r2, #4533	; 0x11b5
  609330:	e92d4070 	push	{r4, r5, r6, lr}
  609334:	e3a03001 	mov	r3, #1	; 0x1
  609338:	e1a04000 	mov	r4, r0
  60933c:	e08f1001 	add	r1, pc, r1
  609340:	e3a00014 	mov	r0, #20	; 0x14
  609344:	ebf60bd8 	bl	38c2ac <_Z11CustomAllocjPKcii>
  609348:	e1a01004 	mov	r1, r4
  60934c:	e1a05000 	mov	r5, r0
  609350:	eb00001b 	bl	6093c4 <_ZN14ScriptCommands13ObjectReleaseC1EP6Script>
  609354:	e1a00005 	mov	r0, r5
  609358:	e8bd8070 	pop	{r4, r5, r6, pc}
  60935c:	0074a0a8 	.word	0x0074a0a8
