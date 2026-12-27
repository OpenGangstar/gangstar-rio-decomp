/* _ZN15CinematicCamera10NewAndLoadERKN7Structs6MarkerEb
 * CinematicCamera::NewAndLoad(Structs::Marker const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 215
 * Address: 0x00504124  Size: 0xc0
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CinematicCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 215
 * Status: analysis listing
 */

00504124 <_ZN15CinematicCamera10NewAndLoadERKN7Structs6MarkerEb>:
  504124:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  504128:	e1a08000 	mov	r8, r0
  50412c:	e1a00001 	mov	r0, r1
  504130:	e59f4098 	ldr	r4, [pc, #152]	; 5041d0 <_ZN15CinematicCamera10NewAndLoadERKN7Structs6MarkerEb+0xac>
  504134:	ebffffcb 	bl	504068 <_ZN15CinematicCamera3NewEb>
  504138:	e59f3094 	ldr	r3, [pc, #148]	; 5041d4 <_ZN15CinematicCamera10NewAndLoadERKN7Structs6MarkerEb+0xb0>
  50413c:	e08f4004 	add	r4, pc, r4
  504140:	e794a003 	ldr	sl, [r4, r3]
  504144:	e59a9000 	ldr	r9, [sl]
  504148:	e2506000 	subs	r6, r0, #0	; 0x0
  50414c:	12466048 	subne	r6, r6, #72	; 0x48
  504150:	e2199001 	ands	r9, r9, #1	; 0x1
  504154:	e2865048 	add	r5, r6, #72	; 0x48
  504158:	0a00000a 	beq	504188 <_ZN15CinematicCamera10NewAndLoadERKN7Structs6MarkerEb+0x64>
  50415c:	e59f7074 	ldr	r7, [pc, #116]	; 5041d8 <_ZN15CinematicCamera10NewAndLoadERKN7Structs6MarkerEb+0xb4>
  504160:	e7942007 	ldr	r2, [r4, r7]
  504164:	e1a01008 	mov	r1, r8
  504168:	e1a00005 	mov	r0, r5
  50416c:	ebff11d8 	bl	4c88d4 <_ZN14Transformation4LoadERKN7Structs6MarkerEPN6glitch7collada15CColladaFactoryE>
  504170:	e1a00005 	mov	r0, r5
  504174:	e5963048 	ldr	r3, [r6, #72]
  504178:	e1a0e00f 	mov	lr, pc
  50417c:	e593f03c 	ldr	pc, [r3, #60]
  504180:	e1a00005 	mov	r0, r5
  504184:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  504188:	e1a0000a 	mov	r0, sl
  50418c:	ebf9b349 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  504190:	e3500000 	cmp	r0, #0	; 0x0
  504194:	0afffff0 	beq	50415c <_ZN15CinematicCamera10NewAndLoadERKN7Structs6MarkerEb+0x38>
  504198:	e59f7038 	ldr	r7, [pc, #56]	; 5041d8 <_ZN15CinematicCamera10NewAndLoadERKN7Structs6MarkerEb+0xb4>
  50419c:	e1a01009 	mov	r1, r9
  5041a0:	e7949007 	ldr	r9, [r4, r7]
  5041a4:	e1a00009 	mov	r0, r9
  5041a8:	ebfda191 	bl	46c7f4 <_ZN13CLightFactoryC1Eb>
  5041ac:	e1a0000a 	mov	r0, sl
  5041b0:	ebf9b3ee 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  5041b4:	e59f3020 	ldr	r3, [pc, #32]	; 5041dc <_ZN15CinematicCamera10NewAndLoadERKN7Structs6MarkerEb+0xb8>
  5041b8:	e1a00009 	mov	r0, r9
  5041bc:	e7941003 	ldr	r1, [r4, r3]
  5041c0:	e59f3018 	ldr	r3, [pc, #24]	; 5041e0 <_ZN15CinematicCamera10NewAndLoadERKN7Structs6MarkerEb+0xbc>
  5041c4:	e7942003 	ldr	r2, [r4, r3]
  5041c8:	ebf9b214 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  5041cc:	eaffffe3 	b	504160 <_ZN15CinematicCamera10NewAndLoadERKN7Structs6MarkerEb+0x3c>
  5041d0:	00981368 	.word	0x00981368
  5041d4:	00000f54 	.word	0x00000f54
  5041d8:	00004470 	.word	0x00004470
  5041dc:	000045e4 	.word	0x000045e4
  5041e0:	00001838 	.word	0x00001838
