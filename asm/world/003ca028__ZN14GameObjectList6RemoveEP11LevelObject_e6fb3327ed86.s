/* _ZN14GameObjectList6RemoveEP11LevelObject
 * GameObjectList::Remove(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2758
 * Address: 0x003ca028  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectList
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2758
 * Status: analysis listing
 */

003ca028 <_ZN14GameObjectList6RemoveEP11LevelObject>:
  3ca028:	e5913014 	ldr	r3, [r1, #20]
  3ca02c:	e1a02000 	mov	r2, r0
  3ca030:	e591c010 	ldr	ip, [r1, #16]
  3ca034:	e1a00003 	mov	r0, r3
  3ca038:	e35c0000 	cmp	ip, #0	; 0x0
  3ca03c:	158c3014 	strne	r3, [ip, #20]
  3ca040:	e592c008 	ldr	ip, [r2, #8]
  3ca044:	15913014 	ldrne	r3, [r1, #20]
  3ca048:	e15c0001 	cmp	ip, r1
  3ca04c:	05823008 	streq	r3, [r2, #8]
  3ca050:	05913014 	ldreq	r3, [r1, #20]
  3ca054:	e3530000 	cmp	r3, #0	; 0x0
  3ca058:	1591c010 	ldrne	ip, [r1, #16]
  3ca05c:	1583c010 	strne	ip, [r3, #16]
  3ca060:	e592300c 	ldr	r3, [r2, #12]
  3ca064:	e1530001 	cmp	r3, r1
  3ca068:	05913010 	ldreq	r3, [r1, #16]
  3ca06c:	0582300c 	streq	r3, [r2, #12]
  3ca070:	e3a03000 	mov	r3, #0	; 0x0
  3ca074:	e5813034 	str	r3, [r1, #52]
  3ca078:	e5813010 	str	r3, [r1, #16]
  3ca07c:	e5813014 	str	r3, [r1, #20]
  3ca080:	e12fff1e 	bx	lr
