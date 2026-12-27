/* _ZN7Vehicle10cleanDoorsEv
 * Vehicle::cleanDoors()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29572
 * Address: 0x0062490c  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 29572
 * Status: analysis listing
 */

0062490c <_ZN7Vehicle10cleanDoorsEv>:
  62490c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  624910:	e59037d4 	ldr	r3, [r0, #2004]
  624914:	e1a06000 	mov	r6, r0
  624918:	e3530000 	cmp	r3, #0	; 0x0
  62491c:	d8bd81f0 	pople	{r4, r5, r6, r7, r8, pc}
  624920:	e3a05000 	mov	r5, #0	; 0x0
  624924:	e1a07005 	mov	r7, r5
  624928:	e1a04005 	mov	r4, r5
  62492c:	e59637e8 	ldr	r3, [r6, #2024]
  624930:	e2877001 	add	r7, r7, #1	; 0x1
  624934:	e0833005 	add	r3, r3, r5
  624938:	e5c34028 	strb	r4, [r3, #40]
  62493c:	e5834008 	str	r4, [r3, #8]
  624940:	e5834024 	str	r4, [r3, #36]
  624944:	e59637e8 	ldr	r3, [r6, #2024]
  624948:	e0833005 	add	r3, r3, r5
  62494c:	e285502c 	add	r5, r5, #44	; 0x2c
  624950:	e5933020 	ldr	r3, [r3, #32]
  624954:	e2530000 	subs	r0, r3, #0	; 0x0
  624958:	0a000006 	beq	624978 <_ZN7Vehicle10cleanDoorsEv+0x6c>
  62495c:	e5933000 	ldr	r3, [r3]
  624960:	e1a0e00f 	mov	lr, pc
  624964:	e593f044 	ldr	pc, [r3, #68]
  624968:	e5903000 	ldr	r3, [r0]
  62496c:	e3530000 	cmp	r3, #0	; 0x0
  624970:	1583400c 	strne	r4, [r3, #12]
  624974:	15834008 	strne	r4, [r3, #8]
  624978:	e59637d4 	ldr	r3, [r6, #2004]
  62497c:	e1530007 	cmp	r3, r7
  624980:	caffffe9 	bgt	62492c <_ZN7Vehicle10cleanDoorsEv+0x20>
  624984:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
