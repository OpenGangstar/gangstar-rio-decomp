/* _ZN8TrainCarC2Eb
 * TrainCar::TrainCar(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24591
 * Address: 0x004f9d70  Size: 0xcc
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:TrainCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24591
 * Status: analysis listing
 */

004f9d70 <_ZN8TrainCarC2Eb>:
  4f9d70:	e92d4070 	push	{r4, r5, r6, lr}
  4f9d74:	e59f60b4 	ldr	r6, [pc, #180]	; 4f9e30 <_ZN8TrainCarC2Eb+0xc0>
  4f9d78:	e1a04000 	mov	r4, r0
  4f9d7c:	ebfff245 	bl	4f6698 <_ZN10GameObjectC2Eb>
  4f9d80:	e59f30ac 	ldr	r3, [pc, #172]	; 4f9e34 <_ZN8TrainCarC2Eb+0xc4>
  4f9d84:	e08f6006 	add	r6, pc, r6
  4f9d88:	e59f10a8 	ldr	r1, [pc, #168]	; 4f9e38 <_ZN8TrainCarC2Eb+0xc8>
  4f9d8c:	eddf7a26 	flds	s15, [pc, #152]
  4f9d90:	e3a05000 	mov	r5, #0	; 0x0
  4f9d94:	edc47a54 	fsts	s15, [r4, #336]
  4f9d98:	e7963003 	ldr	r3, [r6, r3]
  4f9d9c:	edc47a46 	fsts	s15, [r4, #280]
  4f9da0:	edc47a47 	fsts	s15, [r4, #284]
  4f9da4:	edc47a49 	fsts	s15, [r4, #292]
  4f9da8:	e2832e17 	add	r2, r3, #368	; 0x170
  4f9dac:	edc47a4a 	fsts	s15, [r4, #296]
  4f9db0:	e5842004 	str	r2, [r4, #4]
  4f9db4:	e2833008 	add	r3, r3, #8	; 0x8
  4f9db8:	edc47a4b 	fsts	s15, [r4, #300]
  4f9dbc:	e5843000 	str	r3, [r4]
  4f9dc0:	edc47a52 	fsts	s15, [r4, #328]
  4f9dc4:	e3a03004 	mov	r3, #4	; 0x4
  4f9dc8:	e08f1001 	add	r1, pc, r1
  4f9dcc:	e5843130 	str	r3, [r4, #304]
  4f9dd0:	e5c45144 	strb	r5, [r4, #324]
  4f9dd4:	e3a03002 	mov	r3, #2	; 0x2
  4f9dd8:	e584514c 	str	r5, [r4, #332]
  4f9ddc:	e3a00010 	mov	r0, #16	; 0x10
  4f9de0:	e5845154 	str	r5, [r4, #340]
  4f9de4:	e3a0203c 	mov	r2, #60	; 0x3c
  4f9de8:	e584506c 	str	r5, [r4, #108]
  4f9dec:	e5845070 	str	r5, [r4, #112]
  4f9df0:	ebfa492d 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4f9df4:	e5943130 	ldr	r3, [r4, #304]
  4f9df8:	e1530005 	cmp	r3, r5
  4f9dfc:	e5840134 	str	r0, [r4, #308]
  4f9e00:	da000007 	ble	4f9e24 <_ZN8TrainCarC2Eb+0xb4>
  4f9e04:	e1a02005 	mov	r2, r5
  4f9e08:	ea000000 	b	4f9e10 <_ZN8TrainCarC2Eb+0xa0>
  4f9e0c:	e5940134 	ldr	r0, [r4, #308]
  4f9e10:	e7802105 	str	r2, [r0, r5, lsl #2]
  4f9e14:	e2855001 	add	r5, r5, #1	; 0x1
  4f9e18:	e5943130 	ldr	r3, [r4, #304]
  4f9e1c:	e1530005 	cmp	r3, r5
  4f9e20:	cafffff9 	bgt	4f9e0c <_ZN8TrainCarC2Eb+0x9c>
  4f9e24:	e1a00004 	mov	r0, r4
  4f9e28:	e8bd8070 	pop	{r4, r5, r6, pc}
  4f9e2c:	00000000 	.word	0x00000000
  4f9e30:	0098b720 	.word	0x0098b720
  4f9e34:	00000a84 	.word	0x00000a84
  4f9e38:	00849f60 	.word	0x00849f60
