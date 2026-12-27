/* _ZN8CargoCar10NewAndLoadER10DataStreamb
 * CargoCar::NewAndLoad(DataStream&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18513
 * Address: 0x004fd1c0  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:CargoCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18513
 * Status: analysis listing
 */

004fd1c0 <_ZN8CargoCar10NewAndLoadER10DataStreamb>:
  4fd1c0:	e59f206c 	ldr	r2, [pc, #108]	; 4fd234 <_ZN8CargoCar10NewAndLoadER10DataStreamb+0x74>
  4fd1c4:	e59f306c 	ldr	r3, [pc, #108]	; 4fd238 <_ZN8CargoCar10NewAndLoadER10DataStreamb+0x78>
  4fd1c8:	e08f2002 	add	r2, pc, r2
  4fd1cc:	e92d4030 	push	{r4, r5, lr}
  4fd1d0:	e24dd0cc 	sub	sp, sp, #204	; 0xcc
  4fd1d4:	e28d4004 	add	r4, sp, #4	; 0x4
  4fd1d8:	e7923003 	ldr	r3, [r2, r3]
  4fd1dc:	e1a05001 	mov	r5, r1
  4fd1e0:	e1a01000 	mov	r1, r0
  4fd1e4:	e1a00004 	mov	r0, r4
  4fd1e8:	e283300c 	add	r3, r3, #12	; 0xc
  4fd1ec:	e3a02000 	mov	r2, #0	; 0x0
  4fd1f0:	e58d3038 	str	r3, [sp, #56]
  4fd1f4:	e58d2018 	str	r2, [sp, #24]
  4fd1f8:	e58d3008 	str	r3, [sp, #8]
  4fd1fc:	e58d2010 	str	r2, [sp, #16]
  4fd200:	e58d2014 	str	r2, [sp, #20]
  4fd204:	e58d302c 	str	r3, [sp, #44]
  4fd208:	e58d3034 	str	r3, [sp, #52]
  4fd20c:	ebfe9bf0 	bl	4a41d4 <_ZN7Structs10GameObject4ReadER10DataStream>
  4fd210:	e1a01005 	mov	r1, r5
  4fd214:	e1a00004 	mov	r0, r4
  4fd218:	eb000007 	bl	4fd23c <_ZN8CargoCar10NewAndLoadERKN7Structs8CargoCarEb>
  4fd21c:	e1a05000 	mov	r5, r0
  4fd220:	e1a00004 	mov	r0, r4
  4fd224:	ebfe4f8e 	bl	491064 <_ZN7Structs15GameObjectBasicD2Ev>
  4fd228:	e1a00005 	mov	r0, r5
  4fd22c:	e28dd0cc 	add	sp, sp, #204	; 0xcc
  4fd230:	e8bd8030 	pop	{r4, r5, pc}
  4fd234:	009882dc 	.word	0x009882dc
  4fd238:	000041b8 	.word	0x000041b8
