/* _ZN17GameObjectManager5ClearEv
 * GameObjectManager::Clear()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10759
 * Address: 0x005ddcec  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 10759
 * Status: analysis listing
 */

005ddcec <_ZN17GameObjectManager5ClearEv>:
  5ddcec:	e92d4010 	push	{r4, lr}
  5ddcf0:	e1a04000 	mov	r4, r0
  5ddcf4:	e3a03001 	mov	r3, #1	; 0x1
  5ddcf8:	e280004c 	add	r0, r0, #76	; 0x4c
  5ddcfc:	e5c430f0 	strb	r3, [r4, #240]
  5ddd00:	ebf7b09b 	bl	3c9f74 <_ZN14GameObjectList5ClearEv>
  5ddd04:	e284005c 	add	r0, r4, #92	; 0x5c
  5ddd08:	ebf7b099 	bl	3c9f74 <_ZN14GameObjectList5ClearEv>
  5ddd0c:	e284006c 	add	r0, r4, #108	; 0x6c
  5ddd10:	ebf7b097 	bl	3c9f74 <_ZN14GameObjectList5ClearEv>
  5ddd14:	e284007c 	add	r0, r4, #124	; 0x7c
  5ddd18:	ebf7b095 	bl	3c9f74 <_ZN14GameObjectList5ClearEv>
  5ddd1c:	e284008c 	add	r0, r4, #140	; 0x8c
  5ddd20:	ebf7b093 	bl	3c9f74 <_ZN14GameObjectList5ClearEv>
  5ddd24:	e3a03000 	mov	r3, #0	; 0x0
  5ddd28:	e5c430f0 	strb	r3, [r4, #240]
  5ddd2c:	e8bd8010 	pop	{r4, pc}
