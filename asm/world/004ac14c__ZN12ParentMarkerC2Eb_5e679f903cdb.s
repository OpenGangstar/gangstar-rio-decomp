/* _ZN12ParentMarkerC2Eb
 * ParentMarker::ParentMarker(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14990
 * Address: 0x004ac14c  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:ParentMarker; source candidate from embedded path
 * Source file candidate: ParentMarker.cpp
 * Section: .text
 * Alias symbol indices: 14990
 * Status: analysis listing
 */

004ac14c <_ZN12ParentMarkerC2Eb>:
  4ac14c:	e92d4070 	push	{r4, r5, r6, lr}
  4ac150:	e59f5044 	ldr	r5, [pc, #68]	; 4ac19c <_ZN12ParentMarkerC2Eb+0x50>
  4ac154:	e1a04000 	mov	r4, r0
  4ac158:	eb00718b 	bl	4c878c <_ZN14TransformationC2Eb>
  4ac15c:	e59f203c 	ldr	r2, [pc, #60]	; 4ac1a0 <_ZN12ParentMarkerC2Eb+0x54>
  4ac160:	e08f5005 	add	r5, pc, r5
  4ac164:	e3a03000 	mov	r3, #0	; 0x0
  4ac168:	e3e01000 	mvn	r1, #0	; 0x0
  4ac16c:	e1a00004 	mov	r0, r4
  4ac170:	e5841098 	str	r1, [r4, #152]
  4ac174:	e7952002 	ldr	r2, [r5, r2]
  4ac178:	e5843094 	str	r3, [r4, #148]
  4ac17c:	e2821f46 	add	r1, r2, #280	; 0x118
  4ac180:	e5843088 	str	r3, [r4, #136]
  4ac184:	e2822008 	add	r2, r2, #8	; 0x8
  4ac188:	e5841004 	str	r1, [r4, #4]
  4ac18c:	e5842000 	str	r2, [r4]
  4ac190:	e584308c 	str	r3, [r4, #140]
  4ac194:	e5843090 	str	r3, [r4, #144]
  4ac198:	e8bd8070 	pop	{r4, r5, r6, pc}
  4ac19c:	009d9344 	.word	0x009d9344
  4ac1a0:	00001df4 	.word	0x00001df4
