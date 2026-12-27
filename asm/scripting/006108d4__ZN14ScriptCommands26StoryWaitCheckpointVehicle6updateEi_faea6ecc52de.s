/* _ZN14ScriptCommands26StoryWaitCheckpointVehicle6updateEi
 * ScriptCommands::StoryWaitCheckpointVehicle::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30435
 * Address: 0x006108d4  Size: 0x1a4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 30435
 * Status: analysis listing
 */

006108d4 <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6updateEi>:
  6108d4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  6108d8:	e5903004 	ldr	r3, [r0, #4]
  6108dc:	e1a04000 	mov	r4, r0
  6108e0:	e590001c 	ldr	r0, [r0, #28]
  6108e4:	e5935018 	ldr	r5, [r3, #24]
  6108e8:	ebf57f1d 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  6108ec:	e59f3180 	ldr	r3, [pc, #384]	; 610a74 <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6updateEi+0x1a0>
  6108f0:	e79f3003 	ldr	r3, [pc, r3]
  6108f4:	e5933000 	ldr	r3, [r3]
  6108f8:	e1a07000 	mov	r7, r0
  6108fc:	e1a00003 	mov	r0, r3
  610900:	e5933000 	ldr	r3, [r3]
  610904:	e1a0e00f 	mov	lr, pc
  610908:	e593f140 	ldr	pc, [r3, #320]
  61090c:	e2506000 	subs	r6, r0, #0	; 0x0
  610910:	0a00003c 	beq	610a08 <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6updateEi+0x134>
  610914:	e3570001 	cmp	r7, #1	; 0x1
  610918:	93a07001 	movls	r7, #1	; 0x1
  61091c:	9a000006 	bls	61093c <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6updateEi+0x68>
  610920:	e5960030 	ldr	r0, [r6, #48]
  610924:	e3500000 	cmp	r0, #0	; 0x0
  610928:	0a000036 	beq	610a08 <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6updateEi+0x134>
  61092c:	e594101c 	ldr	r1, [r4, #28]
  610930:	ebf58040 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  610934:	e2707001 	rsbs	r7, r0, #1	; 0x1
  610938:	33a07000 	movcc	r7, #0	; 0x0
  61093c:	e1a00005 	mov	r0, r5
  610940:	e3a01000 	mov	r1, #0	; 0x0
  610944:	e3e02000 	mvn	r2, #0	; 0x0
  610948:	e3a03001 	mov	r3, #1	; 0x1
  61094c:	ebfffcf1 	bl	60fd18 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib>
  610950:	e2508000 	subs	r8, r0, #0	; 0x0
  610954:	0a000010 	beq	61099c <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6updateEi+0xc8>
  610958:	e3570000 	cmp	r7, #0	; 0x0
  61095c:	1a00002b 	bne	610a10 <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6updateEi+0x13c>
  610960:	ebf600ae 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  610964:	e5943020 	ldr	r3, [r4, #32]
  610968:	e5902004 	ldr	r2, [r0, #4]
  61096c:	e1520003 	cmp	r2, r3
  610970:	0a000021 	beq	6109fc <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6updateEi+0x128>
  610974:	ebf94148 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  610978:	e5941020 	ldr	r1, [r4, #32]
  61097c:	e1a02007 	mov	r2, r7
  610980:	e1a08007 	mov	r8, r7
  610984:	ebf944d4 	bl	461cdc <_ZN12StoryManager16missionObjectiveEib>
  610988:	ebf600a4 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  61098c:	e5943020 	ldr	r3, [r4, #32]
  610990:	e5803004 	str	r3, [r0, #4]
  610994:	e1a00008 	mov	r0, r8
  610998:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  61099c:	e3560000 	cmp	r6, #0	; 0x0
  6109a0:	0a00000c 	beq	6109d8 <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6updateEi+0x104>
  6109a4:	ebf6009d 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  6109a8:	e5903004 	ldr	r3, [r0, #4]
  6109ac:	e3730001 	cmn	r3, #1	; 0x1
  6109b0:	0a000011 	beq	6109fc <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6updateEi+0x128>
  6109b4:	ebf60099 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  6109b8:	e3e03000 	mvn	r3, #0	; 0x0
  6109bc:	e5803004 	str	r3, [r0, #4]
  6109c0:	ebf94135 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  6109c4:	e5941014 	ldr	r1, [r4, #20]
  6109c8:	e1a02008 	mov	r2, r8
  6109cc:	ebf944c2 	bl	461cdc <_ZN12StoryManager16missionObjectiveEib>
  6109d0:	e1a00008 	mov	r0, r8
  6109d4:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  6109d8:	ebf60090 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  6109dc:	e5903004 	ldr	r3, [r0, #4]
  6109e0:	e3730001 	cmn	r3, #1	; 0x1
  6109e4:	0a000016 	beq	610a44 <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6updateEi+0x170>
  6109e8:	ebf6008c 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  6109ec:	e5943020 	ldr	r3, [r4, #32]
  6109f0:	e5902004 	ldr	r2, [r0, #4]
  6109f4:	e1520003 	cmp	r2, r3
  6109f8:	0a00000c 	beq	610a30 <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6updateEi+0x15c>
  6109fc:	e3a08000 	mov	r8, #0	; 0x0
  610a00:	e1a00008 	mov	r0, r8
  610a04:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  610a08:	e3a07000 	mov	r7, #0	; 0x0
  610a0c:	eaffffca 	b	61093c <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6updateEi+0x68>
  610a10:	e3a01001 	mov	r1, #1	; 0x1
  610a14:	e1a00005 	mov	r0, r5
  610a18:	e3e02000 	mvn	r2, #0	; 0x0
  610a1c:	e1a03001 	mov	r3, r1
  610a20:	e3a08001 	mov	r8, #1	; 0x1
  610a24:	ebfffcbb 	bl	60fd18 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib>
  610a28:	e1a00008 	mov	r0, r8
  610a2c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  610a30:	ebf6007a 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  610a34:	e1a08006 	mov	r8, r6
  610a38:	e3e03000 	mvn	r3, #0	; 0x0
  610a3c:	e5803004 	str	r3, [r0, #4]
  610a40:	eaffffe2 	b	6109d0 <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6updateEi+0xfc>
  610a44:	ebf60075 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  610a48:	e1a08006 	mov	r8, r6
  610a4c:	e1a05000 	mov	r5, r0
  610a50:	ebf94111 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  610a54:	e5900004 	ldr	r0, [r0, #4]
  610a58:	ebfeebe2 	bl	5cb9e8 <_ZNK7Mission20getLastObjectiveTextEv>
  610a5c:	e5850004 	str	r0, [r5, #4]
  610a60:	ebf9410d 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  610a64:	e5941018 	ldr	r1, [r4, #24]
  610a68:	e1a02006 	mov	r2, r6
  610a6c:	ebf9449a 	bl	461cdc <_ZN12StoryManager16missionObjectiveEib>
  610a70:	eaffffd6 	b	6109d0 <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6updateEi+0xfc>
  610a74:	008782fc 	.word	0x008782fc
