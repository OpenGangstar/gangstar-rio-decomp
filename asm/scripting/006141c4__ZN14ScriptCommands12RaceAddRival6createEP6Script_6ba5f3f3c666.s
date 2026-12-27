/* _ZN14ScriptCommands12RaceAddRival6createEP6Script
 * ScriptCommands::RaceAddRival::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4459
 * Address: 0x006141c4  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 4459
 * Status: analysis listing
 */

006141c4 <_ZN14ScriptCommands12RaceAddRival6createEP6Script>:
  6141c4:	e59f102c 	ldr	r1, [pc, #44]	; 6141f8 <_ZN14ScriptCommands12RaceAddRival6createEP6Script+0x34>
  6141c8:	e3012e86 	movw	r2, #7814	; 0x1e86
  6141cc:	e92d4070 	push	{r4, r5, r6, lr}
  6141d0:	e3a03001 	mov	r3, #1	; 0x1
  6141d4:	e1a04000 	mov	r4, r0
  6141d8:	e08f1001 	add	r1, pc, r1
  6141dc:	e3a0001c 	mov	r0, #28	; 0x1c
  6141e0:	ebf5e031 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6141e4:	e1a01004 	mov	r1, r4
  6141e8:	e1a05000 	mov	r5, r0
  6141ec:	eb00001d 	bl	614268 <_ZN14ScriptCommands12RaceAddRivalC1EP6Script>
  6141f0:	e1a00005 	mov	r0, r5
  6141f4:	e8bd8070 	pop	{r4, r5, r6, pc}
  6141f8:	0073f20c 	.word	0x0073f20c
