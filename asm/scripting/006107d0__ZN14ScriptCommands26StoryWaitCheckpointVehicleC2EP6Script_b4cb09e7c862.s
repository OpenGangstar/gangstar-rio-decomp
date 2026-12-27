/* _ZN14ScriptCommands26StoryWaitCheckpointVehicleC2EP6Script
 * ScriptCommands::StoryWaitCheckpointVehicle::StoryWaitCheckpointVehicle(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5904
 * Address: 0x006107d0  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 5904
 * Status: analysis listing
 */

006107d0 <_ZN14ScriptCommands26StoryWaitCheckpointVehicleC2EP6Script>:
  6107d0:	e59f2050 	ldr	r2, [pc, #80]	; 610828 <_ZN14ScriptCommands26StoryWaitCheckpointVehicleC2EP6Script+0x58>
  6107d4:	e3a0c000 	mov	ip, #0	; 0x0
  6107d8:	e92d0030 	push	{r4, r5}
  6107dc:	e59f5048 	ldr	r5, [pc, #72]	; 61082c <_ZN14ScriptCommands26StoryWaitCheckpointVehicleC2EP6Script+0x5c>
  6107e0:	e59f4048 	ldr	r4, [pc, #72]	; 610830 <_ZN14ScriptCommands26StoryWaitCheckpointVehicleC2EP6Script+0x60>
  6107e4:	e08f2002 	add	r2, pc, r2
  6107e8:	e5801004 	str	r1, [r0, #4]
  6107ec:	e7925005 	ldr	r5, [r2, r5]
  6107f0:	e7924004 	ldr	r4, [r2, r4]
  6107f4:	e285500c 	add	r5, r5, #12	; 0xc
  6107f8:	e580c020 	str	ip, [r0, #32]
  6107fc:	e2842040 	add	r2, r4, #64	; 0x40
  610800:	e580501c 	str	r5, [r0, #28]
  610804:	e2844008 	add	r4, r4, #8	; 0x8
  610808:	e5802008 	str	r2, [r0, #8]
  61080c:	e5804000 	str	r4, [r0]
  610810:	e580c00c 	str	ip, [r0, #12]
  610814:	e580c014 	str	ip, [r0, #20]
  610818:	e580c018 	str	ip, [r0, #24]
  61081c:	e5805010 	str	r5, [r0, #16]
  610820:	e8bd0030 	pop	{r4, r5}
  610824:	e12fff1e 	bx	lr
  610828:	00874cc0 	.word	0x00874cc0
  61082c:	000041b8 	.word	0x000041b8
  610830:	000034e8 	.word	0x000034e8
