/* _ZN14ScriptCommands15ObjectToProtect6createEP6Script
 * ScriptCommands::ObjectToProtect::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32141
 * Address: 0x0060a8f4  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 32141
 * Status: analysis listing
 */

0060a8f4 <_ZN14ScriptCommands15ObjectToProtect6createEP6Script>:
  60a8f4:	e59f102c 	ldr	r1, [pc, #44]	; 60a928 <_ZN14ScriptCommands15ObjectToProtect6createEP6Script+0x34>
  60a8f8:	e30122ff 	movw	r2, #4863	; 0x12ff
  60a8fc:	e92d4070 	push	{r4, r5, r6, lr}
  60a900:	e3a03001 	mov	r3, #1	; 0x1
  60a904:	e1a04000 	mov	r4, r0
  60a908:	e08f1001 	add	r1, pc, r1
  60a90c:	e3a0001c 	mov	r0, #28	; 0x1c
  60a910:	ebf60665 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60a914:	e1a01004 	mov	r1, r4
  60a918:	e1a05000 	mov	r5, r0
  60a91c:	eb00001d 	bl	60a998 <_ZN14ScriptCommands15ObjectToProtectC1EP6Script>
  60a920:	e1a00005 	mov	r0, r5
  60a924:	e8bd8070 	pop	{r4, r5, r6, pc}
  60a928:	00748adc 	.word	0x00748adc
