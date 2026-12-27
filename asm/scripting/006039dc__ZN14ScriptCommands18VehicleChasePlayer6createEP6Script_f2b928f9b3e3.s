/* _ZN14ScriptCommands18VehicleChasePlayer6createEP6Script
 * ScriptCommands::VehicleChasePlayer::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1500
 * Address: 0x006039dc  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 1500
 * Status: analysis listing
 */

006039dc <_ZN14ScriptCommands18VehicleChasePlayer6createEP6Script>:
  6039dc:	e59f102c 	ldr	r1, [pc, #44]	; 603a10 <_ZN14ScriptCommands18VehicleChasePlayer6createEP6Script+0x34>
  6039e0:	e3002af1 	movw	r2, #2801	; 0xaf1
  6039e4:	e92d4070 	push	{r4, r5, r6, lr}
  6039e8:	e3a03001 	mov	r3, #1	; 0x1
  6039ec:	e1a04000 	mov	r4, r0
  6039f0:	e08f1001 	add	r1, pc, r1
  6039f4:	e3a00018 	mov	r0, #24	; 0x18
  6039f8:	ebf6222b 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6039fc:	e1a01004 	mov	r1, r4
  603a00:	e1a05000 	mov	r5, r0
  603a04:	eb00001c 	bl	603a7c <_ZN14ScriptCommands18VehicleChasePlayerC1EP6Script>
  603a08:	e1a00005 	mov	r0, r5
  603a0c:	e8bd8070 	pop	{r4, r5, r6, pc}
  603a10:	0074f9f4 	.word	0x0074f9f4
