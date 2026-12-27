/* _ZN14ScriptCommands16ActorStopDriving6createEP6Script
 * ScriptCommands::ActorStopDriving::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26550
 * Address: 0x005fbe64  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 26550
 * Status: analysis listing
 */

005fbe64 <_ZN14ScriptCommands16ActorStopDriving6createEP6Script>:
  5fbe64:	e59f1048 	ldr	r1, [pc, #72]	; 5fbeb4 <_ZN14ScriptCommands16ActorStopDriving6createEP6Script+0x50>
  5fbe68:	e300228a 	movw	r2, #650	; 0x28a
  5fbe6c:	e92d4070 	push	{r4, r5, r6, lr}
  5fbe70:	e08f1001 	add	r1, pc, r1
  5fbe74:	e1a05000 	mov	r5, r0
  5fbe78:	e3a03001 	mov	r3, #1	; 0x1
  5fbe7c:	e3a00010 	mov	r0, #16	; 0x10
  5fbe80:	e59f4030 	ldr	r4, [pc, #48]	; 5fbeb8 <_ZN14ScriptCommands16ActorStopDriving6createEP6Script+0x54>
  5fbe84:	ebf64108 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5fbe88:	e59f202c 	ldr	r2, [pc, #44]	; 5fbebc <_ZN14ScriptCommands16ActorStopDriving6createEP6Script+0x58>
  5fbe8c:	e08f4004 	add	r4, pc, r4
  5fbe90:	e3a01000 	mov	r1, #0	; 0x0
  5fbe94:	e7942002 	ldr	r2, [r4, r2]
  5fbe98:	e580100c 	str	r1, [r0, #12]
  5fbe9c:	e2821040 	add	r1, r2, #64	; 0x40
  5fbea0:	e5805004 	str	r5, [r0, #4]
  5fbea4:	e2822008 	add	r2, r2, #8	; 0x8
  5fbea8:	e5801008 	str	r1, [r0, #8]
  5fbeac:	e5802000 	str	r2, [r0]
  5fbeb0:	e8bd8070 	pop	{r4, r5, r6, pc}
  5fbeb4:	00757574 	.word	0x00757574
  5fbeb8:	00889618 	.word	0x00889618
  5fbebc:	00002c50 	.word	0x00002c50
