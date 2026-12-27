/* _ZNK9Character10isInTurretEv
 * Character::isInTurret() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24902
 * Address: 0x005922cc  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 24902
 * Status: analysis listing
 */

005922cc <_ZNK9Character10isInTurretEv>:
  5922cc:	e92d43d0 	push	{r4, r6, r7, r8, r9, lr}
  5922d0:	e5903884 	ldr	r3, [r0, #2180]
  5922d4:	e1a04000 	mov	r4, r0
  5922d8:	e3530000 	cmp	r3, #0	; 0x0
  5922dc:	0a000007 	beq	592300 <_ZNK9Character10isInTurretEv+0x34>
  5922e0:	e30038b8 	movw	r3, #2232	; 0x8b8
  5922e4:	e3a06c01 	mov	r6, #256	; 0x100
  5922e8:	e3a07000 	mov	r7, #0	; 0x0
  5922ec:	e18080d3 	ldrd	r8, [r0, r3]
  5922f0:	e0082006 	and	r2, r8, r6
  5922f4:	e0093007 	and	r3, r9, r7
  5922f8:	e3520c01 	cmp	r2, #256	; 0x100
  5922fc:	0a000001 	beq	592308 <_ZNK9Character10isInTurretEv+0x3c>
  592300:	e3a00000 	mov	r0, #0	; 0x0
  592304:	e8bd83d0 	pop	{r4, r6, r7, r8, r9, pc}
  592308:	e3530000 	cmp	r3, #0	; 0x0
  59230c:	1afffffb 	bne	592300 <_ZNK9Character10isInTurretEv+0x34>
  592310:	e5903708 	ldr	r3, [r0, #1800]
  592314:	e3730001 	cmn	r3, #1	; 0x1
  592318:	0afffff8 	beq	592300 <_ZNK9Character10isInTurretEv+0x34>
  59231c:	e5903000 	ldr	r3, [r0]
  592320:	e1a0e00f 	mov	lr, pc
  592324:	e593f140 	ldr	pc, [r3, #320]
  592328:	e5943708 	ldr	r3, [r4, #1800]
  59232c:	e3530000 	cmp	r3, #0	; 0x0
  592330:	bafffff2 	blt	592300 <_ZNK9Character10isInTurretEv+0x34>
  592334:	e59027d0 	ldr	r2, [r0, #2000]
  592338:	e1530002 	cmp	r3, r2
  59233c:	aaffffef 	bge	592300 <_ZNK9Character10isInTurretEv+0x34>
  592340:	e59027dc 	ldr	r2, [r0, #2012]
  592344:	e0833103 	add	r3, r3, r3, lsl #2
  592348:	e0823103 	add	r3, r2, r3, lsl #2
  59234c:	e5d30010 	ldrb	r0, [r3, #16]
  592350:	e8bd83d0 	pop	{r4, r6, r7, r8, r9, pc}
