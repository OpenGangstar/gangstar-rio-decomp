/* _ZN21RandomEncounterMarker10NewAndLoadER10DataStreamb
 * RandomEncounterMarker::NewAndLoad(DataStream&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10849
 * Address: 0x004c8658  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:RandomEncounterMarker
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10849
 * Status: analysis listing
 */

004c8658 <_ZN21RandomEncounterMarker10NewAndLoadER10DataStreamb>:
  4c8658:	e59f206c 	ldr	r2, [pc, #108]	; 4c86cc <_ZN21RandomEncounterMarker10NewAndLoadER10DataStreamb+0x74>
  4c865c:	e59f306c 	ldr	r3, [pc, #108]	; 4c86d0 <_ZN21RandomEncounterMarker10NewAndLoadER10DataStreamb+0x78>
  4c8660:	e08f2002 	add	r2, pc, r2
  4c8664:	e92d4030 	push	{r4, r5, lr}
  4c8668:	e24dd06c 	sub	sp, sp, #108	; 0x6c
  4c866c:	e28d4004 	add	r4, sp, #4	; 0x4
  4c8670:	e7923003 	ldr	r3, [r2, r3]
  4c8674:	e1a05001 	mov	r5, r1
  4c8678:	e1a01000 	mov	r1, r0
  4c867c:	e1a00004 	mov	r0, r4
  4c8680:	e283300c 	add	r3, r3, #12	; 0xc
  4c8684:	e3a02000 	mov	r2, #0	; 0x0
  4c8688:	e58d3038 	str	r3, [sp, #56]
  4c868c:	e58d2018 	str	r2, [sp, #24]
  4c8690:	e58d3008 	str	r3, [sp, #8]
  4c8694:	e58d2010 	str	r2, [sp, #16]
  4c8698:	e58d2014 	str	r2, [sp, #20]
  4c869c:	e58d302c 	str	r3, [sp, #44]
  4c86a0:	e58d3034 	str	r3, [sp, #52]
  4c86a4:	ebfd5d24 	bl	41fb3c <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  4c86a8:	e1a01005 	mov	r1, r5
  4c86ac:	e1a00004 	mov	r0, r4
  4c86b0:	eb000007 	bl	4c86d4 <_ZN21RandomEncounterMarker10NewAndLoadERKN7Structs6MarkerEb>
  4c86b4:	e1a05000 	mov	r5, r0
  4c86b8:	e1a00004 	mov	r0, r4
  4c86bc:	ebff2268 	bl	491064 <_ZN7Structs15GameObjectBasicD2Ev>
  4c86c0:	e1a00005 	mov	r0, r5
  4c86c4:	e28dd06c 	add	sp, sp, #108	; 0x6c
  4c86c8:	e8bd8030 	pop	{r4, r5, pc}
  4c86cc:	009bce44 	.word	0x009bce44
  4c86d0:	000041b8 	.word	0x000041b8
