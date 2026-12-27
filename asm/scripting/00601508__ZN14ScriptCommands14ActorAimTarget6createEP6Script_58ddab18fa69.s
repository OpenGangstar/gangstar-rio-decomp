/* _ZN14ScriptCommands14ActorAimTarget6createEP6Script
 * ScriptCommands::ActorAimTarget::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1316
 * Address: 0x00601508  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 1316
 * Status: analysis listing
 */

00601508 <_ZN14ScriptCommands14ActorAimTarget6createEP6Script>:
  601508:	e59f1058 	ldr	r1, [pc, #88]	; 601568 <_ZN14ScriptCommands14ActorAimTarget6createEP6Script+0x60>
  60150c:	e300284e 	movw	r2, #2126	; 0x84e
  601510:	e92d4070 	push	{r4, r5, r6, lr}
  601514:	e08f1001 	add	r1, pc, r1
  601518:	e1a05000 	mov	r5, r0
  60151c:	e3a03001 	mov	r3, #1	; 0x1
  601520:	e3a00014 	mov	r0, #20	; 0x14
  601524:	e59f4040 	ldr	r4, [pc, #64]	; 60156c <_ZN14ScriptCommands14ActorAimTarget6createEP6Script+0x64>
  601528:	ebf62b5f 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60152c:	e59f103c 	ldr	r1, [pc, #60]	; 601570 <_ZN14ScriptCommands14ActorAimTarget6createEP6Script+0x68>
  601530:	e59f203c 	ldr	r2, [pc, #60]	; 601574 <_ZN14ScriptCommands14ActorAimTarget6createEP6Script+0x6c>
  601534:	e08f4004 	add	r4, pc, r4
  601538:	e3a0c000 	mov	ip, #0	; 0x0
  60153c:	e7941001 	ldr	r1, [r4, r1]
  601540:	e7942002 	ldr	r2, [r4, r2]
  601544:	e281100c 	add	r1, r1, #12	; 0xc
  601548:	e5805004 	str	r5, [r0, #4]
  60154c:	e5801010 	str	r1, [r0, #16]
  601550:	e2821040 	add	r1, r2, #64	; 0x40
  601554:	e580c00c 	str	ip, [r0, #12]
  601558:	e2822008 	add	r2, r2, #8	; 0x8
  60155c:	e5801008 	str	r1, [r0, #8]
  601560:	e5802000 	str	r2, [r0]
  601564:	e8bd8070 	pop	{r4, r5, r6, pc}
  601568:	00751ed0 	.word	0x00751ed0
  60156c:	00883f70 	.word	0x00883f70
  601570:	000041b8 	.word	0x000041b8
  601574:	00002ddc 	.word	0x00002ddc
