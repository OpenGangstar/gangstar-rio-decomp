/* _ZN18SideMissionManager5startEv
 * SideMissionManager::start()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29714
 * Address: 0x0047cbf4  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMissionManager; source candidate from embedded path
 * Source file candidate: SideMissionManager.cpp
 * Section: .text
 * Alias symbol indices: 29714
 * Status: analysis listing
 */

0047cbf4 <_ZN18SideMissionManager5startEv>:
  47cbf4:	e92d4070 	push	{r4, r5, r6, lr}
  47cbf8:	eb00010b 	bl	47d02c <_ZN18SideMissionManager18isMissionAvailableEv>
  47cbfc:	e3500000 	cmp	r0, #0	; 0x0
  47cc00:	08bd8070 	popeq	{r4, r5, r6, pc}
  47cc04:	e59f308c 	ldr	r3, [pc, #140]	; 47cc98 <_ZN18SideMissionManager5startEv+0xa4>
  47cc08:	e79f3003 	ldr	r3, [pc, r3]
  47cc0c:	e5933000 	ldr	r3, [r3]
  47cc10:	e3530002 	cmp	r3, #2	; 0x2
  47cc14:	18bd8070 	popne	{r4, r5, r6, pc}
  47cc18:	ebfc37b6 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  47cc1c:	e3a01000 	mov	r1, #0	; 0x0
  47cc20:	ebfe9dcc 	bl	424358 <_ZN11CHudManager13toggleRadioCBEb>
  47cc24:	e59f3070 	ldr	r3, [pc, #112]	; 47cc9c <_ZN18SideMissionManager5startEv+0xa8>
  47cc28:	e79f3003 	ldr	r3, [pc, r3]
  47cc2c:	e5933000 	ldr	r3, [r3]
  47cc30:	e1a00003 	mov	r0, r3
  47cc34:	e5933000 	ldr	r3, [r3]
  47cc38:	e1a0e00f 	mov	lr, pc
  47cc3c:	e593f140 	ldr	pc, [r3, #320]
  47cc40:	e2503000 	subs	r3, r0, #0	; 0x0
  47cc44:	0a000002 	beq	47cc54 <_ZN18SideMissionManager5startEv+0x60>
  47cc48:	e5933000 	ldr	r3, [r3]
  47cc4c:	e1a0e00f 	mov	lr, pc
  47cc50:	e593f108 	ldr	pc, [r3, #264]
  47cc54:	ebfc50a0 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  47cc58:	e59f1040 	ldr	r1, [pc, #64]	; 47cca0 <_ZN18SideMissionManager5startEv+0xac>
  47cc5c:	e3a0205f 	mov	r2, #95	; 0x5f
  47cc60:	e3a03001 	mov	r3, #1	; 0x1
  47cc64:	e08f1001 	add	r1, pc, r1
  47cc68:	e1a04000 	mov	r4, r0
  47cc6c:	e3a0000c 	mov	r0, #12	; 0xc
  47cc70:	ebfc3d8d 	bl	38c2ac <_Z11CustomAllocjPKcii>
  47cc74:	e1a05000 	mov	r5, r0
  47cc78:	ebfd1c16 	bl	3c3cd8 <_ZN17GSSideMissionMenuC1Ev>
  47cc7c:	e1a01005 	mov	r1, r5
  47cc80:	e1a00004 	mov	r0, r4
  47cc84:	ebfca55e 	bl	3a6204 <_ZN12StateMachine10_pushStateEP9StateBase>
  47cc88:	ebfed18d 	bl	4312c4 <_ZN10GPSManager11getInstanceEv>
  47cc8c:	e3a01000 	mov	r1, #0	; 0x0
  47cc90:	e8bd4070 	pop	{r4, r5, r6, lr}
  47cc94:	eafed217 	b	4314f8 <_ZN10GPSManager14hideMissionGPSEb>
  47cc98:	00a0ba28 	.word	0x00a0ba28
  47cc9c:	00a0bfc4 	.word	0x00a0bfc4
  47cca0:	008ad7ec 	.word	0x008ad7ec
