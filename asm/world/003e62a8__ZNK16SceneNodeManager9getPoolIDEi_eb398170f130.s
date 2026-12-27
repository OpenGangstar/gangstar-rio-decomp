/* _ZNK16SceneNodeManager9getPoolIDEi
 * SceneNodeManager::getPoolID(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24311
 * Address: 0x003e62a8  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneNodeManager; source candidate from embedded path
 * Source file candidate: SceneNodeManager.cpp
 * Section: .text
 * Alias symbol indices: 24311
 * Status: analysis listing
 */

003e62a8 <_ZNK16SceneNodeManager9getPoolIDEi>:
  3e62a8:	e280c004 	add	ip, r0, #4	; 0x4
  3e62ac:	e5903008 	ldr	r3, [r0, #8]
  3e62b0:	e1a0000c 	mov	r0, ip
  3e62b4:	ea000004 	b	3e62cc <_ZNK16SceneNodeManager9getPoolIDEi+0x24>
  3e62b8:	e5932010 	ldr	r2, [r3, #16]
  3e62bc:	e1510002 	cmp	r1, r2
  3e62c0:	d1a00003 	movle	r0, r3
  3e62c4:	c593300c 	ldrgt	r3, [r3, #12]
  3e62c8:	d5933008 	ldrle	r3, [r3, #8]
  3e62cc:	e3530000 	cmp	r3, #0	; 0x0
  3e62d0:	1afffff8 	bne	3e62b8 <_ZNK16SceneNodeManager9getPoolIDEi+0x10>
  3e62d4:	e15c0000 	cmp	ip, r0
  3e62d8:	0a000002 	beq	3e62e8 <_ZNK16SceneNodeManager9getPoolIDEi+0x40>
  3e62dc:	e5903010 	ldr	r3, [r0, #16]
  3e62e0:	e1510003 	cmp	r1, r3
  3e62e4:	aa000000 	bge	3e62ec <_ZNK16SceneNodeManager9getPoolIDEi+0x44>
  3e62e8:	e1a0000c 	mov	r0, ip
  3e62ec:	e15c0000 	cmp	ip, r0
  3e62f0:	03e00000 	mvneq	r0, #0	; 0x0
  3e62f4:	15900014 	ldrne	r0, [r0, #20]
  3e62f8:	e12fff1e 	bx	lr
