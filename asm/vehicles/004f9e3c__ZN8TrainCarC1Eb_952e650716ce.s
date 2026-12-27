/* _ZN8TrainCarC1Eb
 * TrainCar::TrainCar(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25445
 * Address: 0x004f9e3c  Size: 0xcc
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:TrainCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25445
 * Status: analysis listing
 */

004f9e3c <_ZN8TrainCarC1Eb>:
  4f9e3c:	e92d4070 	push	{r4, r5, r6, lr}
  4f9e40:	e59f60b4 	ldr	r6, [pc, #180]	; 4f9efc <_ZN8TrainCarC1Eb+0xc0>
  4f9e44:	e1a04000 	mov	r4, r0
  4f9e48:	ebfff212 	bl	4f6698 <_ZN10GameObjectC2Eb>
  4f9e4c:	e59f30ac 	ldr	r3, [pc, #172]	; 4f9f00 <_ZN8TrainCarC1Eb+0xc4>
  4f9e50:	e08f6006 	add	r6, pc, r6
  4f9e54:	e59f10a8 	ldr	r1, [pc, #168]	; 4f9f04 <_ZN8TrainCarC1Eb+0xc8>
  4f9e58:	eddf7a26 	flds	s15, [pc, #152]
  4f9e5c:	e3a05000 	mov	r5, #0	; 0x0
  4f9e60:	edc47a54 	fsts	s15, [r4, #336]
  4f9e64:	e7963003 	ldr	r3, [r6, r3]
  4f9e68:	edc47a46 	fsts	s15, [r4, #280]
  4f9e6c:	edc47a47 	fsts	s15, [r4, #284]
  4f9e70:	edc47a49 	fsts	s15, [r4, #292]
  4f9e74:	e2832e17 	add	r2, r3, #368	; 0x170
  4f9e78:	edc47a4a 	fsts	s15, [r4, #296]
  4f9e7c:	e5842004 	str	r2, [r4, #4]
  4f9e80:	e2833008 	add	r3, r3, #8	; 0x8
  4f9e84:	edc47a4b 	fsts	s15, [r4, #300]
  4f9e88:	e5843000 	str	r3, [r4]
  4f9e8c:	edc47a52 	fsts	s15, [r4, #328]
  4f9e90:	e3a03004 	mov	r3, #4	; 0x4
  4f9e94:	e08f1001 	add	r1, pc, r1
  4f9e98:	e5843130 	str	r3, [r4, #304]
  4f9e9c:	e5c45144 	strb	r5, [r4, #324]
  4f9ea0:	e3a03002 	mov	r3, #2	; 0x2
  4f9ea4:	e584514c 	str	r5, [r4, #332]
  4f9ea8:	e3a00010 	mov	r0, #16	; 0x10
  4f9eac:	e5845154 	str	r5, [r4, #340]
  4f9eb0:	e3a0203c 	mov	r2, #60	; 0x3c
  4f9eb4:	e584506c 	str	r5, [r4, #108]
  4f9eb8:	e5845070 	str	r5, [r4, #112]
  4f9ebc:	ebfa48fa 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4f9ec0:	e5943130 	ldr	r3, [r4, #304]
  4f9ec4:	e1530005 	cmp	r3, r5
  4f9ec8:	e5840134 	str	r0, [r4, #308]
  4f9ecc:	da000007 	ble	4f9ef0 <_ZN8TrainCarC1Eb+0xb4>
  4f9ed0:	e1a02005 	mov	r2, r5
  4f9ed4:	ea000000 	b	4f9edc <_ZN8TrainCarC1Eb+0xa0>
  4f9ed8:	e5940134 	ldr	r0, [r4, #308]
  4f9edc:	e7802105 	str	r2, [r0, r5, lsl #2]
  4f9ee0:	e2855001 	add	r5, r5, #1	; 0x1
  4f9ee4:	e5943130 	ldr	r3, [r4, #304]
  4f9ee8:	e1530005 	cmp	r3, r5
  4f9eec:	cafffff9 	bgt	4f9ed8 <_ZN8TrainCarC1Eb+0x9c>
  4f9ef0:	e1a00004 	mov	r0, r4
  4f9ef4:	e8bd8070 	pop	{r4, r5, r6, pc}
  4f9ef8:	00000000 	.word	0x00000000
  4f9efc:	0098b654 	.word	0x0098b654
  4f9f00:	00000a84 	.word	0x00000a84
  4f9f04:	00849e94 	.word	0x00849e94
