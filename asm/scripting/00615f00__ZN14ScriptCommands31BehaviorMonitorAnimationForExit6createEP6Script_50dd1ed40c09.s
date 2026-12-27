/* _ZN14ScriptCommands31BehaviorMonitorAnimationForExit6createEP6Script
 * ScriptCommands::BehaviorMonitorAnimationForExit::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1258
 * Address: 0x00615f00  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 1258
 * Status: analysis listing
 */

00615f00 <_ZN14ScriptCommands31BehaviorMonitorAnimationForExit6createEP6Script>:
  615f00:	e59f1060 	ldr	r1, [pc, #96]	; 615f68 <_ZN14ScriptCommands31BehaviorMonitorAnimationForExit6createEP6Script+0x68>
  615f04:	e302214e 	movw	r2, #8526	; 0x214e
  615f08:	e92d4070 	push	{r4, r5, r6, lr}
  615f0c:	e08f1001 	add	r1, pc, r1
  615f10:	e1a05000 	mov	r5, r0
  615f14:	e3a03001 	mov	r3, #1	; 0x1
  615f18:	e3a0001c 	mov	r0, #28	; 0x1c
  615f1c:	e59f4048 	ldr	r4, [pc, #72]	; 615f6c <_ZN14ScriptCommands31BehaviorMonitorAnimationForExit6createEP6Script+0x6c>
  615f20:	ebf5d8e1 	bl	38c2ac <_Z11CustomAllocjPKcii>
  615f24:	e59fc044 	ldr	ip, [pc, #68]	; 615f70 <_ZN14ScriptCommands31BehaviorMonitorAnimationForExit6createEP6Script+0x70>
  615f28:	e59f2044 	ldr	r2, [pc, #68]	; 615f74 <_ZN14ScriptCommands31BehaviorMonitorAnimationForExit6createEP6Script+0x74>
  615f2c:	e08f4004 	add	r4, pc, r4
  615f30:	e3a01000 	mov	r1, #0	; 0x0
  615f34:	e794c00c 	ldr	ip, [r4, ip]
  615f38:	e7942002 	ldr	r2, [r4, r2]
  615f3c:	e28cc00c 	add	ip, ip, #12	; 0xc
  615f40:	e5805004 	str	r5, [r0, #4]
  615f44:	e580c014 	str	ip, [r0, #20]
  615f48:	e282c040 	add	ip, r2, #64	; 0x40
  615f4c:	e5c01018 	strb	r1, [r0, #24]
  615f50:	e2822008 	add	r2, r2, #8	; 0x8
  615f54:	e580c008 	str	ip, [r0, #8]
  615f58:	e5802000 	str	r2, [r0]
  615f5c:	e580100c 	str	r1, [r0, #12]
  615f60:	e5801010 	str	r1, [r0, #16]
  615f64:	e8bd8070 	pop	{r4, r5, r6, pc}
  615f68:	0073d4d8 	.word	0x0073d4d8
  615f6c:	0086f578 	.word	0x0086f578
  615f70:	000041b8 	.word	0x000041b8
  615f74:	00002948 	.word	0x00002948
