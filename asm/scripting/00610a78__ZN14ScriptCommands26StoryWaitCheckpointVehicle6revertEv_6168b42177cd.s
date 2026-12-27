/* _ZN14ScriptCommands26StoryWaitCheckpointVehicle6revertEv
 * ScriptCommands::StoryWaitCheckpointVehicle::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26051
 * Address: 0x00610a78  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 26051
 * Status: analysis listing
 */

00610a78 <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6revertEv>:
  610a78:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  610a7c:	e2805010 	add	r5, r0, #16	; 0x10
  610a80:	e1a04000 	mov	r4, r0
  610a84:	e1a01005 	mov	r1, r5
  610a88:	e5900004 	ldr	r0, [r0, #4]
  610a8c:	ebf9c7fa 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  610a90:	e590304c 	ldr	r3, [r0, #76]
  610a94:	e5933010 	ldr	r3, [r3, #16]
  610a98:	e3530016 	cmp	r3, #22	; 0x16
  610a9c:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  610aa0:	e1a01005 	mov	r1, r5
  610aa4:	e5940004 	ldr	r0, [r4, #4]
  610aa8:	ebf9c7f3 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  610aac:	e59f3070 	ldr	r3, [pc, #112]	; 610b24 <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6revertEv+0xac>
  610ab0:	e3a02000 	mov	r2, #0	; 0x0
  610ab4:	e1a01000 	mov	r1, r0
  610ab8:	e1a04000 	mov	r4, r0
  610abc:	e79f0003 	ldr	r0, [pc, r3]
  610ac0:	ebff395b 	bl	5df034 <_ZN17GameObjectManager7disableEP11LevelObjectb>
  610ac4:	ebf5e80b 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  610ac8:	e1a00004 	mov	r0, r4
  610acc:	e3a01000 	mov	r1, #0	; 0x0
  610ad0:	e3a02001 	mov	r2, #1	; 0x1
  610ad4:	ebf83e8b 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  610ad8:	ebf5ffcb 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  610adc:	e1a06000 	mov	r6, r0
  610ae0:	e5b670fc 	ldr	r7, [r6, #252]!
  610ae4:	e1570006 	cmp	r7, r6
  610ae8:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  610aec:	e5973008 	ldr	r3, [r7, #8]
  610af0:	e5975000 	ldr	r5, [r7]
  610af4:	e1540003 	cmp	r4, r3
  610af8:	0a000003 	beq	610b0c <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6revertEv+0x94>
  610afc:	e1560005 	cmp	r6, r5
  610b00:	e1a07005 	mov	r7, r5
  610b04:	1afffff8 	bne	610aec <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6revertEv+0x74>
  610b08:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  610b0c:	e1a00007 	mov	r0, r7
  610b10:	eb18aa48 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  610b14:	e1a00007 	mov	r0, r7
  610b18:	e3a01000 	mov	r1, #0	; 0x0
  610b1c:	ebf5ee17 	bl	38c380 <_Z10CustomFreePvi>
  610b20:	eafffff5 	b	610afc <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6revertEv+0x84>
  610b24:	00877fe8 	.word	0x00877fe8
