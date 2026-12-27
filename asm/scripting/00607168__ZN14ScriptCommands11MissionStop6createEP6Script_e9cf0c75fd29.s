/* _ZN14ScriptCommands11MissionStop6createEP6Script
 * ScriptCommands::MissionStop::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3785
 * Address: 0x00607168  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 3785
 * Status: analysis listing
 */

00607168 <_ZN14ScriptCommands11MissionStop6createEP6Script>:
  607168:	e59f102c 	ldr	r1, [pc, #44]	; 60719c <_ZN14ScriptCommands11MissionStop6createEP6Script+0x34>
  60716c:	e3002f8e 	movw	r2, #3982	; 0xf8e
  607170:	e92d4070 	push	{r4, r5, r6, lr}
  607174:	e3a03001 	mov	r3, #1	; 0x1
  607178:	e1a04000 	mov	r4, r0
  60717c:	e08f1001 	add	r1, pc, r1
  607180:	e3a00014 	mov	r0, #20	; 0x14
  607184:	ebf61448 	bl	38c2ac <_Z11CustomAllocjPKcii>
  607188:	e1a01004 	mov	r1, r4
  60718c:	e1a05000 	mov	r5, r0
  607190:	eb000017 	bl	6071f4 <_ZN14ScriptCommands11MissionStopC1EP6Script>
  607194:	e1a00005 	mov	r0, r5
  607198:	e8bd8070 	pop	{r4, r5, r6, pc}
  60719c:	0074c268 	.word	0x0074c268
