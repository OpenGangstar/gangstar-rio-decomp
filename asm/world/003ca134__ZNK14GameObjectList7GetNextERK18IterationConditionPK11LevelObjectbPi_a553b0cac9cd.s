/* _ZNK14GameObjectList7GetNextERK18IterationConditionPK11LevelObjectbPi
 * GameObjectList::GetNext(IterationCondition const&, LevelObject const*, bool, int*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33736
 * Address: 0x003ca134  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectList
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33736
 * Status: analysis listing
 */

003ca134 <_ZNK14GameObjectList7GetNextERK18IterationConditionPK11LevelObjectbPi>:
  3ca134:	e92d4070 	push	{r4, r5, r6, lr}
  3ca138:	e5924014 	ldr	r4, [r2, #20]
  3ca13c:	e1a05001 	mov	r5, r1
  3ca140:	e59d6010 	ldr	r6, [sp, #16]
  3ca144:	e3540000 	cmp	r4, #0	; 0x0
  3ca148:	0a00000d 	beq	3ca184 <_ZNK14GameObjectList7GetNextERK18IterationConditionPK11LevelObjectbPi+0x50>
  3ca14c:	e3560000 	cmp	r6, #0	; 0x0
  3ca150:	1a000003 	bne	3ca164 <_ZNK14GameObjectList7GetNextERK18IterationConditionPK11LevelObjectbPi+0x30>
  3ca154:	ea00000f 	b	3ca198 <_ZNK14GameObjectList7GetNextERK18IterationConditionPK11LevelObjectbPi+0x64>
  3ca158:	e5944014 	ldr	r4, [r4, #20]
  3ca15c:	e3540000 	cmp	r4, #0	; 0x0
  3ca160:	0a000007 	beq	3ca184 <_ZNK14GameObjectList7GetNextERK18IterationConditionPK11LevelObjectbPi+0x50>
  3ca164:	e1a01004 	mov	r1, r4
  3ca168:	e5953000 	ldr	r3, [r5]
  3ca16c:	e1a00005 	mov	r0, r5
  3ca170:	e5962000 	ldr	r2, [r6]
  3ca174:	e1a0e00f 	mov	lr, pc
  3ca178:	e593f000 	ldr	pc, [r3]
  3ca17c:	e3500000 	cmp	r0, #0	; 0x0
  3ca180:	0afffff4 	beq	3ca158 <_ZNK14GameObjectList7GetNextERK18IterationConditionPK11LevelObjectbPi+0x24>
  3ca184:	e1a00004 	mov	r0, r4
  3ca188:	e8bd8070 	pop	{r4, r5, r6, pc}
  3ca18c:	e5944014 	ldr	r4, [r4, #20]
  3ca190:	e3540000 	cmp	r4, #0	; 0x0
  3ca194:	0afffffa 	beq	3ca184 <_ZNK14GameObjectList7GetNextERK18IterationConditionPK11LevelObjectbPi+0x50>
  3ca198:	e1a01004 	mov	r1, r4
  3ca19c:	e5953000 	ldr	r3, [r5]
  3ca1a0:	e1a00005 	mov	r0, r5
  3ca1a4:	e3a02000 	mov	r2, #0	; 0x0
  3ca1a8:	e1a0e00f 	mov	lr, pc
  3ca1ac:	e593f000 	ldr	pc, [r3]
  3ca1b0:	e3500000 	cmp	r0, #0	; 0x0
  3ca1b4:	0afffff4 	beq	3ca18c <_ZNK14GameObjectList7GetNextERK18IterationConditionPK11LevelObjectbPi+0x58>
  3ca1b8:	eafffff1 	b	3ca184 <_ZNK14GameObjectList7GetNextERK18IterationConditionPK11LevelObjectbPi+0x50>
