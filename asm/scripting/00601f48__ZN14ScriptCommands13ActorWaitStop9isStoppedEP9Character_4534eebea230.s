/* _ZN14ScriptCommands13ActorWaitStop9isStoppedEP9Character
 * ScriptCommands::ActorWaitStop::isStopped(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6637
 * Address: 0x00601f48  Size: 0x1f0
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 6637
 * Status: analysis listing
 */

00601f48 <_ZN14ScriptCommands13ActorWaitStop9isStoppedEP9Character>:
  601f48:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  601f4c:	e5903000 	ldr	r3, [r0]
  601f50:	e1a04000 	mov	r4, r0
  601f54:	e1a0e00f 	mov	lr, pc
  601f58:	e593f098 	ldr	pc, [r3, #152]
  601f5c:	e3500000 	cmp	r0, #0	; 0x0
  601f60:	13a00001 	movne	r0, #1	; 0x1
  601f64:	18bd87f0 	popne	{r4, r5, r6, r7, r8, r9, sl, pc}
  601f68:	e1a00004 	mov	r0, r4
  601f6c:	ebfda364 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  601f70:	e3500000 	cmp	r0, #0	; 0x0
  601f74:	0a000010 	beq	601fbc <_ZN14ScriptCommands13ActorWaitStop9isStoppedEP9Character+0x74>
  601f78:	e5943914 	ldr	r3, [r4, #2324]
  601f7c:	e3530000 	cmp	r3, #0	; 0x0
  601f80:	0a00000a 	beq	601fb0 <_ZN14ScriptCommands13ActorWaitStop9isStoppedEP9Character+0x68>
  601f84:	e5943000 	ldr	r3, [r4]
  601f88:	e1a00004 	mov	r0, r4
  601f8c:	e3a01078 	mov	r1, #120	; 0x78
  601f90:	e1a0e00f 	mov	lr, pc
  601f94:	e593f024 	ldr	pc, [r3, #36]
  601f98:	e3500000 	cmp	r0, #0	; 0x0
  601f9c:	0a000003 	beq	601fb0 <_ZN14ScriptCommands13ActorWaitStop9isStoppedEP9Character+0x68>
  601fa0:	e1a00004 	mov	r0, r4
  601fa4:	ebfdf1af 	bl	57e668 <_ZNK9Character9isStoppedEv>
  601fa8:	e3500000 	cmp	r0, #0	; 0x0
  601fac:	1a000033 	bne	602080 <_ZN14ScriptCommands13ActorWaitStop9isStoppedEP9Character+0x138>
  601fb0:	e1a00004 	mov	r0, r4
  601fb4:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  601fb8:	eafdf1aa 	b	57e668 <_ZNK9Character9isStoppedEv>
  601fbc:	e5943914 	ldr	r3, [r4, #2324]
  601fc0:	e3530000 	cmp	r3, #0	; 0x0
  601fc4:	0a00004a 	beq	6020f4 <_ZN14ScriptCommands13ActorWaitStop9isStoppedEP9Character+0x1ac>
  601fc8:	e5943918 	ldr	r3, [r4, #2328]
  601fcc:	e3530000 	cmp	r3, #0	; 0x0
  601fd0:	0a00003d 	beq	6020cc <_ZN14ScriptCommands13ActorWaitStop9isStoppedEP9Character+0x184>
  601fd4:	e3a00000 	mov	r0, #0	; 0x0
  601fd8:	e5943884 	ldr	r3, [r4, #2180]
  601fdc:	e3530000 	cmp	r3, #0	; 0x0
  601fe0:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  601fe4:	e30038b8 	movw	r3, #2232	; 0x8b8
  601fe8:	e3a08c01 	mov	r8, #256	; 0x100
  601fec:	e3a09000 	mov	r9, #0	; 0x0
  601ff0:	e18320d4 	ldrd	r2, [r3, r4]
  601ff4:	e0026008 	and	r6, r2, r8
  601ff8:	e0037009 	and	r7, r3, r9
  601ffc:	e3560c01 	cmp	r6, #256	; 0x100
  602000:	18bd87f0 	popne	{r4, r5, r6, r7, r8, r9, sl, pc}
  602004:	e3570000 	cmp	r7, #0	; 0x0
  602008:	18bd87f0 	popne	{r4, r5, r6, r7, r8, r9, sl, pc}
  60200c:	e3500000 	cmp	r0, #0	; 0x0
  602010:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  602014:	e3a08502 	mov	r8, #8388608	; 0x800000
  602018:	e3a09000 	mov	r9, #0	; 0x0
  60201c:	e0026008 	and	r6, r2, r8
  602020:	e0037009 	and	r7, r3, r9
  602024:	e3560502 	cmp	r6, #8388608	; 0x800000
  602028:	18bd87f0 	popne	{r4, r5, r6, r7, r8, r9, sl, pc}
  60202c:	e3570000 	cmp	r7, #0	; 0x0
  602030:	18bd87f0 	popne	{r4, r5, r6, r7, r8, r9, sl, pc}
  602034:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  602038:	e1a00004 	mov	r0, r4
  60203c:	e5943000 	ldr	r3, [r4]
  602040:	e1a0e00f 	mov	lr, pc
  602044:	e593f10c 	ldr	pc, [r3, #268]
  602048:	e5943000 	ldr	r3, [r4]
  60204c:	e1a00004 	mov	r0, r4
  602050:	e1a0e00f 	mov	lr, pc
  602054:	e593f140 	ldr	pc, [r3, #320]
  602058:	e5903000 	ldr	r3, [r0]
  60205c:	e1a0e00f 	mov	lr, pc
  602060:	e593f0a0 	ldr	pc, [r3, #160]
  602064:	eef77a00 	fconsts	s15, #112
  602068:	ee070a10 	fmsr	s14, r0
  60206c:	eeb47ae7 	fcmpes	s14, s15
  602070:	eef1fa10 	fmstat
  602074:	53a00000 	movpl	r0, #0	; 0x0
  602078:	43a00001 	movmi	r0, #1	; 0x1
  60207c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  602080:	e1a00004 	mov	r0, r4
  602084:	ebfd9f2b 	bl	569d38 <_ZNK9Character15hasNextWaypointEv>
  602088:	e2505000 	subs	r5, r0, #0	; 0x0
  60208c:	1affffc7 	bne	601fb0 <_ZN14ScriptCommands13ActorWaitStop9isStoppedEP9Character+0x68>
  602090:	e1a00004 	mov	r0, r4
  602094:	ebfd9eb2 	bl	569b64 <_ZN9Character15clearFollowPathEv>
  602098:	e3a01000 	mov	r1, #0	; 0x0
  60209c:	e1a00004 	mov	r0, r4
  6020a0:	e5943000 	ldr	r3, [r4]
  6020a4:	e1a02001 	mov	r2, r1
  6020a8:	e1a0e00f 	mov	lr, pc
  6020ac:	e593f18c 	ldr	pc, [r3, #396]
  6020b0:	e1a02005 	mov	r2, r5
  6020b4:	e5943000 	ldr	r3, [r4]
  6020b8:	e1a00004 	mov	r0, r4
  6020bc:	e3a0104b 	mov	r1, #75	; 0x4b
  6020c0:	e1a0e00f 	mov	lr, pc
  6020c4:	e593f028 	ldr	pc, [r3, #40]
  6020c8:	eaffffb8 	b	601fb0 <_ZN14ScriptCommands13ActorWaitStop9isStoppedEP9Character+0x68>
  6020cc:	e1a00004 	mov	r0, r4
  6020d0:	ebfdf164 	bl	57e668 <_ZNK9Character9isStoppedEv>
  6020d4:	e3500000 	cmp	r0, #0	; 0x0
  6020d8:	0affffbd 	beq	601fd4 <_ZN14ScriptCommands13ActorWaitStop9isStoppedEP9Character+0x8c>
  6020dc:	e1a00004 	mov	r0, r4
  6020e0:	ebfd9f14 	bl	569d38 <_ZNK9Character15hasNextWaypointEv>
  6020e4:	e3500000 	cmp	r0, #0	; 0x0
  6020e8:	1affffb9 	bne	601fd4 <_ZN14ScriptCommands13ActorWaitStop9isStoppedEP9Character+0x8c>
  6020ec:	e3a00001 	mov	r0, #1	; 0x1
  6020f0:	eaffffb8 	b	601fd8 <_ZN14ScriptCommands13ActorWaitStop9isStoppedEP9Character+0x90>
  6020f4:	e5943918 	ldr	r3, [r4, #2328]
  6020f8:	e3530000 	cmp	r3, #0	; 0x0
  6020fc:	1affffb4 	bne	601fd4 <_ZN14ScriptCommands13ActorWaitStop9isStoppedEP9Character+0x8c>
  602100:	e1a00004 	mov	r0, r4
  602104:	ebfdf157 	bl	57e668 <_ZNK9Character9isStoppedEv>
  602108:	e3500000 	cmp	r0, #0	; 0x0
  60210c:	0affffb0 	beq	601fd4 <_ZN14ScriptCommands13ActorWaitStop9isStoppedEP9Character+0x8c>
  602110:	e1a00004 	mov	r0, r4
  602114:	ebfe4710 	bl	593d5c <_ZNK9Character14hasDestinationEv>
  602118:	e3500000 	cmp	r0, #0	; 0x0
  60211c:	0afffff2 	beq	6020ec <_ZN14ScriptCommands13ActorWaitStop9isStoppedEP9Character+0x1a4>
  602120:	e1a00004 	mov	r0, r4
  602124:	ebfe4527 	bl	5935c8 <_ZNK9Character21hasReachedDestinationEv>
  602128:	e3500000 	cmp	r0, #0	; 0x0
  60212c:	0affffa8 	beq	601fd4 <_ZN14ScriptCommands13ActorWaitStop9isStoppedEP9Character+0x8c>
  602130:	e3a00001 	mov	r0, #1	; 0x1
  602134:	eaffffa7 	b	601fd8 <_ZN14ScriptCommands13ActorWaitStop9isStoppedEP9Character+0x90>
