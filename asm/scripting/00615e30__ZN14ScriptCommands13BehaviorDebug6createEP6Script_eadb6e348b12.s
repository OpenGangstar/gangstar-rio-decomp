/* _ZN14ScriptCommands13BehaviorDebug6createEP6Script
 * ScriptCommands::BehaviorDebug::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11875
 * Address: 0x00615e30  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 11875
 * Status: analysis listing
 */

00615e30 <_ZN14ScriptCommands13BehaviorDebug6createEP6Script>:
  615e30:	e59f105c 	ldr	r1, [pc, #92]	; 615e94 <_ZN14ScriptCommands13BehaviorDebug6createEP6Script+0x64>
  615e34:	e3022142 	movw	r2, #8514	; 0x2142
  615e38:	e92d4070 	push	{r4, r5, r6, lr}
  615e3c:	e08f1001 	add	r1, pc, r1
  615e40:	e1a05000 	mov	r5, r0
  615e44:	e3a03001 	mov	r3, #1	; 0x1
  615e48:	e3a00018 	mov	r0, #24	; 0x18
  615e4c:	e59f4044 	ldr	r4, [pc, #68]	; 615e98 <_ZN14ScriptCommands13BehaviorDebug6createEP6Script+0x68>
  615e50:	ebf5d915 	bl	38c2ac <_Z11CustomAllocjPKcii>
  615e54:	e59f1040 	ldr	r1, [pc, #64]	; 615e9c <_ZN14ScriptCommands13BehaviorDebug6createEP6Script+0x6c>
  615e58:	e59f2040 	ldr	r2, [pc, #64]	; 615ea0 <_ZN14ScriptCommands13BehaviorDebug6createEP6Script+0x70>
  615e5c:	e08f4004 	add	r4, pc, r4
  615e60:	e3a0c000 	mov	ip, #0	; 0x0
  615e64:	e7941001 	ldr	r1, [r4, r1]
  615e68:	e7942002 	ldr	r2, [r4, r2]
  615e6c:	e281100c 	add	r1, r1, #12	; 0xc
  615e70:	e5805004 	str	r5, [r0, #4]
  615e74:	e5801010 	str	r1, [r0, #16]
  615e78:	e2821040 	add	r1, r2, #64	; 0x40
  615e7c:	e580c014 	str	ip, [r0, #20]
  615e80:	e2822008 	add	r2, r2, #8	; 0x8
  615e84:	e5801008 	str	r1, [r0, #8]
  615e88:	e5802000 	str	r2, [r0]
  615e8c:	e580c00c 	str	ip, [r0, #12]
  615e90:	e8bd8070 	pop	{r4, r5, r6, pc}
  615e94:	0073d5a8 	.word	0x0073d5a8
  615e98:	0086f648 	.word	0x0086f648
  615e9c:	000041b8 	.word	0x000041b8
  615ea0:	00003638 	.word	0x00003638
