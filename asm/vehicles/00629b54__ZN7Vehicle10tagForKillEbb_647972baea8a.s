/* _ZN7Vehicle10tagForKillEbb
 * Vehicle::tagForKill(bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11074
 * Address: 0x00629b54  Size: 0x13c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 11074
 * Status: analysis listing
 */

00629b54 <_ZN7Vehicle10tagForKillEbb>:
  629b54:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  629b58:	e2515000 	subs	r5, r1, #0	; 0x0
  629b5c:	e1a04000 	mov	r4, r0
  629b60:	0a00002e 	beq	629c20 <_ZN7Vehicle10tagForKillEbb+0xcc>
  629b64:	e5903008 	ldr	r3, [r0, #8]
  629b68:	e3520000 	cmp	r2, #0	; 0x0
  629b6c:	e5902518 	ldr	r2, [r0, #1304]
  629b70:	e3833004 	orr	r3, r3, #4	; 0x4
  629b74:	e5803008 	str	r3, [r0, #8]
  629b78:	e3822402 	orr	r2, r2, #33554432	; 0x2000000
  629b7c:	e5802518 	str	r2, [r0, #1304]
  629b80:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  629b84:	e3a01000 	mov	r1, #0	; 0x0
  629b88:	ebf6869c 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  629b8c:	e3a01001 	mov	r1, #1	; 0x1
  629b90:	e1a00004 	mov	r0, r4
  629b94:	e1a02001 	mov	r2, r1
  629b98:	ebf7da5a 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  629b9c:	ebf59b9a 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  629ba0:	e1a06000 	mov	r6, r0
  629ba4:	e1a05000 	mov	r5, r0
  629ba8:	e5b630fc 	ldr	r3, [r6, #252]!
  629bac:	e1530006 	cmp	r3, r6
  629bb0:	0a000006 	beq	629bd0 <_ZN7Vehicle10tagForKillEbb+0x7c>
  629bb4:	e5932008 	ldr	r2, [r3, #8]
  629bb8:	e1540002 	cmp	r4, r2
  629bbc:	0a000003 	beq	629bd0 <_ZN7Vehicle10tagForKillEbb+0x7c>
  629bc0:	e5933000 	ldr	r3, [r3]
  629bc4:	e1560003 	cmp	r6, r3
  629bc8:	1afffff9 	bne	629bb4 <_ZN7Vehicle10tagForKillEbb+0x60>
  629bcc:	e1a03006 	mov	r3, r6
  629bd0:	e1560003 	cmp	r6, r3
  629bd4:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  629bd8:	e1a00004 	mov	r0, r4
  629bdc:	ebf68432 	bl	3cacac <_ZNK11LevelObject10getMapIconEv>
  629be0:	e59580ec 	ldr	r8, [r5, #236]
  629be4:	e1a07000 	mov	r7, r0
  629be8:	e3a00018 	mov	r0, #24	; 0x18
  629bec:	ebf589dd 	bl	38c368 <_Z11CustomAllocj>
  629bf0:	e1a01006 	mov	r1, r6
  629bf4:	e3700008 	cmn	r0, #8	; 0x8
  629bf8:	15808010 	strne	r8, [r0, #16]
  629bfc:	13a03000 	movne	r3, #0	; 0x0
  629c00:	1580700c 	strne	r7, [r0, #12]
  629c04:	15803014 	strne	r3, [r0, #20]
  629c08:	15804008 	strne	r4, [r0, #8]
  629c0c:	eb184603 	bl	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  629c10:	e59530ec 	ldr	r3, [r5, #236]
  629c14:	e2833001 	add	r3, r3, #1	; 0x1
  629c18:	e58530ec 	str	r3, [r5, #236]
  629c1c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  629c20:	e5903518 	ldr	r3, [r0, #1304]
  629c24:	e3e01000 	mvn	r1, #0	; 0x0
  629c28:	e3c33402 	bic	r3, r3, #33554432	; 0x2000000
  629c2c:	e5803518 	str	r3, [r0, #1304]
  629c30:	ebf68672 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  629c34:	e1a00004 	mov	r0, r4
  629c38:	e1a01005 	mov	r1, r5
  629c3c:	e3a02001 	mov	r2, #1	; 0x1
  629c40:	ebf7da30 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  629c44:	ebf59b70 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  629c48:	e1a06000 	mov	r6, r0
  629c4c:	e5b670fc 	ldr	r7, [r6, #252]!
  629c50:	e1570006 	cmp	r7, r6
  629c54:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  629c58:	e5973008 	ldr	r3, [r7, #8]
  629c5c:	e5975000 	ldr	r5, [r7]
  629c60:	e1540003 	cmp	r4, r3
  629c64:	0a000003 	beq	629c78 <_ZN7Vehicle10tagForKillEbb+0x124>
  629c68:	e1560005 	cmp	r6, r5
  629c6c:	e1a07005 	mov	r7, r5
  629c70:	1afffff8 	bne	629c58 <_ZN7Vehicle10tagForKillEbb+0x104>
  629c74:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  629c78:	e1a00007 	mov	r0, r7
  629c7c:	eb1845ed 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  629c80:	e1a00007 	mov	r0, r7
  629c84:	e3a01000 	mov	r1, #0	; 0x0
  629c88:	ebf589bc 	bl	38c380 <_Z10CustomFreePvi>
  629c8c:	eafffff5 	b	629c68 <_ZN7Vehicle10tagForKillEbb+0x114>
