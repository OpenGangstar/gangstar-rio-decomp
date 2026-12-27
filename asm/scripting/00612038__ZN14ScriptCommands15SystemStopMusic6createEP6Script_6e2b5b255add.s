/* _ZN14ScriptCommands15SystemStopMusic6createEP6Script
 * ScriptCommands::SystemStopMusic::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29457
 * Address: 0x00612038  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 29457
 * Status: analysis listing
 */

00612038 <_ZN14ScriptCommands15SystemStopMusic6createEP6Script>:
  612038:	e59f102c 	ldr	r1, [pc, #44]	; 61206c <_ZN14ScriptCommands15SystemStopMusic6createEP6Script+0x34>
  61203c:	e3012beb 	movw	r2, #7147	; 0x1beb
  612040:	e92d4070 	push	{r4, r5, r6, lr}
  612044:	e3a03001 	mov	r3, #1	; 0x1
  612048:	e1a04000 	mov	r4, r0
  61204c:	e08f1001 	add	r1, pc, r1
  612050:	e3a00014 	mov	r0, #20	; 0x14
  612054:	ebf5e894 	bl	38c2ac <_Z11CustomAllocjPKcii>
  612058:	e1a01004 	mov	r1, r4
  61205c:	e1a05000 	mov	r5, r0
  612060:	eb00001b 	bl	6120d4 <_ZN14ScriptCommands15SystemStopMusicC1EP6Script>
  612064:	e1a00005 	mov	r0, r5
  612068:	e8bd8070 	pop	{r4, r5, r6, pc}
  61206c:	00741398 	.word	0x00741398
