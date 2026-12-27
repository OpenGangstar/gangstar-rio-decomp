/* _ZN7GasTank7OnEventEN10GameObject5EventEPv
 * GasTank::OnEvent(GameObject::Event, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2270
 * Address: 0x004f7d68  Size: 0x138
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GasTank
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2270
 * Status: analysis listing
 */

004f7d68 <_ZN7GasTank7OnEventEN10GameObject5EventEPv>:
  4f7d68:	e3510004 	cmp	r1, #4	; 0x4
  4f7d6c:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4f7d70:	e1a04000 	mov	r4, r0
  4f7d74:	e24dd054 	sub	sp, sp, #84	; 0x54
  4f7d78:	0a000001 	beq	4f7d84 <_ZN7GasTank7OnEventEN10GameObject5EventEPv+0x1c>
  4f7d7c:	e28dd054 	add	sp, sp, #84	; 0x54
  4f7d80:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4f7d84:	e5903100 	ldr	r3, [r0, #256]
  4f7d88:	e3530000 	cmp	r3, #0	; 0x0
  4f7d8c:	0a00000b 	beq	4f7dc0 <_ZN7GasTank7OnEventEN10GameObject5EventEPv+0x58>
  4f7d90:	e1a00003 	mov	r0, r3
  4f7d94:	e3a01000 	mov	r1, #0	; 0x0
  4f7d98:	e5933000 	ldr	r3, [r3]
  4f7d9c:	e1a0e00f 	mov	lr, pc
  4f7da0:	e593f044 	ldr	pc, [r3, #68]
  4f7da4:	e5943100 	ldr	r3, [r4, #256]
  4f7da8:	e59f10e8 	ldr	r1, [pc, #232]	; 4f7e98 <_ZN7GasTank7OnEventEN10GameObject5EventEPv+0x130>
  4f7dac:	e1a00003 	mov	r0, r3
  4f7db0:	e08f1001 	add	r1, pc, r1
  4f7db4:	e5933000 	ldr	r3, [r3]
  4f7db8:	e1a0e00f 	mov	lr, pc
  4f7dbc:	e593f018 	ldr	pc, [r3, #24]
  4f7dc0:	e59430b4 	ldr	r3, [r4, #180]
  4f7dc4:	e3130801 	tst	r3, #65536	; 0x10000
  4f7dc8:	1a000028 	bne	4f7e70 <_ZN7GasTank7OnEventEN10GameObject5EventEPv+0x108>
  4f7dcc:	ebfa63d7 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4f7dd0:	e28d7044 	add	r7, sp, #68	; 0x44
  4f7dd4:	e1a01004 	mov	r1, r4
  4f7dd8:	e5943000 	ldr	r3, [r4]
  4f7ddc:	e28d6010 	add	r6, sp, #16	; 0x10
  4f7de0:	e1a05000 	mov	r5, r0
  4f7de4:	e1a00007 	mov	r0, r7
  4f7de8:	e1a0e00f 	mov	lr, pc
  4f7dec:	e593f06c 	ldr	pc, [r3, #108]
  4f7df0:	e59f20a4 	ldr	r2, [pc, #164]	; 4f7e9c <_ZN7GasTank7OnEventEN10GameObject5EventEPv+0x134>
  4f7df4:	e1a03007 	mov	r3, r7
  4f7df8:	e1a01005 	mov	r1, r5
  4f7dfc:	e08f2002 	add	r2, pc, r2
  4f7e00:	e1a00006 	mov	r0, r6
  4f7e04:	eddf7a22 	flds	s15, [pc, #136]
  4f7e08:	e28d5038 	add	r5, sp, #56	; 0x38
  4f7e0c:	edcd7a02 	fsts	s15, [sp, #8]
  4f7e10:	e3a0c000 	mov	ip, #0	; 0x0
  4f7e14:	e58dc000 	str	ip, [sp]
  4f7e18:	e3a0c001 	mov	ip, #1	; 0x1
  4f7e1c:	e58dc004 	str	ip, [sp, #4]
  4f7e20:	eb009510 	bl	51d268 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x23ac>
  4f7e24:	e1a00006 	mov	r0, r6
  4f7e28:	eb108272 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4f7e2c:	e1a00005 	mov	r0, r5
  4f7e30:	e1a01004 	mov	r1, r4
  4f7e34:	e5943000 	ldr	r3, [r4]
  4f7e38:	e1a0e00f 	mov	lr, pc
  4f7e3c:	e593f06c 	ldr	pc, [r3, #108]
  4f7e40:	edd47a42 	flds	s15, [r4, #264]
  4f7e44:	eef87ae7 	fsitos	s15, s15
  4f7e48:	e594c10c 	ldr	ip, [r4, #268]
  4f7e4c:	e1a00004 	mov	r0, r4
  4f7e50:	e1a02005 	mov	r2, r5
  4f7e54:	e1a01004 	mov	r1, r4
  4f7e58:	e58dc000 	str	ip, [sp]
  4f7e5c:	e3e0c000 	mvn	ip, #0	; 0x0
  4f7e60:	e58dc004 	str	ip, [sp, #4]
  4f7e64:	ee173a90 	fmrs	r3, s15
  4f7e68:	ebfd2bc7 	bl	442d8c <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfii>
  4f7e6c:	eaffffc2 	b	4f7d7c <_ZN7GasTank7OnEventEN10GameObject5EventEPv+0x14>
  4f7e70:	e3a01000 	mov	r1, #0	; 0x0
  4f7e74:	e3a02001 	mov	r2, #1	; 0x1
  4f7e78:	e5943000 	ldr	r3, [r4]
  4f7e7c:	e1a00004 	mov	r0, r4
  4f7e80:	e1a0e00f 	mov	lr, pc
  4f7e84:	e593f144 	ldr	pc, [r3, #324]
  4f7e88:	ebfa6364 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  4f7e8c:	eb017476 	bl	55506c <_ZN13ScriptManager12taggedKilledEv>
  4f7e90:	eaffffcd 	b	4f7dcc <_ZN7GasTank7OnEventEN10GameObject5EventEPv+0x64>
  4f7e94:	00000000 	.word	0x00000000
  4f7e98:	0084bedc 	.word	0x0084bedc
  4f7e9c:	0084be84 	.word	0x0084be84
