/* _ZN14ScriptCommands3Ber6createEP6Script
 * ScriptCommands::Ber::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14283
 * Address: 0x00616020  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 14283
 * Status: analysis listing
 */

00616020 <_ZN14ScriptCommands3Ber6createEP6Script>:
  616020:	e59f1048 	ldr	r1, [pc, #72]	; 616070 <_ZN14ScriptCommands3Ber6createEP6Script+0x50>
  616024:	e3022166 	movw	r2, #8550	; 0x2166
  616028:	e92d4070 	push	{r4, r5, r6, lr}
  61602c:	e08f1001 	add	r1, pc, r1
  616030:	e1a05000 	mov	r5, r0
  616034:	e3a03001 	mov	r3, #1	; 0x1
  616038:	e3a00010 	mov	r0, #16	; 0x10
  61603c:	e59f4030 	ldr	r4, [pc, #48]	; 616074 <_ZN14ScriptCommands3Ber6createEP6Script+0x54>
  616040:	ebf5d899 	bl	38c2ac <_Z11CustomAllocjPKcii>
  616044:	e59f202c 	ldr	r2, [pc, #44]	; 616078 <_ZN14ScriptCommands3Ber6createEP6Script+0x58>
  616048:	e08f4004 	add	r4, pc, r4
  61604c:	e3a01000 	mov	r1, #0	; 0x0
  616050:	e7942002 	ldr	r2, [r4, r2]
  616054:	e580100c 	str	r1, [r0, #12]
  616058:	e2821040 	add	r1, r2, #64	; 0x40
  61605c:	e5805004 	str	r5, [r0, #4]
  616060:	e2822008 	add	r2, r2, #8	; 0x8
  616064:	e5801008 	str	r1, [r0, #8]
  616068:	e5802000 	str	r2, [r0]
  61606c:	e8bd8070 	pop	{r4, r5, r6, pc}
  616070:	0073d3b8 	.word	0x0073d3b8
  616074:	0086f45c 	.word	0x0086f45c
  616078:	00004064 	.word	0x00004064
