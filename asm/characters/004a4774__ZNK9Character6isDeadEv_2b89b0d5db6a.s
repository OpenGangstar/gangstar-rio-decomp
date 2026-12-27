/* _ZNK9Character6isDeadEv
 * Character::isDead() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15847
 * Address: 0x004a4774  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 15847
 * Status: analysis listing
 */

004a4774 <_ZNK9Character6isDeadEv>:
  4a4774:	e30038b8 	movw	r3, #2232	; 0x8b8
  4a4778:	e92d00f0 	push	{r4, r5, r6, r7}
  4a477c:	e18320d0 	ldrd	r2, [r3, r0]
  4a4780:	e3a04a02 	mov	r4, #8192	; 0x2000
  4a4784:	e3a05000 	mov	r5, #0	; 0x0
  4a4788:	e0020004 	and	r0, r2, r4
  4a478c:	e0031005 	and	r1, r3, r5
  4a4790:	e3500a02 	cmp	r0, #8192	; 0x2000
  4a4794:	0a00000c 	beq	4a47cc <_ZNK9Character6isDeadEv+0x58>
  4a4798:	e3a06a01 	mov	r6, #4096	; 0x1000
  4a479c:	e3a07000 	mov	r7, #0	; 0x0
  4a47a0:	e0024006 	and	r4, r2, r6
  4a47a4:	e3a00000 	mov	r0, #0	; 0x0
  4a47a8:	e3540a01 	cmp	r4, #4096	; 0x1000
  4a47ac:	e0035007 	and	r5, r3, r7
  4a47b0:	0a000002 	beq	4a47c0 <_ZNK9Character6isDeadEv+0x4c>
  4a47b4:	e6ef0070 	uxtb	r0, r0
  4a47b8:	e8bd00f0 	pop	{r4, r5, r6, r7}
  4a47bc:	e12fff1e 	bx	lr
  4a47c0:	e3550000 	cmp	r5, #0	; 0x0
  4a47c4:	03a00001 	moveq	r0, #1	; 0x1
  4a47c8:	eafffff9 	b	4a47b4 <_ZNK9Character6isDeadEv+0x40>
  4a47cc:	e3510000 	cmp	r1, #0	; 0x0
  4a47d0:	03a00001 	moveq	r0, #1	; 0x1
  4a47d4:	0afffff7 	beq	4a47b8 <_ZNK9Character6isDeadEv+0x44>
  4a47d8:	eaffffee 	b	4a4798 <_ZNK9Character6isDeadEv+0x24>
