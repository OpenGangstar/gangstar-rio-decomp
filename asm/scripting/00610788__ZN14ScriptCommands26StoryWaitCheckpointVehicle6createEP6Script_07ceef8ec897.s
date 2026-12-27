/* _ZN14ScriptCommands26StoryWaitCheckpointVehicle6createEP6Script
 * ScriptCommands::StoryWaitCheckpointVehicle::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1322
 * Address: 0x00610788  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 1322
 * Status: analysis listing
 */

00610788 <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6createEP6Script>:
  610788:	e59f102c 	ldr	r1, [pc, #44]	; 6107bc <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6createEP6Script+0x34>
  61078c:	e30129db 	movw	r2, #6619	; 0x19db
  610790:	e92d4070 	push	{r4, r5, r6, lr}
  610794:	e3a03001 	mov	r3, #1	; 0x1
  610798:	e1a04000 	mov	r4, r0
  61079c:	e08f1001 	add	r1, pc, r1
  6107a0:	e3a00024 	mov	r0, #36	; 0x24
  6107a4:	ebf5eec0 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6107a8:	e1a01004 	mov	r1, r4
  6107ac:	e1a05000 	mov	r5, r0
  6107b0:	eb00001f 	bl	610834 <_ZN14ScriptCommands26StoryWaitCheckpointVehicleC1EP6Script>
  6107b4:	e1a00005 	mov	r0, r5
  6107b8:	e8bd8070 	pop	{r4, r5, r6, pc}
  6107bc:	00742c48 	.word	0x00742c48
