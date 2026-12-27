/* _ZN14ScriptCommands9ItemPlace6createEP6Script
 * ScriptCommands::ItemPlace::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18652
 * Address: 0x006069b8  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 18652
 * Status: analysis listing
 */

006069b8 <_ZN14ScriptCommands9ItemPlace6createEP6Script>:
  6069b8:	e59f102c 	ldr	r1, [pc, #44]	; 6069ec <_ZN14ScriptCommands9ItemPlace6createEP6Script+0x34>
  6069bc:	e3002ef4 	movw	r2, #3828	; 0xef4
  6069c0:	e92d4070 	push	{r4, r5, r6, lr}
  6069c4:	e3a03001 	mov	r3, #1	; 0x1
  6069c8:	e1a04000 	mov	r4, r0
  6069cc:	e08f1001 	add	r1, pc, r1
  6069d0:	e3a00018 	mov	r0, #24	; 0x18
  6069d4:	ebf61634 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6069d8:	e1a01004 	mov	r1, r4
  6069dc:	e1a05000 	mov	r5, r0
  6069e0:	eb00001c 	bl	606a58 <_ZN14ScriptCommands9ItemPlaceC1EP6Script>
  6069e4:	e1a00005 	mov	r0, r5
  6069e8:	e8bd8070 	pop	{r4, r5, r6, pc}
  6069ec:	0074ca18 	.word	0x0074ca18
