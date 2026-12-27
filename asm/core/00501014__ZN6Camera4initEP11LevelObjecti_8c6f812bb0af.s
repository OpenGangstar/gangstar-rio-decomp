/* _ZN6Camera4initEP11LevelObjecti
 * Camera::init(LevelObject*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15745
 * Address: 0x00501014  Size: 0x98
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Camera; source candidate from embedded path
 * Source file candidate: Camera.cpp
 * Section: .text
 * Alias symbol indices: 15745
 * Status: analysis listing
 */

00501014 <_ZN6Camera4initEP11LevelObjecti>:
  501014:	e92d4070 	push	{r4, r5, r6, lr}
  501018:	e1a04000 	mov	r4, r0
  50101c:	e24dd018 	sub	sp, sp, #24	; 0x18
  501020:	e1a05001 	mov	r5, r1
  501024:	e5841004 	str	r1, [r4, #4]
  501028:	ebfffff7 	bl	50100c <_ZNK6Camera13getPhysicAttrEv>
  50102c:	e3a01000 	mov	r1, #0	; 0x0
  501030:	e1a02001 	mov	r2, r1
  501034:	ebfb801f 	bl	3e10b8 <_ZN16PhysicAttributes13SetIsOnGroundEib>
  501038:	e5943004 	ldr	r3, [r4, #4]
  50103c:	e3530000 	cmp	r3, #0	; 0x0
  501040:	0a000016 	beq	5010a0 <_ZN6Camera4initEP11LevelObjecti+0x8c>
  501044:	e1a00004 	mov	r0, r4
  501048:	e28d600c 	add	r6, sp, #12	; 0xc
  50104c:	ebffffee 	bl	50100c <_ZNK6Camera13getPhysicAttrEv>
  501050:	e3a02000 	mov	r2, #0	; 0x0
  501054:	e1a03002 	mov	r3, r2
  501058:	e595102c 	ldr	r1, [r5, #44]
  50105c:	ebfb7fd0 	bl	3e0fa4 <_ZN16PhysicAttributes13SetPhysicInfoERKS_ii>
  501060:	e1a00004 	mov	r0, r4
  501064:	ebffffe8 	bl	50100c <_ZNK6Camera13getPhysicAttrEv>
  501068:	e1a01005 	mov	r1, r5
  50106c:	e5953000 	ldr	r3, [r5]
  501070:	e1a04000 	mov	r4, r0
  501074:	e1a00006 	mov	r0, r6
  501078:	e1a0e00f 	mov	lr, pc
  50107c:	e593f06c 	ldr	pc, [r3, #108]
  501080:	e3002000 	movw	r2, #0	; 0x0
  501084:	e1a00004 	mov	r0, r4
  501088:	e1a01006 	mov	r1, r6
  50108c:	e3442120 	movt	r2, #16672	; 0x4120
  501090:	e3a03000 	mov	r3, #0	; 0x0
  501094:	eddf7a03 	flds	s15, [pc, #12]
  501098:	edcd7a00 	fsts	s15, [sp]
  50109c:	ebfb57df 	bl	3d7020 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif>
  5010a0:	e28dd018 	add	sp, sp, #24	; 0x18
  5010a4:	e8bd8070 	pop	{r4, r5, r6, pc}
  5010a8:	00000000 	.word	0x00000000
