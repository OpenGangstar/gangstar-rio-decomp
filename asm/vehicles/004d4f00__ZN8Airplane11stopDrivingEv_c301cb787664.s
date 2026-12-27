/* _ZN8Airplane11stopDrivingEv
 * Airplane::stopDriving()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17096
 * Address: 0x004d4f00  Size: 0x114
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Airplane; source candidate from embedded path
 * Source file candidate: Airplane.cpp
 * Section: .text
 * Alias symbol indices: 17096
 * Status: analysis listing
 */

004d4f00 <_ZN8Airplane11stopDrivingEv>:
  4d4f00:	e59f3104 	ldr	r3, [pc, #260]	; 4d500c <_ZN8Airplane11stopDrivingEv+0x10c>
  4d4f04:	eddf7a3f 	flds	s15, [pc, #252]
  4d4f08:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4d4f0c:	edc07a24 	fsts	s15, [r0, #144]
  4d4f10:	e79f5003 	ldr	r5, [pc, r3]
  4d4f14:	edc07a25 	fsts	s15, [r0, #148]
  4d4f18:	e1a04000 	mov	r4, r0
  4d4f1c:	e5957000 	ldr	r7, [r5]
  4d4f20:	e3570000 	cmp	r7, #0	; 0x0
  4d4f24:	0a00002a 	beq	4d4fd4 <_ZN8Airplane11stopDrivingEv+0xd4>
  4d4f28:	e2841e86 	add	r1, r4, #2144	; 0x860
  4d4f2c:	e3002000 	movw	r2, #0	; 0x0
  4d4f30:	e1a00007 	mov	r0, r7
  4d4f34:	e3442080 	movt	r2, #16512	; 0x4080
  4d4f38:	e2811008 	add	r1, r1, #8	; 0x8
  4d4f3c:	eb01b160 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  4d4f40:	e3002000 	movw	r2, #0	; 0x0
  4d4f44:	e1a00007 	mov	r0, r7
  4d4f48:	e2841e89 	add	r1, r4, #2192	; 0x890
  4d4f4c:	e3442080 	movt	r2, #16512	; 0x4080
  4d4f50:	eb01b15b 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  4d4f54:	e3002000 	movw	r2, #0	; 0x0
  4d4f58:	e1a00007 	mov	r0, r7
  4d4f5c:	e2841d21 	add	r1, r4, #2112	; 0x840
  4d4f60:	e3442080 	movt	r2, #16512	; 0x4080
  4d4f64:	eb01b156 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  4d4f68:	e2841e8b 	add	r1, r4, #2224	; 0x8b0
  4d4f6c:	e3002000 	movw	r2, #0	; 0x0
  4d4f70:	e1a00007 	mov	r0, r7
  4d4f74:	e3442080 	movt	r2, #16512	; 0x4080
  4d4f78:	e2811008 	add	r1, r1, #8	; 0x8
  4d4f7c:	eb01b150 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  4d4f80:	e3002000 	movw	r2, #0	; 0x0
  4d4f84:	e1a00007 	mov	r0, r7
  4d4f88:	e2841e8e 	add	r1, r4, #2272	; 0x8e0
  4d4f8c:	e3442080 	movt	r2, #16512	; 0x4080
  4d4f90:	eb01b14b 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  4d4f94:	e2841c09 	add	r1, r4, #2304	; 0x900
  4d4f98:	e3002000 	movw	r2, #0	; 0x0
  4d4f9c:	e1a00007 	mov	r0, r7
  4d4fa0:	e3442080 	movt	r2, #16512	; 0x4080
  4d4fa4:	e2811008 	add	r1, r1, #8	; 0x8
  4d4fa8:	eb01b145 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  4d4fac:	e3002000 	movw	r2, #0	; 0x0
  4d4fb0:	e1a00007 	mov	r0, r7
  4d4fb4:	e2841e93 	add	r1, r4, #2352	; 0x930
  4d4fb8:	e3442080 	movt	r2, #16512	; 0x4080
  4d4fbc:	eb01b140 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  4d4fc0:	e3a03003 	mov	r3, #3	; 0x3
  4d4fc4:	e1a00004 	mov	r0, r4
  4d4fc8:	e5843838 	str	r3, [r4, #2104]
  4d4fcc:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  4d4fd0:	ea052c64 	b	620168 <_ZN7Vehicle11stopDrivingEv>
  4d4fd4:	eb10edbf 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  4d4fd8:	e59f1030 	ldr	r1, [pc, #48]	; 4d5010 <_ZN8Airplane11stopDrivingEv+0x110>
  4d4fdc:	e30021df 	movw	r2, #479	; 0x1df
  4d4fe0:	e3a03001 	mov	r3, #1	; 0x1
  4d4fe4:	e08f1001 	add	r1, pc, r1
  4d4fe8:	e1a06000 	mov	r6, r0
  4d4fec:	e3a00f56 	mov	r0, #344	; 0x158
  4d4ff0:	ebfadcad 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4d4ff4:	e1a01006 	mov	r1, r6
  4d4ff8:	e1a07000 	mov	r7, r0
  4d4ffc:	eb01ad83 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  4d5000:	e5857000 	str	r7, [r5]
  4d5004:	eaffffc7 	b	4d4f28 <_ZN8Airplane11stopDrivingEv+0x28>
  4d5008:	00000000 	.word	0x00000000
  4d500c:	009b2068 	.word	0x009b2068
  4d5010:	00854f54 	.word	0x00854f54
