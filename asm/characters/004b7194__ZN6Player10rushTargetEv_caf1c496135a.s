/* _ZN6Player10rushTargetEv
 * Player::rushTarget()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4703
 * Address: 0x004b7194  Size: 0xa8
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 4703
 * Status: analysis listing
 */

004b7194 <_ZN6Player10rushTargetEv>:
  4b7194:	e92d4070 	push	{r4, r5, r6, lr}
  4b7198:	e24dd018 	sub	sp, sp, #24	; 0x18
  4b719c:	e1a04000 	mov	r4, r0
  4b71a0:	eb02ced7 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  4b71a4:	e3500000 	cmp	r0, #0	; 0x0
  4b71a8:	0a00000c 	beq	4b71e0 <_ZN6Player10rushTargetEv+0x4c>
  4b71ac:	e5943960 	ldr	r3, [r4, #2400]
  4b71b0:	e593204c 	ldr	r2, [r3, #76]
  4b71b4:	e5d22020 	ldrb	r2, [r2, #32]
  4b71b8:	e3520000 	cmp	r2, #0	; 0x0
  4b71bc:	0a000007 	beq	4b71e0 <_ZN6Player10rushTargetEv+0x4c>
  4b71c0:	e59425ac 	ldr	r2, [r4, #1452]
  4b71c4:	e3520000 	cmp	r2, #0	; 0x0
  4b71c8:	0a000004 	beq	4b71e0 <_ZN6Player10rushTargetEv+0x4c>
  4b71cc:	e5922020 	ldr	r2, [r2, #32]
  4b71d0:	e59220a4 	ldr	r2, [r2, #164]
  4b71d4:	e5922000 	ldr	r2, [r2]
  4b71d8:	e1530002 	cmp	r3, r2
  4b71dc:	0a000003 	beq	4b71f0 <_ZN6Player10rushTargetEv+0x5c>
  4b71e0:	e1a00004 	mov	r0, r4
  4b71e4:	eb0319a0 	bl	57d86c <_ZN9Character10rushTargetEv>
  4b71e8:	e28dd018 	add	sp, sp, #24	; 0x18
  4b71ec:	e8bd8070 	pop	{r4, r5, r6, pc}
  4b71f0:	e28d500c 	add	r5, sp, #12	; 0xc
  4b71f4:	e1a01003 	mov	r1, r3
  4b71f8:	e1a00005 	mov	r0, r5
  4b71fc:	e5933000 	ldr	r3, [r3]
  4b7200:	e1a0e00f 	mov	lr, pc
  4b7204:	e593f06c 	ldr	pc, [r3, #108]
  4b7208:	e1a00004 	mov	r0, r4
  4b720c:	e1a01005 	mov	r1, r5
  4b7210:	e1a0500d 	mov	r5, sp
  4b7214:	eb02e55a 	bl	570784 <_ZN9Character18setTurnTowardPointERKN6glitch4core8vector3dIfEE>
  4b7218:	e5943000 	ldr	r3, [r4]
  4b721c:	e1a0000d 	mov	r0, sp
  4b7220:	e1a01004 	mov	r1, r4
  4b7224:	e593607c 	ldr	r6, [r3, #124]
  4b7228:	eb02d4e9 	bl	56c5d4 <_ZNK9Character19getCoverDestinationEv>
  4b722c:	e1a00004 	mov	r0, r4
  4b7230:	e1a0100d 	mov	r1, sp
  4b7234:	e12fff36 	blx	r6
  4b7238:	eaffffea 	b	4b71e8 <_ZN6Player10rushTargetEv+0x54>
