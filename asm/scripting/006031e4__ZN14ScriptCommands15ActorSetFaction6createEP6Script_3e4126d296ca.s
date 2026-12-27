/* _ZN14ScriptCommands15ActorSetFaction6createEP6Script
 * ScriptCommands::ActorSetFaction::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1324
 * Address: 0x006031e4  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 1324
 * Status: analysis listing
 */

006031e4 <_ZN14ScriptCommands15ActorSetFaction6createEP6Script>:
  6031e4:	e59f105c 	ldr	r1, [pc, #92]	; 603248 <_ZN14ScriptCommands15ActorSetFaction6createEP6Script+0x64>
  6031e8:	e3002a5a 	movw	r2, #2650	; 0xa5a
  6031ec:	e92d4070 	push	{r4, r5, r6, lr}
  6031f0:	e08f1001 	add	r1, pc, r1
  6031f4:	e1a05000 	mov	r5, r0
  6031f8:	e3a03001 	mov	r3, #1	; 0x1
  6031fc:	e3a00018 	mov	r0, #24	; 0x18
  603200:	e59f4044 	ldr	r4, [pc, #68]	; 60324c <_ZN14ScriptCommands15ActorSetFaction6createEP6Script+0x68>
  603204:	ebf62428 	bl	38c2ac <_Z11CustomAllocjPKcii>
  603208:	e59f1040 	ldr	r1, [pc, #64]	; 603250 <_ZN14ScriptCommands15ActorSetFaction6createEP6Script+0x6c>
  60320c:	e59f2040 	ldr	r2, [pc, #64]	; 603254 <_ZN14ScriptCommands15ActorSetFaction6createEP6Script+0x70>
  603210:	e08f4004 	add	r4, pc, r4
  603214:	e3a0c000 	mov	ip, #0	; 0x0
  603218:	e7941001 	ldr	r1, [r4, r1]
  60321c:	e7942002 	ldr	r2, [r4, r2]
  603220:	e281100c 	add	r1, r1, #12	; 0xc
  603224:	e5805004 	str	r5, [r0, #4]
  603228:	e5801014 	str	r1, [r0, #20]
  60322c:	e2821040 	add	r1, r2, #64	; 0x40
  603230:	e580c010 	str	ip, [r0, #16]
  603234:	e2822008 	add	r2, r2, #8	; 0x8
  603238:	e5801008 	str	r1, [r0, #8]
  60323c:	e5802000 	str	r2, [r0]
  603240:	e580c00c 	str	ip, [r0, #12]
  603244:	e8bd8070 	pop	{r4, r5, r6, pc}
  603248:	007501f4 	.word	0x007501f4
  60324c:	00882294 	.word	0x00882294
  603250:	000041b8 	.word	0x000041b8
  603254:	000018f4 	.word	0x000018f4
