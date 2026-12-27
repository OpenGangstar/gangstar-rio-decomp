/* _ZN14ScriptCommands24ActorInteractWithVehicle6createEP6Script
 * ScriptCommands::ActorInteractWithVehicle::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8420
 * Address: 0x005ff7b8  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 8420
 * Status: analysis listing
 */

005ff7b8 <_ZN14ScriptCommands24ActorInteractWithVehicle6createEP6Script>:
  5ff7b8:	e59f1060 	ldr	r1, [pc, #96]	; 5ff820 <_ZN14ScriptCommands24ActorInteractWithVehicle6createEP6Script+0x68>
  5ff7bc:	e300266f 	movw	r2, #1647	; 0x66f
  5ff7c0:	e92d4070 	push	{r4, r5, r6, lr}
  5ff7c4:	e08f1001 	add	r1, pc, r1
  5ff7c8:	e1a05000 	mov	r5, r0
  5ff7cc:	e3a03001 	mov	r3, #1	; 0x1
  5ff7d0:	e3a0001c 	mov	r0, #28	; 0x1c
  5ff7d4:	e59f4048 	ldr	r4, [pc, #72]	; 5ff824 <_ZN14ScriptCommands24ActorInteractWithVehicle6createEP6Script+0x6c>
  5ff7d8:	ebf632b3 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5ff7dc:	e59f1044 	ldr	r1, [pc, #68]	; 5ff828 <_ZN14ScriptCommands24ActorInteractWithVehicle6createEP6Script+0x70>
  5ff7e0:	e59f2044 	ldr	r2, [pc, #68]	; 5ff82c <_ZN14ScriptCommands24ActorInteractWithVehicle6createEP6Script+0x74>
  5ff7e4:	e08f4004 	add	r4, pc, r4
  5ff7e8:	e3a0c000 	mov	ip, #0	; 0x0
  5ff7ec:	e7941001 	ldr	r1, [r4, r1]
  5ff7f0:	e7942002 	ldr	r2, [r4, r2]
  5ff7f4:	e281100c 	add	r1, r1, #12	; 0xc
  5ff7f8:	e2824040 	add	r4, r2, #64	; 0x40
  5ff7fc:	e2822008 	add	r2, r2, #8	; 0x8
  5ff800:	e5805004 	str	r5, [r0, #4]
  5ff804:	e580c010 	str	ip, [r0, #16]
  5ff808:	e5801018 	str	r1, [r0, #24]
  5ff80c:	e5804008 	str	r4, [r0, #8]
  5ff810:	e5802000 	str	r2, [r0]
  5ff814:	e580c00c 	str	ip, [r0, #12]
  5ff818:	e5801014 	str	r1, [r0, #20]
  5ff81c:	e8bd8070 	pop	{r4, r5, r6, pc}
  5ff820:	00753c20 	.word	0x00753c20
  5ff824:	00885cc0 	.word	0x00885cc0
  5ff828:	000041b8 	.word	0x000041b8
  5ff82c:	000013a4 	.word	0x000013a4
