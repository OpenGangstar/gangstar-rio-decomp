/* _ZN9Character14setDestinationEi
 * Character::setDestination(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22533
 * Address: 0x005759bc  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 22533
 * Status: analysis listing
 */

005759bc <_ZN9Character14setDestinationEi>:
  5759bc:	e92d4030 	push	{r4, r5, lr}
  5759c0:	e1a04001 	mov	r4, r1
  5759c4:	e24dd024 	sub	sp, sp, #36	; 0x24
  5759c8:	e3a01000 	mov	r1, #0	; 0x0
  5759cc:	e1a05000 	mov	r5, r0
  5759d0:	eb00001e 	bl	575a50 <_ZN9Character16aiSetDestinationEP11LevelObject>
  5759d4:	e354000b 	cmp	r4, #11	; 0xb
  5759d8:	0a000003 	beq	5759ec <_ZN9Character14setDestinationEi+0x30>
  5759dc:	e354000f 	cmp	r4, #15	; 0xf
  5759e0:	0a00000d 	beq	575a1c <_ZN9Character14setDestinationEi+0x60>
  5759e4:	e28dd024 	add	sp, sp, #36	; 0x24
  5759e8:	e8bd8030 	pop	{r4, r5, pc}
  5759ec:	e1a00005 	mov	r0, r5
  5759f0:	eb007923 	bl	593e84 <_ZNK9Character25hasTargetLastKnowPositionEv>
  5759f4:	e3500000 	cmp	r0, #0	; 0x0
  5759f8:	0afffff9 	beq	5759e4 <_ZN9Character14setDestinationEi+0x28>
  5759fc:	e28d4008 	add	r4, sp, #8	; 0x8
  575a00:	e1a01005 	mov	r1, r5
  575a04:	e1a00004 	mov	r0, r4
  575a08:	eb0078ed 	bl	593dc4 <_ZNK9Character25getTargetLastKnowPositionEv>
  575a0c:	e1a00005 	mov	r0, r5
  575a10:	e1a01004 	mov	r1, r4
  575a14:	e3a02064 	mov	r2, #100	; 0x64
  575a18:	ea000006 	b	575a38 <_ZN9Character14setDestinationEi+0x7c>
  575a1c:	e28d4014 	add	r4, sp, #20	; 0x14
  575a20:	e1a01005 	mov	r1, r5
  575a24:	e1a00004 	mov	r0, r4
  575a28:	ebffdae9 	bl	56c5d4 <_ZNK9Character19getCoverDestinationEv>
  575a2c:	e1a00005 	mov	r0, r5
  575a30:	e1a01004 	mov	r1, r4
  575a34:	e3a0201f 	mov	r2, #31	; 0x1f
  575a38:	e3a03001 	mov	r3, #1	; 0x1
  575a3c:	e3a0c000 	mov	ip, #0	; 0x0
  575a40:	e58dc004 	str	ip, [sp, #4]
  575a44:	e58dc000 	str	ip, [sp]
  575a48:	ebffee29 	bl	5712f4 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEibbb>
  575a4c:	eaffffe4 	b	5759e4 <_ZN9Character14setDestinationEi+0x28>
