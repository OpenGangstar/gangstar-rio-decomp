/* _ZN14ScriptCommands12ActorSetPath6createEP6Script
 * ScriptCommands::ActorSetPath::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21833
 * Address: 0x00602a0c  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 21833
 * Status: analysis listing
 */

00602a0c <_ZN14ScriptCommands12ActorSetPath6createEP6Script>:
  602a0c:	e59f106c 	ldr	r1, [pc, #108]	; 602a80 <_ZN14ScriptCommands12ActorSetPath6createEP6Script+0x74>
  602a10:	e30029b5 	movw	r2, #2485	; 0x9b5
  602a14:	e92d4070 	push	{r4, r5, r6, lr}
  602a18:	e08f1001 	add	r1, pc, r1
  602a1c:	e1a05000 	mov	r5, r0
  602a20:	e3a03001 	mov	r3, #1	; 0x1
  602a24:	e3a00024 	mov	r0, #36	; 0x24
  602a28:	e59f4054 	ldr	r4, [pc, #84]	; 602a84 <_ZN14ScriptCommands12ActorSetPath6createEP6Script+0x78>
  602a2c:	ebf6261e 	bl	38c2ac <_Z11CustomAllocjPKcii>
  602a30:	e59fc050 	ldr	ip, [pc, #80]	; 602a88 <_ZN14ScriptCommands12ActorSetPath6createEP6Script+0x7c>
  602a34:	e59f1050 	ldr	r1, [pc, #80]	; 602a8c <_ZN14ScriptCommands12ActorSetPath6createEP6Script+0x80>
  602a38:	e08f4004 	add	r4, pc, r4
  602a3c:	e3a02000 	mov	r2, #0	; 0x0
  602a40:	e794c00c 	ldr	ip, [r4, ip]
  602a44:	e7941001 	ldr	r1, [r4, r1]
  602a48:	e28cc00c 	add	ip, ip, #12	; 0xc
  602a4c:	e2814040 	add	r4, r1, #64	; 0x40
  602a50:	e2811008 	add	r1, r1, #8	; 0x8
  602a54:	e5805004 	str	r5, [r0, #4]
  602a58:	e5802020 	str	r2, [r0, #32]
  602a5c:	e580c01c 	str	ip, [r0, #28]
  602a60:	e5804008 	str	r4, [r0, #8]
  602a64:	e5801000 	str	r1, [r0]
  602a68:	e580200c 	str	r2, [r0, #12]
  602a6c:	e5c02010 	strb	r2, [r0, #16]
  602a70:	e5c02011 	strb	r2, [r0, #17]
  602a74:	e5c02018 	strb	r2, [r0, #24]
  602a78:	e580c014 	str	ip, [r0, #20]
  602a7c:	e8bd8070 	pop	{r4, r5, r6, pc}
  602a80:	007509cc 	.word	0x007509cc
  602a84:	00882a6c 	.word	0x00882a6c
  602a88:	000041b8 	.word	0x000041b8
  602a8c:	00000f6c 	.word	0x00000f6c
