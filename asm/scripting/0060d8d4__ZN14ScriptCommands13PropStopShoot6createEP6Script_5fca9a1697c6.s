/* _ZN14ScriptCommands13PropStopShoot6createEP6Script
 * ScriptCommands::PropStopShoot::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22087
 * Address: 0x0060d8d4  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 22087
 * Status: analysis listing
 */

0060d8d4 <_ZN14ScriptCommands13PropStopShoot6createEP6Script>:
  60d8d4:	e59f1058 	ldr	r1, [pc, #88]	; 60d934 <_ZN14ScriptCommands13PropStopShoot6createEP6Script+0x60>
  60d8d8:	e3012633 	movw	r2, #5683	; 0x1633
  60d8dc:	e92d4070 	push	{r4, r5, r6, lr}
  60d8e0:	e08f1001 	add	r1, pc, r1
  60d8e4:	e1a05000 	mov	r5, r0
  60d8e8:	e3a03001 	mov	r3, #1	; 0x1
  60d8ec:	e3a00014 	mov	r0, #20	; 0x14
  60d8f0:	e59f4040 	ldr	r4, [pc, #64]	; 60d938 <_ZN14ScriptCommands13PropStopShoot6createEP6Script+0x64>
  60d8f4:	ebf5fa6c 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60d8f8:	e59f103c 	ldr	r1, [pc, #60]	; 60d93c <_ZN14ScriptCommands13PropStopShoot6createEP6Script+0x68>
  60d8fc:	e59f203c 	ldr	r2, [pc, #60]	; 60d940 <_ZN14ScriptCommands13PropStopShoot6createEP6Script+0x6c>
  60d900:	e08f4004 	add	r4, pc, r4
  60d904:	e3a0c000 	mov	ip, #0	; 0x0
  60d908:	e7941001 	ldr	r1, [r4, r1]
  60d90c:	e7942002 	ldr	r2, [r4, r2]
  60d910:	e281100c 	add	r1, r1, #12	; 0xc
  60d914:	e5805004 	str	r5, [r0, #4]
  60d918:	e5801010 	str	r1, [r0, #16]
  60d91c:	e2821040 	add	r1, r2, #64	; 0x40
  60d920:	e580c00c 	str	ip, [r0, #12]
  60d924:	e2822008 	add	r2, r2, #8	; 0x8
  60d928:	e5801008 	str	r1, [r0, #8]
  60d92c:	e5802000 	str	r2, [r0]
  60d930:	e8bd8070 	pop	{r4, r5, r6, pc}
  60d934:	00745b04 	.word	0x00745b04
  60d938:	00877ba4 	.word	0x00877ba4
  60d93c:	000041b8 	.word	0x000041b8
  60d940:	00004304 	.word	0x00004304
