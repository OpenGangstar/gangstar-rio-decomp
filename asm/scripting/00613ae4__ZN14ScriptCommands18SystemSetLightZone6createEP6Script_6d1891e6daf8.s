/* _ZN14ScriptCommands18SystemSetLightZone6createEP6Script
 * ScriptCommands::SystemSetLightZone::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15630
 * Address: 0x00613ae4  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 15630
 * Status: analysis listing
 */

00613ae4 <_ZN14ScriptCommands18SystemSetLightZone6createEP6Script>:
  613ae4:	e59f102c 	ldr	r1, [pc, #44]	; 613b18 <_ZN14ScriptCommands18SystemSetLightZone6createEP6Script+0x34>
  613ae8:	e3012e06 	movw	r2, #7686	; 0x1e06
  613aec:	e92d4070 	push	{r4, r5, r6, lr}
  613af0:	e3a03001 	mov	r3, #1	; 0x1
  613af4:	e1a04000 	mov	r4, r0
  613af8:	e08f1001 	add	r1, pc, r1
  613afc:	e3a00018 	mov	r0, #24	; 0x18
  613b00:	ebf5e1e9 	bl	38c2ac <_Z11CustomAllocjPKcii>
  613b04:	e1a01004 	mov	r1, r4
  613b08:	e1a05000 	mov	r5, r0
  613b0c:	eb00001c 	bl	613b84 <_ZN14ScriptCommands18SystemSetLightZoneC1EP6Script>
  613b10:	e1a00005 	mov	r0, r5
  613b14:	e8bd8070 	pop	{r4, r5, r6, pc}
  613b18:	0073f8ec 	.word	0x0073f8ec
