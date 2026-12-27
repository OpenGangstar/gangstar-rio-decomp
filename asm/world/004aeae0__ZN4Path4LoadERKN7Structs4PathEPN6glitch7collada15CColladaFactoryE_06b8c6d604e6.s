/* _ZN4Path4LoadERKN7Structs4PathEPN6glitch7collada15CColladaFactoryE
 * Path::Load(Structs::Path const&, glitch::collada::CColladaFactory*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14013
 * Address: 0x004aeae0  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Path
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14013
 * Status: analysis listing
 */

004aeae0 <_ZN4Path4LoadERKN7Structs4PathEPN6glitch7collada15CColladaFactoryE>:
  4aeae0:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  4aeae4:	e1a04001 	mov	r4, r1
  4aeae8:	e3a02000 	mov	r2, #0	; 0x0
  4aeaec:	e24dd014 	sub	sp, sp, #20	; 0x14
  4aeaf0:	e1a05000 	mov	r5, r0
  4aeaf4:	ebfc7087 	bl	3cad18 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE>
  4aeaf8:	e5942064 	ldr	r2, [r4, #100]
  4aeafc:	e5943068 	ldr	r3, [r4, #104]
  4aeb00:	e0623003 	rsb	r3, r2, r3
  4aeb04:	e1a03143 	asr	r3, r3, #2
  4aeb08:	e3530002 	cmp	r3, #2	; 0x2
  4aeb0c:	9a00001b 	bls	4aeb80 <_ZN4Path4LoadERKN7Structs4PathEPN6glitch7collada15CColladaFactoryE+0xa0>
  4aeb10:	e3a06000 	mov	r6, #0	; 0x0
  4aeb14:	e30a8aab 	movw	r8, #43691	; 0xaaab
  4aeb18:	e34a8aaa 	movt	r8, #43690	; 0xaaaa
  4aeb1c:	e1a07006 	mov	r7, r6
  4aeb20:	e28da004 	add	sl, sp, #4	; 0x4
  4aeb24:	e0823006 	add	r3, r2, r6
  4aeb28:	e7922006 	ldr	r2, [r2, r6]
  4aeb2c:	edd37a02 	flds	s15, [r3, #8]
  4aeb30:	ed937a01 	flds	s14, [r3, #4]
  4aeb34:	ee062a90 	fmsr	s13, r2
  4aeb38:	eeb87ac7 	fsitos	s14, s14
  4aeb3c:	e1a0100a 	mov	r1, sl
  4aeb40:	e1a00005 	mov	r0, r5
  4aeb44:	e2877001 	add	r7, r7, #1	; 0x1
  4aeb48:	e286600c 	add	r6, r6, #12	; 0xc
  4aeb4c:	eef86ae6 	fsitos	s13, s13
  4aeb50:	ed8d7a02 	fsts	s14, [sp, #8]
  4aeb54:	eef87ae7 	fsitos	s15, s15
  4aeb58:	edcd6a01 	fsts	s13, [sp, #4]
  4aeb5c:	edcd7a03 	fsts	s15, [sp, #12]
  4aeb60:	eb000009 	bl	4aeb8c <_ZN4Path11addWaypointEN6glitch4core8vector3dIfEE>
  4aeb64:	e5942064 	ldr	r2, [r4, #100]
  4aeb68:	e5943068 	ldr	r3, [r4, #104]
  4aeb6c:	e0623003 	rsb	r3, r2, r3
  4aeb70:	e1a03143 	asr	r3, r3, #2
  4aeb74:	e0831398 	umull	r1, r3, r8, r3
  4aeb78:	e15700a3 	cmp	r7, r3, lsr #1
  4aeb7c:	3affffe8 	bcc	4aeb24 <_ZN4Path4LoadERKN7Structs4PathEPN6glitch7collada15CColladaFactoryE+0x44>
  4aeb80:	e5842068 	str	r2, [r4, #104]
  4aeb84:	e28dd014 	add	sp, sp, #20	; 0x14
  4aeb88:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
