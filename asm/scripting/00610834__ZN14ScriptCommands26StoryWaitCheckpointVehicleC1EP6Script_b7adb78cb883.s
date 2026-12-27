/* _ZN14ScriptCommands26StoryWaitCheckpointVehicleC1EP6Script
 * ScriptCommands::StoryWaitCheckpointVehicle::StoryWaitCheckpointVehicle(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14691
 * Address: 0x00610834  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 14691
 * Status: analysis listing
 */

00610834 <_ZN14ScriptCommands26StoryWaitCheckpointVehicleC1EP6Script>:
  610834:	e59f2050 	ldr	r2, [pc, #80]	; 61088c <_ZN14ScriptCommands26StoryWaitCheckpointVehicleC1EP6Script+0x58>
  610838:	e3a0c000 	mov	ip, #0	; 0x0
  61083c:	e92d0030 	push	{r4, r5}
  610840:	e59f5048 	ldr	r5, [pc, #72]	; 610890 <_ZN14ScriptCommands26StoryWaitCheckpointVehicleC1EP6Script+0x5c>
  610844:	e59f4048 	ldr	r4, [pc, #72]	; 610894 <_ZN14ScriptCommands26StoryWaitCheckpointVehicleC1EP6Script+0x60>
  610848:	e08f2002 	add	r2, pc, r2
  61084c:	e5801004 	str	r1, [r0, #4]
  610850:	e7925005 	ldr	r5, [r2, r5]
  610854:	e7924004 	ldr	r4, [r2, r4]
  610858:	e285500c 	add	r5, r5, #12	; 0xc
  61085c:	e580c020 	str	ip, [r0, #32]
  610860:	e2842040 	add	r2, r4, #64	; 0x40
  610864:	e580501c 	str	r5, [r0, #28]
  610868:	e2844008 	add	r4, r4, #8	; 0x8
  61086c:	e5802008 	str	r2, [r0, #8]
  610870:	e5804000 	str	r4, [r0]
  610874:	e580c00c 	str	ip, [r0, #12]
  610878:	e580c014 	str	ip, [r0, #20]
  61087c:	e580c018 	str	ip, [r0, #24]
  610880:	e5805010 	str	r5, [r0, #16]
  610884:	e8bd0030 	pop	{r4, r5}
  610888:	e12fff1e 	bx	lr
  61088c:	00874c5c 	.word	0x00874c5c
  610890:	000041b8 	.word	0x000041b8
  610894:	000034e8 	.word	0x000034e8
