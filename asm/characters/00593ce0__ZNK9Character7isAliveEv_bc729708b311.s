/* _ZNK9Character7isAliveEv
 * Character::isAlive() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25723
 * Address: 0x00593ce0  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 25723
 * Status: analysis listing
 */

00593ce0 <_ZNK9Character7isAliveEv>:
  593ce0:	e92d40d0 	push	{r4, r6, r7, lr}
  593ce4:	e1a04000 	mov	r4, r0
  593ce8:	ebf8eab5 	bl	3ce7c4 <_ZNK11LevelObject7isAliveEv>
  593cec:	e3500000 	cmp	r0, #0	; 0x0
  593cf0:	08bd80d0 	popeq	{r4, r6, r7, pc}
  593cf4:	e30038b8 	movw	r3, #2232	; 0x8b8
  593cf8:	e3a06a02 	mov	r6, #8192	; 0x2000
  593cfc:	e3a07000 	mov	r7, #0	; 0x0
  593d00:	e18400d3 	ldrd	r0, [r4, r3]
  593d04:	e0002006 	and	r2, r0, r6
  593d08:	e0013007 	and	r3, r1, r7
  593d0c:	e3520a02 	cmp	r2, #8192	; 0x2000
  593d10:	0a000001 	beq	593d1c <_ZNK9Character7isAliveEv+0x3c>
  593d14:	e3a00001 	mov	r0, #1	; 0x1
  593d18:	e8bd80d0 	pop	{r4, r6, r7, pc}
  593d1c:	e3530000 	cmp	r3, #0	; 0x0
  593d20:	1afffffb 	bne	593d14 <_ZNK9Character7isAliveEv+0x34>
  593d24:	e3a06a01 	mov	r6, #4096	; 0x1000
  593d28:	e3a07000 	mov	r7, #0	; 0x0
  593d2c:	e0002006 	and	r2, r0, r6
  593d30:	e0013007 	and	r3, r1, r7
  593d34:	e3520a01 	cmp	r2, #4096	; 0x1000
  593d38:	0a000004 	beq	593d50 <_ZNK9Character7isAliveEv+0x70>
  593d3c:	e1a00004 	mov	r0, r4
  593d40:	e5943000 	ldr	r3, [r4]
  593d44:	e1a0e00f 	mov	lr, pc
  593d48:	e593f184 	ldr	pc, [r3, #388]
  593d4c:	e8bd80d0 	pop	{r4, r6, r7, pc}
  593d50:	e3530000 	cmp	r3, #0	; 0x0
  593d54:	0affffee 	beq	593d14 <_ZNK9Character7isAliveEv+0x34>
  593d58:	eafffff7 	b	593d3c <_ZNK9Character7isAliveEv+0x5c>
