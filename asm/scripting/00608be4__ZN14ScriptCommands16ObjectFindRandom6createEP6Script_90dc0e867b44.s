/* _ZN14ScriptCommands16ObjectFindRandom6createEP6Script
 * ScriptCommands::ObjectFindRandom::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 565
 * Address: 0x00608be4  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 565
 * Status: analysis listing
 */

00608be4 <_ZN14ScriptCommands16ObjectFindRandom6createEP6Script>:
  608be4:	e59f102c 	ldr	r1, [pc, #44]	; 608c18 <_ZN14ScriptCommands16ObjectFindRandom6createEP6Script+0x34>
  608be8:	e301214e 	movw	r2, #4430	; 0x114e
  608bec:	e92d4070 	push	{r4, r5, r6, lr}
  608bf0:	e3a03001 	mov	r3, #1	; 0x1
  608bf4:	e1a04000 	mov	r4, r0
  608bf8:	e08f1001 	add	r1, pc, r1
  608bfc:	e3a00020 	mov	r0, #32	; 0x20
  608c00:	ebf60da9 	bl	38c2ac <_Z11CustomAllocjPKcii>
  608c04:	e1a01004 	mov	r1, r4
  608c08:	e1a05000 	mov	r5, r0
  608c0c:	eb00001e 	bl	608c8c <_ZN14ScriptCommands16ObjectFindRandomC1EP6Script>
  608c10:	e1a00005 	mov	r0, r5
  608c14:	e8bd8070 	pop	{r4, r5, r6, pc}
  608c18:	0074a7ec 	.word	0x0074a7ec
