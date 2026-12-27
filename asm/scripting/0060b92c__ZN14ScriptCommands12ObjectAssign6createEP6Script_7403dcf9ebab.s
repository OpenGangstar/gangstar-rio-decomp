/* _ZN14ScriptCommands12ObjectAssign6createEP6Script
 * ScriptCommands::ObjectAssign::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16484
 * Address: 0x0060b92c  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 16484
 * Status: analysis listing
 */

0060b92c <_ZN14ScriptCommands12ObjectAssign6createEP6Script>:
  60b92c:	e59f1050 	ldr	r1, [pc, #80]	; 60b984 <_ZN14ScriptCommands12ObjectAssign6createEP6Script+0x58>
  60b930:	e3012438 	movw	r2, #5176	; 0x1438
  60b934:	e92d4070 	push	{r4, r5, r6, lr}
  60b938:	e08f1001 	add	r1, pc, r1
  60b93c:	e1a05000 	mov	r5, r0
  60b940:	e3a03001 	mov	r3, #1	; 0x1
  60b944:	e3a00018 	mov	r0, #24	; 0x18
  60b948:	e59f4038 	ldr	r4, [pc, #56]	; 60b988 <_ZN14ScriptCommands12ObjectAssign6createEP6Script+0x5c>
  60b94c:	ebf60256 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60b950:	e59f2034 	ldr	r2, [pc, #52]	; 60b98c <_ZN14ScriptCommands12ObjectAssign6createEP6Script+0x60>
  60b954:	e08f4004 	add	r4, pc, r4
  60b958:	e3a01000 	mov	r1, #0	; 0x0
  60b95c:	e7942002 	ldr	r2, [r4, r2]
  60b960:	e282c040 	add	ip, r2, #64	; 0x40
  60b964:	e2822008 	add	r2, r2, #8	; 0x8
  60b968:	e5805004 	str	r5, [r0, #4]
  60b96c:	e5801014 	str	r1, [r0, #20]
  60b970:	e580100c 	str	r1, [r0, #12]
  60b974:	e580c008 	str	ip, [r0, #8]
  60b978:	e5801010 	str	r1, [r0, #16]
  60b97c:	e5802000 	str	r2, [r0]
  60b980:	e8bd8070 	pop	{r4, r5, r6, pc}
  60b984:	00747aac 	.word	0x00747aac
  60b988:	00879b50 	.word	0x00879b50
  60b98c:	0000471c 	.word	0x0000471c
