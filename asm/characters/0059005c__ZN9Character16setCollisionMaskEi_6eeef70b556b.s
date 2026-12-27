/* _ZN9Character16setCollisionMaskEi
 * Character::setCollisionMask(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19926
 * Address: 0x0059005c  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 19926
 * Status: analysis listing
 */

0059005c <_ZN9Character16setCollisionMaskEi>:
  59005c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  590060:	e5903880 	ldr	r3, [r0, #2176]
  590064:	e24dd008 	sub	sp, sp, #8	; 0x8
  590068:	e1a05001 	mov	r5, r1
  59006c:	e3530000 	cmp	r3, #0	; 0x0
  590070:	0a000013 	beq	5900c4 <_ZN9Character16setCollisionMaskEi+0x68>
  590074:	e5934078 	ldr	r4, [r3, #120]
  590078:	e3540000 	cmp	r4, #0	; 0x0
  59007c:	0a000010 	beq	5900c4 <_ZN9Character16setCollisionMaskEi+0x68>
  590080:	e2806e85 	add	r6, r0, #2128	; 0x850
  590084:	e1a0700d 	mov	r7, sp
  590088:	e2866004 	add	r6, r6, #4	; 0x4
  59008c:	e28d8004 	add	r8, sp, #4	; 0x4
  590090:	e1d433b6 	ldrh	r3, [r4, #54]
  590094:	e1530005 	cmp	r3, r5
  590098:	0a000006 	beq	5900b8 <_ZN9Character16setCollisionMaskEi+0x5c>
  59009c:	e8960003 	ldm	r6, {r0, r1}
  5900a0:	e5870000 	str	r0, [r7]
  5900a4:	e1a00004 	mov	r0, r4
  5900a8:	e1c810b0 	strh	r1, [r8]
  5900ac:	e1a0100d 	mov	r1, sp
  5900b0:	e1cd50b2 	strh	r5, [sp, #2]
  5900b4:	eb0f6e0d 	bl	96b8f0 <_ZN9b2Fixture13SetFilterDataERK8b2Filter>
  5900b8:	e594401c 	ldr	r4, [r4, #28]
  5900bc:	e3540000 	cmp	r4, #0	; 0x0
  5900c0:	1afffff2 	bne	590090 <_ZN9Character16setCollisionMaskEi+0x34>
  5900c4:	e28dd008 	add	sp, sp, #8	; 0x8
  5900c8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
