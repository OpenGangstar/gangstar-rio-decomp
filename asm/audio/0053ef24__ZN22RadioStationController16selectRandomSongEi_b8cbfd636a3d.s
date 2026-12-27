/* _ZN22RadioStationController16selectRandomSongEi
 * RadioStationController::selectRandomSong(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16391
 * Address: 0x0053ef24  Size: 0x148
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:RadioStationController; source candidate from embedded path
 * Source file candidate: RadioStationController.cpp
 * Section: .text
 * Alias symbol indices: 16391
 * Status: analysis listing
 */

0053ef24 <_ZN22RadioStationController16selectRandomSongEi>:
  53ef24:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  53ef28:	e081a081 	add	sl, r1, r1, lsl #1
  53ef2c:	e5908020 	ldr	r8, [r0, #32]
  53ef30:	e1a06000 	mov	r6, r0
  53ef34:	e1a0418a 	lsl	r4, sl, #3
  53ef38:	e0885004 	add	r5, r8, r4
  53ef3c:	e798318a 	ldr	r3, [r8, sl, lsl #3]
  53ef40:	e5959004 	ldr	r9, [r5, #4]
  53ef44:	e0639009 	rsb	r9, r3, r9
  53ef48:	e1b09149 	asrs	r9, r9, #2
  53ef4c:	11a07281 	lslne	r7, r1, #5
  53ef50:	0a000027 	beq	53eff4 <_ZN22RadioStationController16selectRandomSongEi+0xd0>
  53ef54:	eb0b720a 	bl	81b784 <_ZN6glitch2os10Randomizer4randEv>
  53ef58:	e798418a 	ldr	r4, [r8, sl, lsl #3]
  53ef5c:	e5959004 	ldr	r9, [r5, #4]
  53ef60:	e0649009 	rsb	r9, r4, r9
  53ef64:	e1a09149 	asr	r9, r9, #2
  53ef68:	e1a01009 	mov	r1, r9
  53ef6c:	e2499001 	sub	r9, r9, #1	; 0x1
  53ef70:	ebf90968 	bl	381518 <__aeabi_uidivmod>
  53ef74:	e596302c 	ldr	r3, [r6, #44]
  53ef78:	e0837007 	add	r7, r3, r7
  53ef7c:	e597300c 	ldr	r3, [r7, #12]
  53ef80:	e7942101 	ldr	r2, [r4, r1, lsl #2]
  53ef84:	e1510009 	cmp	r1, r9
  53ef88:	e7936102 	ldr	r6, [r3, r2, lsl #2]
  53ef8c:	2a000013 	bcs	53efe0 <_ZN22RadioStationController16selectRandomSongEi+0xbc>
  53ef90:	e2812001 	add	r2, r1, #1	; 0x1
  53ef94:	e1a03001 	mov	r3, r1
  53ef98:	e1a02102 	lsl	r2, r2, #2
  53ef9c:	e794c002 	ldr	ip, [r4, r2]
  53efa0:	e1a00101 	lsl	r0, r1, #2
  53efa4:	e2833001 	add	r3, r3, #1	; 0x1
  53efa8:	e2822004 	add	r2, r2, #4	; 0x4
  53efac:	e1a01003 	mov	r1, r3
  53efb0:	e784c000 	str	ip, [r4, r0]
  53efb4:	e8951001 	ldm	r5, {r0, ip}
  53efb8:	e1a04000 	mov	r4, r0
  53efbc:	e060000c 	rsb	r0, r0, ip
  53efc0:	e1a00140 	asr	r0, r0, #2
  53efc4:	e2400001 	sub	r0, r0, #1	; 0x1
  53efc8:	e1500003 	cmp	r0, r3
  53efcc:	8afffff2 	bhi	53ef9c <_ZN22RadioStationController16selectRandomSongEi+0x78>
  53efd0:	e798918a 	ldr	r9, [r8, sl, lsl #3]
  53efd4:	e069900c 	rsb	r9, r9, ip
  53efd8:	e1a09149 	asr	r9, r9, #2
  53efdc:	e2499001 	sub	r9, r9, #1	; 0x1
  53efe0:	e1a00005 	mov	r0, r5
  53efe4:	e1a01009 	mov	r1, r9
  53efe8:	eb003dc4 	bl	54e700 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x364>
  53efec:	e1a00006 	mov	r0, r6
  53eff0:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  53eff4:	e590302c 	ldr	r3, [r0, #44]
  53eff8:	e1a07281 	lsl	r7, r1, #5
  53effc:	e1a00005 	mov	r0, r5
  53f000:	e0833007 	add	r3, r3, r7
  53f004:	e593200c 	ldr	r2, [r3, #12]
  53f008:	e5931010 	ldr	r1, [r3, #16]
  53f00c:	e0621001 	rsb	r1, r2, r1
  53f010:	e1a01141 	asr	r1, r1, #2
  53f014:	eb003db9 	bl	54e700 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x364>
  53f018:	e596302c 	ldr	r3, [r6, #44]
  53f01c:	e0833007 	add	r3, r3, r7
  53f020:	e593200c 	ldr	r2, [r3, #12]
  53f024:	e5933010 	ldr	r3, [r3, #16]
  53f028:	e0623003 	rsb	r3, r2, r3
  53f02c:	e1b03123 	lsrs	r3, r3, #2
  53f030:	0affffc7 	beq	53ef54 <_ZN22RadioStationController16selectRandomSongEi+0x30>
  53f034:	e1a03009 	mov	r3, r9
  53f038:	e5962020 	ldr	r2, [r6, #32]
  53f03c:	e7922004 	ldr	r2, [r2, r4]
  53f040:	e7823109 	str	r3, [r2, r9, lsl #2]
  53f044:	e2833001 	add	r3, r3, #1	; 0x1
  53f048:	e596202c 	ldr	r2, [r6, #44]
  53f04c:	e1a09003 	mov	r9, r3
  53f050:	e0822007 	add	r2, r2, r7
  53f054:	e592100c 	ldr	r1, [r2, #12]
  53f058:	e5922010 	ldr	r2, [r2, #16]
  53f05c:	e0612002 	rsb	r2, r1, r2
  53f060:	e1530142 	cmp	r3, r2, asr #2
  53f064:	3afffff3 	bcc	53f038 <_ZN22RadioStationController16selectRandomSongEi+0x114>
  53f068:	eaffffb9 	b	53ef54 <_ZN22RadioStationController16selectRandomSongEi+0x30>
