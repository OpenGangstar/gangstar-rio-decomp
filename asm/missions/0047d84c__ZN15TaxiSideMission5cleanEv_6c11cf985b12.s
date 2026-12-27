/* _ZN15TaxiSideMission5cleanEv
 * TaxiSideMission::clean()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25570
 * Address: 0x0047d84c  Size: 0x9c
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:TaxiSideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25570
 * Status: analysis listing
 */

0047d84c <_ZN15TaxiSideMission5cleanEv>:
  47d84c:	e92d43d0 	push	{r4, r6, r7, r8, r9, lr}
  47d850:	e1a04000 	mov	r4, r0
  47d854:	e2800028 	add	r0, r0, #40	; 0x28
  47d858:	ebfff7ae 	bl	47b718 <_ZN11SideMission16removeCheckpointERP10Checkpoint>
  47d85c:	e5943018 	ldr	r3, [r4, #24]
  47d860:	e3530000 	cmp	r3, #0	; 0x0
  47d864:	08bd83d0 	popeq	{r4, r6, r7, r8, r9, pc}
  47d868:	e30028b8 	movw	r2, #2232	; 0x8b8
  47d86c:	e3a00c01 	mov	r0, #256	; 0x100
  47d870:	e3a01000 	mov	r1, #0	; 0x0
  47d874:	e18380d2 	ldrd	r8, [r3, r2]
  47d878:	e0086000 	and	r6, r8, r0
  47d87c:	e0097001 	and	r7, r9, r1
  47d880:	e3560c01 	cmp	r6, #256	; 0x100
  47d884:	0a00000a 	beq	47d8b4 <_ZN15TaxiSideMission5cleanEv+0x68>
  47d888:	e5930008 	ldr	r0, [r3, #8]
  47d88c:	e3a01078 	mov	r1, #120	; 0x78
  47d890:	e3a02000 	mov	r2, #0	; 0x0
  47d894:	e3800080 	orr	r0, r0, #128	; 0x80
  47d898:	e5830008 	str	r0, [r3, #8]
  47d89c:	e5943018 	ldr	r3, [r4, #24]
  47d8a0:	e1a00003 	mov	r0, r3
  47d8a4:	e5933000 	ldr	r3, [r3]
  47d8a8:	e1a0e00f 	mov	lr, pc
  47d8ac:	e593f028 	ldr	pc, [r3, #40]
  47d8b0:	e8bd83d0 	pop	{r4, r6, r7, r8, r9, pc}
  47d8b4:	e3570000 	cmp	r7, #0	; 0x0
  47d8b8:	1afffff2 	bne	47d888 <_ZN15TaxiSideMission5cleanEv+0x3c>
  47d8bc:	e5932708 	ldr	r2, [r3, #1800]
  47d8c0:	e3520000 	cmp	r2, #0	; 0x0
  47d8c4:	daffffef 	ble	47d888 <_ZN15TaxiSideMission5cleanEv+0x3c>
  47d8c8:	e1a00003 	mov	r0, r3
  47d8cc:	e1a02007 	mov	r2, r7
  47d8d0:	e5933000 	ldr	r3, [r3]
  47d8d4:	e3a01001 	mov	r1, #1	; 0x1
  47d8d8:	e1a0e00f 	mov	lr, pc
  47d8dc:	e593f1e8 	ldr	pc, [r3, #488]
  47d8e0:	e5943018 	ldr	r3, [r4, #24]
  47d8e4:	eaffffe7 	b	47d888 <_ZN15TaxiSideMission5cleanEv+0x3c>
