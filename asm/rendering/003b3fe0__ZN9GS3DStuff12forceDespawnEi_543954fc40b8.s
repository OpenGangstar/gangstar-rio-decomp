/* _ZN9GS3DStuff12forceDespawnEi
 * GS3DStuff::forceDespawn(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11671
 * Address: 0x003b3fe0  Size: 0xe0
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 11671
 * Status: analysis listing
 */

003b3fe0 <_ZN9GS3DStuff12forceDespawnEi>:
  3b3fe0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3b3fe4:	e59f60c8 	ldr	r6, [pc, #200]	; 3b40b4 <_ZN9GS3DStuff12forceDespawnEi+0xd4>
  3b3fe8:	e59f70c8 	ldr	r7, [pc, #200]	; 3b40b8 <_ZN9GS3DStuff12forceDespawnEi+0xd8>
  3b3fec:	e1a04000 	mov	r4, r0
  3b3ff0:	e08f6006 	add	r6, pc, r6
  3b3ff4:	e3a01000 	mov	r1, #0	; 0x0
  3b3ff8:	e7963007 	ldr	r3, [r6, r7]
  3b3ffc:	e5930000 	ldr	r0, [r3]
  3b4000:	eb08a736 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  3b4004:	e59f30b0 	ldr	r3, [pc, #176]	; 3b40bc <_ZN9GS3DStuff12forceDespawnEi+0xdc>
  3b4008:	e7963003 	ldr	r3, [r6, r3]
  3b400c:	e5935000 	ldr	r5, [r3]
  3b4010:	e2508000 	subs	r8, r0, #0	; 0x0
  3b4014:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  3b4018:	e598304c 	ldr	r3, [r8, #76]
  3b401c:	e5933010 	ldr	r3, [r3, #16]
  3b4020:	e1540003 	cmp	r4, r3
  3b4024:	0a000003 	beq	3b4038 <_ZN9GS3DStuff12forceDespawnEi+0x58>
  3b4028:	e5988014 	ldr	r8, [r8, #20]
  3b402c:	e3580000 	cmp	r8, #0	; 0x0
  3b4030:	1afffff8 	bne	3b4018 <_ZN9GS3DStuff12forceDespawnEi+0x38>
  3b4034:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3b4038:	e1a00008 	mov	r0, r8
  3b403c:	eb005e76 	bl	3cba1c <_ZNK11LevelObject7isActorEv>
  3b4040:	e3500000 	cmp	r0, #0	; 0x0
  3b4044:	0a000012 	beq	3b4094 <_ZN9GS3DStuff12forceDespawnEi+0xb4>
  3b4048:	e5983008 	ldr	r3, [r8, #8]
  3b404c:	e3130b02 	tst	r3, #2048	; 0x800
  3b4050:	0a00000f 	beq	3b4094 <_ZN9GS3DStuff12forceDespawnEi+0xb4>
  3b4054:	e595383c 	ldr	r3, [r5, #2108]
  3b4058:	e1580003 	cmp	r8, r3
  3b405c:	0afffff1 	beq	3b4028 <_ZN9GS3DStuff12forceDespawnEi+0x48>
  3b4060:	e5953770 	ldr	r3, [r5, #1904]
  3b4064:	e1530008 	cmp	r3, r8
  3b4068:	0affffee 	beq	3b4028 <_ZN9GS3DStuff12forceDespawnEi+0x48>
  3b406c:	e5953b8c 	ldr	r3, [r5, #2956]
  3b4070:	e1530008 	cmp	r3, r8
  3b4074:	0affffeb 	beq	3b4028 <_ZN9GS3DStuff12forceDespawnEi+0x48>
  3b4078:	e7963007 	ldr	r3, [r6, r7]
  3b407c:	e1a01008 	mov	r1, r8
  3b4080:	e3a02000 	mov	r2, #0	; 0x0
  3b4084:	e5930000 	ldr	r0, [r3]
  3b4088:	eb08abe9 	bl	5df034 <_ZN17GameObjectManager7disableEP11LevelObjectb>
  3b408c:	e1a08000 	mov	r8, r0
  3b4090:	eaffffe5 	b	3b402c <_ZN9GS3DStuff12forceDespawnEi+0x4c>
  3b4094:	e1a00008 	mov	r0, r8
  3b4098:	eb005e5f 	bl	3cba1c <_ZNK11LevelObject7isActorEv>
  3b409c:	e3500000 	cmp	r0, #0	; 0x0
  3b40a0:	1affffe0 	bne	3b4028 <_ZN9GS3DStuff12forceDespawnEi+0x48>
  3b40a4:	e5983008 	ldr	r3, [r8, #8]
  3b40a8:	e3130e89 	tst	r3, #2192	; 0x890
  3b40ac:	0affffdd 	beq	3b4028 <_ZN9GS3DStuff12forceDespawnEi+0x48>
  3b40b0:	eaffffe7 	b	3b4054 <_ZN9GS3DStuff12forceDespawnEi+0x74>
  3b40b4:	00ad14b4 	.word	0x00ad14b4
  3b40b8:	00002574 	.word	0x00002574
  3b40bc:	00003748 	.word	0x00003748
