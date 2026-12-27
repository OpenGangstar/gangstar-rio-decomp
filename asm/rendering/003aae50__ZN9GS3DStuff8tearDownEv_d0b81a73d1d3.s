/* _ZN9GS3DStuff8tearDownEv
 * GS3DStuff::tearDown()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8903
 * Address: 0x003aae50  Size: 0x1a8
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 8903
 * Status: analysis listing
 */

003aae50 <_ZN9GS3DStuff8tearDownEv>:
  3aae50:	e92d4070 	push	{r4, r5, r6, lr}
  3aae54:	e59f417c 	ldr	r4, [pc, #380]	; 3aafd8 <_ZN9GS3DStuff8tearDownEv+0x188>
  3aae58:	eb0559ef 	bl	50161c <_ZN13CameraManager5cleanEv>
  3aae5c:	e59f6178 	ldr	r6, [pc, #376]	; 3aafdc <_ZN9GS3DStuff8tearDownEv+0x18c>
  3aae60:	e08f4004 	add	r4, pc, r4
  3aae64:	e7940006 	ldr	r0, [r4, r6]
  3aae68:	eb08cb9f 	bl	5ddcec <_ZN17GameObjectManager5ClearEv>
  3aae6c:	eb04127e 	bl	4af86c <_ZN6Player12DeletePlayerEv>
  3aae70:	e59f3168 	ldr	r3, [pc, #360]	; 3aafe0 <_ZN9GS3DStuff8tearDownEv+0x190>
  3aae74:	e7940003 	ldr	r0, [r4, r3]
  3aae78:	eb0449c6 	bl	4bd598 <_ZN8SpawnMgr22ClearAllSpawnInstancesEv>
  3aae7c:	eb00ea59 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  3aae80:	eb00ea97 	bl	3e58e4 <_ZN16SceneNodeManager8tearDownEv>
  3aae84:	eb029538 	bl	45036c <_ZN15BehaviorManager8tearDownEv>
  3aae88:	eb06403d 	bl	53af84 <_ZN19CharacterSFXManager14deleteInstanceEv>
  3aae8c:	eb09b9fe 	bl	61968c <_ZN7Vehicle13DoorsAndSeats14deleteInstanceEv>
  3aae90:	eb089d09 	bl	5d22bc <_ZN7DayTime6deinitEv>
  3aae94:	eb029738 	bl	450b7c <_ZN18WantedLevelManager13CleanInstanceEv>
  3aae98:	e59f3144 	ldr	r3, [pc, #324]	; 3aafe4 <_ZN9GS3DStuff8tearDownEv+0x194>
  3aae9c:	e7945003 	ldr	r5, [r4, r3]
  3aaea0:	e5953000 	ldr	r3, [r5]
  3aaea4:	e3530000 	cmp	r3, #0	; 0x0
  3aaea8:	0a00000c 	beq	3aaee0 <_ZN9GS3DStuff8tearDownEv+0x90>
  3aaeac:	e1a00003 	mov	r0, r3
  3aaeb0:	e5933000 	ldr	r3, [r3]
  3aaeb4:	e1a0e00f 	mov	lr, pc
  3aaeb8:	e593f07c 	ldr	pc, [r3, #124]
  3aaebc:	e5953000 	ldr	r3, [r5]
  3aaec0:	e3a02000 	mov	r2, #0	; 0x0
  3aaec4:	e5852000 	str	r2, [r5]
  3aaec8:	e1530002 	cmp	r3, r2
  3aaecc:	0a000003 	beq	3aaee0 <_ZN9GS3DStuff8tearDownEv+0x90>
  3aaed0:	e5932000 	ldr	r2, [r3]
  3aaed4:	e512000c 	ldr	r0, [r2, #-12]
  3aaed8:	e0830000 	add	r0, r3, r0
  3aaedc:	ebff79be 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3aaee0:	e59f3100 	ldr	r3, [pc, #256]	; 3aafe8 <_ZN9GS3DStuff8tearDownEv+0x198>
  3aaee4:	e7945003 	ldr	r5, [r4, r3]
  3aaee8:	e5953000 	ldr	r3, [r5]
  3aaeec:	e3530000 	cmp	r3, #0	; 0x0
  3aaef0:	0a00000c 	beq	3aaf28 <_ZN9GS3DStuff8tearDownEv+0xd8>
  3aaef4:	e1a00003 	mov	r0, r3
  3aaef8:	e5933000 	ldr	r3, [r3]
  3aaefc:	e1a0e00f 	mov	lr, pc
  3aaf00:	e593f07c 	ldr	pc, [r3, #124]
  3aaf04:	e5953000 	ldr	r3, [r5]
  3aaf08:	e3a02000 	mov	r2, #0	; 0x0
  3aaf0c:	e5852000 	str	r2, [r5]
  3aaf10:	e1530002 	cmp	r3, r2
  3aaf14:	0a000003 	beq	3aaf28 <_ZN9GS3DStuff8tearDownEv+0xd8>
  3aaf18:	e5932000 	ldr	r2, [r3]
  3aaf1c:	e512000c 	ldr	r0, [r2, #-12]
  3aaf20:	e0830000 	add	r0, r3, r0
  3aaf24:	ebff79ac 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3aaf28:	e59f50bc 	ldr	r5, [pc, #188]	; 3aafec <_ZN9GS3DStuff8tearDownEv+0x19c>
  3aaf2c:	eb00de11 	bl	3e2778 <_ZN16PhysicAttributes5CleanEv>
  3aaf30:	eb03e804 	bl	4a4f48 <_ZN4Lock5cleanEv>
  3aaf34:	eb0346fe 	bl	47cb34 <_ZN18SideMissionManager5cleanEv>
  3aaf38:	eb00d7df 	bl	3e0ebc <_ZN16PhysicAttributes10CleanWorldEv>
  3aaf3c:	ebff9737 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3aaf40:	eb06c093 	bl	55b194 <_ZN13ScriptManager7disableEv>
  3aaf44:	e7943005 	ldr	r3, [r4, r5]
  3aaf48:	e5933000 	ldr	r3, [r3]
  3aaf4c:	e3530000 	cmp	r3, #0	; 0x0
  3aaf50:	0a000003 	beq	3aaf64 <_ZN9GS3DStuff8tearDownEv+0x114>
  3aaf54:	e1a00003 	mov	r0, r3
  3aaf58:	e5933000 	ldr	r3, [r3]
  3aaf5c:	e1a0e00f 	mov	lr, pc
  3aaf60:	e593f004 	ldr	pc, [r3, #4]
  3aaf64:	e7943005 	ldr	r3, [r4, r5]
  3aaf68:	e3a02000 	mov	r2, #0	; 0x0
  3aaf6c:	e7940006 	ldr	r0, [r4, r6]
  3aaf70:	e5832000 	str	r2, [r3]
  3aaf74:	eb08bac9 	bl	5d9aa0 <_ZN17GameObjectManager14freeHighlightsEv>
  3aaf78:	e59f3070 	ldr	r3, [pc, #112]	; 3aaff0 <_ZN9GS3DStuff8tearDownEv+0x1a0>
  3aaf7c:	e7943003 	ldr	r3, [r4, r3]
  3aaf80:	e5933000 	ldr	r3, [r3]
  3aaf84:	e3530000 	cmp	r3, #0	; 0x0
  3aaf88:	0a000003 	beq	3aaf9c <_ZN9GS3DStuff8tearDownEv+0x14c>
  3aaf8c:	e1a00003 	mov	r0, r3
  3aaf90:	e5933000 	ldr	r3, [r3]
  3aaf94:	e1a0e00f 	mov	lr, pc
  3aaf98:	e593f004 	ldr	pc, [r3, #4]
  3aaf9c:	e59f6050 	ldr	r6, [pc, #80]	; 3aaff4 <_ZN9GS3DStuff8tearDownEv+0x1a4>
  3aafa0:	e7943006 	ldr	r3, [r4, r6]
  3aafa4:	e5935000 	ldr	r5, [r3]
  3aafa8:	e3550000 	cmp	r5, #0	; 0x0
  3aafac:	0a000004 	beq	3aafc4 <_ZN9GS3DStuff8tearDownEv+0x174>
  3aafb0:	e1a00005 	mov	r0, r5
  3aafb4:	eb0378ef 	bl	489378 <_ZN10EnvZoneMgrD1Ev>
  3aafb8:	e1a00005 	mov	r0, r5
  3aafbc:	ebff85a8 	bl	38c664 <_ZdlPv>
  3aafc0:	e7943006 	ldr	r3, [r4, r6]
  3aafc4:	e3a02000 	mov	r2, #0	; 0x0
  3aafc8:	e5832000 	str	r2, [r3]
  3aafcc:	eb08ea28 	bl	5e5874 <_ZN16AnimationManager14deleteInstanceEv>
  3aafd0:	e8bd4070 	pop	{r4, r5, r6, lr}
  3aafd4:	ea03042d 	b	46c090 <_Z14ClearMapTexMatv>
  3aafd8:	00ada644 	.word	0x00ada644
  3aafdc:	00003600 	.word	0x00003600
  3aafe0:	000029f4 	.word	0x000029f4
  3aafe4:	00000694 	.word	0x00000694
  3aafe8:	0000479c 	.word	0x0000479c
  3aafec:	0000335c 	.word	0x0000335c
  3aaff0:	00003d20 	.word	0x00003d20
  3aaff4:	00000e7c 	.word	0x00000e7c
