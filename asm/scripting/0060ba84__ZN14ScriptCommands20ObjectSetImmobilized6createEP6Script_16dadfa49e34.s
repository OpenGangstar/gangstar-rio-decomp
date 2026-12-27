/* _ZN14ScriptCommands20ObjectSetImmobilized6createEP6Script
 * ScriptCommands::ObjectSetImmobilized::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25050
 * Address: 0x0060ba84  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 25050
 * Status: analysis listing
 */

0060ba84 <_ZN14ScriptCommands20ObjectSetImmobilized6createEP6Script>:
  60ba84:	e59f105c 	ldr	r1, [pc, #92]	; 60bae8 <_ZN14ScriptCommands20ObjectSetImmobilized6createEP6Script+0x64>
  60ba88:	e3012470 	movw	r2, #5232	; 0x1470
  60ba8c:	e92d4070 	push	{r4, r5, r6, lr}
  60ba90:	e08f1001 	add	r1, pc, r1
  60ba94:	e1a05000 	mov	r5, r0
  60ba98:	e3a03001 	mov	r3, #1	; 0x1
  60ba9c:	e3a00018 	mov	r0, #24	; 0x18
  60baa0:	e59f4044 	ldr	r4, [pc, #68]	; 60baec <_ZN14ScriptCommands20ObjectSetImmobilized6createEP6Script+0x68>
  60baa4:	ebf60200 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60baa8:	e59f1040 	ldr	r1, [pc, #64]	; 60baf0 <_ZN14ScriptCommands20ObjectSetImmobilized6createEP6Script+0x6c>
  60baac:	e59f2040 	ldr	r2, [pc, #64]	; 60baf4 <_ZN14ScriptCommands20ObjectSetImmobilized6createEP6Script+0x70>
  60bab0:	e08f4004 	add	r4, pc, r4
  60bab4:	e3a0c000 	mov	ip, #0	; 0x0
  60bab8:	e7941001 	ldr	r1, [r4, r1]
  60babc:	e7942002 	ldr	r2, [r4, r2]
  60bac0:	e281100c 	add	r1, r1, #12	; 0xc
  60bac4:	e5805004 	str	r5, [r0, #4]
  60bac8:	e5801014 	str	r1, [r0, #20]
  60bacc:	e2821040 	add	r1, r2, #64	; 0x40
  60bad0:	e5c0c010 	strb	ip, [r0, #16]
  60bad4:	e2822008 	add	r2, r2, #8	; 0x8
  60bad8:	e5801008 	str	r1, [r0, #8]
  60badc:	e5802000 	str	r2, [r0]
  60bae0:	e580c00c 	str	ip, [r0, #12]
  60bae4:	e8bd8070 	pop	{r4, r5, r6, pc}
  60bae8:	00747954 	.word	0x00747954
  60baec:	008799f4 	.word	0x008799f4
  60baf0:	000041b8 	.word	0x000041b8
  60baf4:	00002284 	.word	0x00002284
