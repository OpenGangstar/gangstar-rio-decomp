/* _ZN20AmbulanceSideMission7dropOffEN6glitch4core8vector3dIfEEi
 * AmbulanceSideMission::dropOff(glitch::core::vector3d<float>, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7505
 * Address: 0x0047b0cc  Size: 0xb4
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:AmbulanceSideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7505
 * Status: analysis listing
 */

0047b0cc <_ZN20AmbulanceSideMission7dropOffEN6glitch4core8vector3dIfEEi>:
  47b0cc:	e92d4030 	push	{r4, r5, lr}
  47b0d0:	e1a03001 	mov	r3, r1
  47b0d4:	e5901028 	ldr	r1, [r0, #40]
  47b0d8:	e24dd014 	sub	sp, sp, #20	; 0x14
  47b0dc:	e1a04000 	mov	r4, r0
  47b0e0:	e3510000 	cmp	r1, #0	; 0x0
  47b0e4:	0a00000e 	beq	47b124 <_ZN20AmbulanceSideMission7dropOffEN6glitch4core8vector3dIfEEi+0x58>
  47b0e8:	e28d0004 	add	r0, sp, #4	; 0x4
  47b0ec:	edd37a02 	flds	s15, [r3, #8]
  47b0f0:	edcd7a03 	fsts	s15, [sp, #12]
  47b0f4:	edd37a00 	flds	s15, [r3]
  47b0f8:	edcd7a01 	fsts	s15, [sp, #4]
  47b0fc:	edd37a01 	flds	s15, [r3, #4]
  47b100:	edcd7a02 	fsts	s15, [sp, #8]
  47b104:	eb000364 	bl	47be9c <_ZN11SideMission19isInCheckpointRangeEN6glitch4core8vector3dIfEEP10Checkpoint>
  47b108:	e3500000 	cmp	r0, #0	; 0x0
  47b10c:	0a000004 	beq	47b124 <_ZN20AmbulanceSideMission7dropOffEN6glitch4core8vector3dIfEEi+0x58>
  47b110:	e5945020 	ldr	r5, [r4, #32]
  47b114:	e3550000 	cmp	r5, #0	; 0x0
  47b118:	0a00000f 	beq	47b15c <_ZN20AmbulanceSideMission7dropOffEN6glitch4core8vector3dIfEEi+0x90>
  47b11c:	e3550001 	cmp	r5, #1	; 0x1
  47b120:	0a000002 	beq	47b130 <_ZN20AmbulanceSideMission7dropOffEN6glitch4core8vector3dIfEEi+0x64>
  47b124:	e3a00000 	mov	r0, #0	; 0x0
  47b128:	e28dd014 	add	sp, sp, #20	; 0x14
  47b12c:	e8bd8030 	pop	{r4, r5, pc}
  47b130:	e1a00004 	mov	r0, r4
  47b134:	e3a01f4b 	mov	r1, #300	; 0x12c
  47b138:	eb000610 	bl	47c980 <_ZN11SideMission6fadeInEi>
  47b13c:	e3500000 	cmp	r0, #0	; 0x0
  47b140:	0afffff7 	beq	47b124 <_ZN20AmbulanceSideMission7dropOffEN6glitch4core8vector3dIfEEi+0x58>
  47b144:	e2840028 	add	r0, r4, #40	; 0x28
  47b148:	eb000172 	bl	47b718 <_ZN11SideMission16removeCheckpointERP10Checkpoint>
  47b14c:	e3a03000 	mov	r3, #0	; 0x0
  47b150:	e1a00005 	mov	r0, r5
  47b154:	e5843020 	str	r3, [r4, #32]
  47b158:	eafffff2 	b	47b128 <_ZN20AmbulanceSideMission7dropOffEN6glitch4core8vector3dIfEEi+0x5c>
  47b15c:	e1a00004 	mov	r0, r4
  47b160:	e3a01f4b 	mov	r1, #300	; 0x12c
  47b164:	eb0005c7 	bl	47c888 <_ZN11SideMission7fadeOutEi>
  47b168:	e3500000 	cmp	r0, #0	; 0x0
  47b16c:	13a03001 	movne	r3, #1	; 0x1
  47b170:	11a00005 	movne	r0, r5
  47b174:	15843020 	strne	r3, [r4, #32]
  47b178:	1affffea 	bne	47b128 <_ZN20AmbulanceSideMission7dropOffEN6glitch4core8vector3dIfEEi+0x5c>
  47b17c:	eaffffe8 	b	47b124 <_ZN20AmbulanceSideMission7dropOffEN6glitch4core8vector3dIfEEi+0x58>
