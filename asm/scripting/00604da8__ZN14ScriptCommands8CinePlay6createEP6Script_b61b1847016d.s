/* _ZN14ScriptCommands8CinePlay6createEP6Script
 * ScriptCommands::CinePlay::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34862
 * Address: 0x00604da8  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 34862
 * Status: analysis listing
 */

00604da8 <_ZN14ScriptCommands8CinePlay6createEP6Script>:
  604da8:	e59f102c 	ldr	r1, [pc, #44]	; 604ddc <_ZN14ScriptCommands8CinePlay6createEP6Script+0x34>
  604dac:	e3002c65 	movw	r2, #3173	; 0xc65
  604db0:	e92d4070 	push	{r4, r5, r6, lr}
  604db4:	e3a03001 	mov	r3, #1	; 0x1
  604db8:	e1a04000 	mov	r4, r0
  604dbc:	e08f1001 	add	r1, pc, r1
  604dc0:	e3a00020 	mov	r0, #32	; 0x20
  604dc4:	ebf61d38 	bl	38c2ac <_Z11CustomAllocjPKcii>
  604dc8:	e1a01004 	mov	r1, r4
  604dcc:	e1a05000 	mov	r5, r0
  604dd0:	eb00001d 	bl	604e4c <_ZN14ScriptCommands8CinePlayC1EP6Script>
  604dd4:	e1a00005 	mov	r0, r5
  604dd8:	e8bd8070 	pop	{r4, r5, r6, pc}
  604ddc:	0074e628 	.word	0x0074e628
