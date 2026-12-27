/* _ZN6Player16clearGotoVehicleEv
 * Player::clearGotoVehicle()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22248
 * Address: 0x004b5c58  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 22248
 * Status: analysis listing
 */

004b5c58 <_ZN6Player16clearGotoVehicleEv>:
  4b5c58:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4b5c5c:	e30058b8 	movw	r5, #2232	; 0x8b8
  4b5c60:	e590c670 	ldr	ip, [r0, #1648]
  4b5c64:	e1a04000 	mov	r4, r0
  4b5c68:	e18080d5 	ldrd	r8, [r0, r5]
  4b5c6c:	e3e06000 	mvn	r6, #0	; 0x0
  4b5c70:	e3e07004 	mvn	r7, #4	; 0x4
  4b5c74:	e3e03000 	mvn	r3, #0	; 0x0
  4b5c78:	e3ccc002 	bic	ip, ip, #2	; 0x2
  4b5c7c:	e5803704 	str	r3, [r0, #1796]
  4b5c80:	e0082006 	and	r2, r8, r6
  4b5c84:	e0093007 	and	r3, r9, r7
  4b5c88:	e580c670 	str	ip, [r0, #1648]
  4b5c8c:	e3a01000 	mov	r1, #0	; 0x0
  4b5c90:	e18020f5 	strd	r2, [r0, r5]
  4b5c94:	eb03783c 	bl	593d8c <_ZN9Character14hasDestinationEb>
  4b5c98:	e5943884 	ldr	r3, [r4, #2180]
  4b5c9c:	e3530000 	cmp	r3, #0	; 0x0
  4b5ca0:	0a000006 	beq	4b5cc0 <_ZN6Player16clearGotoVehicleEv+0x68>
  4b5ca4:	e18460d5 	ldrd	r6, [r4, r5]
  4b5ca8:	e3a00c01 	mov	r0, #256	; 0x100
  4b5cac:	e3a01000 	mov	r1, #0	; 0x0
  4b5cb0:	e0062000 	and	r2, r6, r0
  4b5cb4:	e0073001 	and	r3, r7, r1
  4b5cb8:	e3520c01 	cmp	r2, #256	; 0x100
  4b5cbc:	0a000006 	beq	4b5cdc <_ZN6Player16clearGotoVehicleEv+0x84>
  4b5cc0:	e3a01000 	mov	r1, #0	; 0x0
  4b5cc4:	e1a00004 	mov	r0, r4
  4b5cc8:	e5943000 	ldr	r3, [r4]
  4b5ccc:	e1a02001 	mov	r2, r1
  4b5cd0:	e1a0e00f 	mov	lr, pc
  4b5cd4:	e593f18c 	ldr	pc, [r3, #396]
  4b5cd8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4b5cdc:	e3530000 	cmp	r3, #0	; 0x0
  4b5ce0:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  4b5ce4:	eafffff5 	b	4b5cc0 <_ZN6Player16clearGotoVehicleEv+0x68>
