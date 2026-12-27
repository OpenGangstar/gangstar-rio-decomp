/* _ZN8SpawnMgr22UpdateGarbageCollectorEi
 * SpawnMgr::UpdateGarbageCollector(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21926
 * Address: 0x004be14c  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21926
 * Status: analysis listing
 */

004be14c <_ZN8SpawnMgr22UpdateGarbageCollectorEi>:
  4be14c:	e92d4070 	push	{r4, r5, r6, lr}
  4be150:	e59f404c 	ldr	r4, [pc, #76]	; 4be1a4 <_ZN8SpawnMgr22UpdateGarbageCollectorEi+0x58>
  4be154:	e59f504c 	ldr	r5, [pc, #76]	; 4be1a8 <_ZN8SpawnMgr22UpdateGarbageCollectorEi+0x5c>
  4be158:	e08f4004 	add	r4, pc, r4
  4be15c:	e7946005 	ldr	r6, [r4, r5]
  4be160:	e596c000 	ldr	ip, [r6]
  4be164:	e5962004 	ldr	r2, [r6, #4]
  4be168:	e15c0002 	cmp	ip, r2
  4be16c:	e2421004 	sub	r1, r2, #4	; 0x4
  4be170:	0a00000a 	beq	4be1a0 <_ZN8SpawnMgr22UpdateGarbageCollectorEi+0x54>
  4be174:	e5123004 	ldr	r3, [r2, #-4]
  4be178:	e1a02001 	mov	r2, r1
  4be17c:	e7940005 	ldr	r0, [r4, r5]
  4be180:	e3530000 	cmp	r3, #0	; 0x0
  4be184:	e5801004 	str	r1, [r0, #4]
  4be188:	0afffff6 	beq	4be168 <_ZN8SpawnMgr22UpdateGarbageCollectorEi+0x1c>
  4be18c:	e1a00003 	mov	r0, r3
  4be190:	e5933000 	ldr	r3, [r3]
  4be194:	e1a0e00f 	mov	lr, pc
  4be198:	e593f020 	ldr	pc, [r3, #32]
  4be19c:	eaffffef 	b	4be160 <_ZN8SpawnMgr22UpdateGarbageCollectorEi+0x14>
  4be1a0:	e8bd8070 	pop	{r4, r5, r6, pc}
  4be1a4:	009c734c 	.word	0x009c734c
  4be1a8:	000011f4 	.word	0x000011f4
