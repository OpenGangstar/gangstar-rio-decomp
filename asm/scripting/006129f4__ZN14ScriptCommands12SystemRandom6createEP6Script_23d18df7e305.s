/* _ZN14ScriptCommands12SystemRandom6createEP6Script
 * ScriptCommands::SystemRandom::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35244
 * Address: 0x006129f4  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 35244
 * Status: analysis listing
 */

006129f4 <_ZN14ScriptCommands12SystemRandom6createEP6Script>:
  6129f4:	e59f102c 	ldr	r1, [pc, #44]	; 612a28 <_ZN14ScriptCommands12SystemRandom6createEP6Script+0x34>
  6129f8:	e3012c7c 	movw	r2, #7292	; 0x1c7c
  6129fc:	e92d4070 	push	{r4, r5, r6, lr}
  612a00:	e3a03001 	mov	r3, #1	; 0x1
  612a04:	e1a04000 	mov	r4, r0
  612a08:	e08f1001 	add	r1, pc, r1
  612a0c:	e3a0001c 	mov	r0, #28	; 0x1c
  612a10:	ebf5e625 	bl	38c2ac <_Z11CustomAllocjPKcii>
  612a14:	e1a01004 	mov	r1, r4
  612a18:	e1a05000 	mov	r5, r0
  612a1c:	eb000019 	bl	612a88 <_ZN14ScriptCommands12SystemRandomC1EP6Script>
  612a20:	e1a00005 	mov	r0, r5
  612a24:	e8bd8070 	pop	{r4, r5, r6, pc}
  612a28:	007409dc 	.word	0x007409dc
