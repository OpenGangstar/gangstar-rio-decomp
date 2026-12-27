/* _ZN14ScriptCommands15SystemPlayMusic6createEP6Script
 * ScriptCommands::SystemPlayMusic::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22370
 * Address: 0x00611edc  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 22370
 * Status: analysis listing
 */

00611edc <_ZN14ScriptCommands15SystemPlayMusic6createEP6Script>:
  611edc:	e59f102c 	ldr	r1, [pc, #44]	; 611f10 <_ZN14ScriptCommands15SystemPlayMusic6createEP6Script+0x34>
  611ee0:	e3012bd3 	movw	r2, #7123	; 0x1bd3
  611ee4:	e92d4070 	push	{r4, r5, r6, lr}
  611ee8:	e3a03001 	mov	r3, #1	; 0x1
  611eec:	e1a04000 	mov	r4, r0
  611ef0:	e08f1001 	add	r1, pc, r1
  611ef4:	e3a00018 	mov	r0, #24	; 0x18
  611ef8:	ebf5e8eb 	bl	38c2ac <_Z11CustomAllocjPKcii>
  611efc:	e1a01004 	mov	r1, r4
  611f00:	e1a05000 	mov	r5, r0
  611f04:	eb00001c 	bl	611f7c <_ZN14ScriptCommands15SystemPlayMusicC1EP6Script>
  611f08:	e1a00005 	mov	r0, r5
  611f0c:	e8bd8070 	pop	{r4, r5, r6, pc}
  611f10:	007414f4 	.word	0x007414f4
