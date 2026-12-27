/* _ZN14ScriptCommands10CineFadeIn6createEP6Script
 * ScriptCommands::CineFadeIn::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2545
 * Address: 0x00605370  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 2545
 * Status: analysis listing
 */

00605370 <_ZN14ScriptCommands10CineFadeIn6createEP6Script>:
  605370:	e59f102c 	ldr	r1, [pc, #44]	; 6053a4 <_ZN14ScriptCommands10CineFadeIn6createEP6Script+0x34>
  605374:	e3002cf3 	movw	r2, #3315	; 0xcf3
  605378:	e92d4070 	push	{r4, r5, r6, lr}
  60537c:	e3a03001 	mov	r3, #1	; 0x1
  605380:	e1a04000 	mov	r4, r0
  605384:	e08f1001 	add	r1, pc, r1
  605388:	e3a00014 	mov	r0, #20	; 0x14
  60538c:	ebf61bc6 	bl	38c2ac <_Z11CustomAllocjPKcii>
  605390:	e1a01004 	mov	r1, r4
  605394:	e1a05000 	mov	r5, r0
  605398:	eb000017 	bl	6053fc <_ZN14ScriptCommands10CineFadeInC1EP6Script>
  60539c:	e1a00005 	mov	r0, r5
  6053a0:	e8bd8070 	pop	{r4, r5, r6, pc}
  6053a4:	0074e060 	.word	0x0074e060
