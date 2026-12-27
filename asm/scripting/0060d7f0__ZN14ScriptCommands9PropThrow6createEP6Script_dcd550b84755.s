/* _ZN14ScriptCommands9PropThrow6createEP6Script
 * ScriptCommands::PropThrow::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6567
 * Address: 0x0060d7f0  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 6567
 * Status: analysis listing
 */

0060d7f0 <_ZN14ScriptCommands9PropThrow6createEP6Script>:
  60d7f0:	e59f1058 	ldr	r1, [pc, #88]	; 60d850 <_ZN14ScriptCommands9PropThrow6createEP6Script+0x60>
  60d7f4:	e301261e 	movw	r2, #5662	; 0x161e
  60d7f8:	e92d4070 	push	{r4, r5, r6, lr}
  60d7fc:	e08f1001 	add	r1, pc, r1
  60d800:	e1a05000 	mov	r5, r0
  60d804:	e3a03001 	mov	r3, #1	; 0x1
  60d808:	e3a00014 	mov	r0, #20	; 0x14
  60d80c:	e59f4040 	ldr	r4, [pc, #64]	; 60d854 <_ZN14ScriptCommands9PropThrow6createEP6Script+0x64>
  60d810:	ebf5faa5 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60d814:	e59f103c 	ldr	r1, [pc, #60]	; 60d858 <_ZN14ScriptCommands9PropThrow6createEP6Script+0x68>
  60d818:	e59f203c 	ldr	r2, [pc, #60]	; 60d85c <_ZN14ScriptCommands9PropThrow6createEP6Script+0x6c>
  60d81c:	e08f4004 	add	r4, pc, r4
  60d820:	e3a0c000 	mov	ip, #0	; 0x0
  60d824:	e7941001 	ldr	r1, [r4, r1]
  60d828:	e7942002 	ldr	r2, [r4, r2]
  60d82c:	e281100c 	add	r1, r1, #12	; 0xc
  60d830:	e5805004 	str	r5, [r0, #4]
  60d834:	e5801010 	str	r1, [r0, #16]
  60d838:	e2821040 	add	r1, r2, #64	; 0x40
  60d83c:	e580c00c 	str	ip, [r0, #12]
  60d840:	e2822008 	add	r2, r2, #8	; 0x8
  60d844:	e5801008 	str	r1, [r0, #8]
  60d848:	e5802000 	str	r2, [r0]
  60d84c:	e8bd8070 	pop	{r4, r5, r6, pc}
  60d850:	00745be8 	.word	0x00745be8
  60d854:	00877c88 	.word	0x00877c88
  60d858:	000041b8 	.word	0x000041b8
  60d85c:	00002c4c 	.word	0x00002c4c
