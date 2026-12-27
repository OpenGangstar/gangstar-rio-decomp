/* _ZN7Vehicle14isAnyDoorClearEPK9Character
 * Vehicle::isAnyDoorClear(Character const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11289
 * Address: 0x00625144  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 11289
 * Status: analysis listing
 */

00625144 <_ZN7Vehicle14isAnyDoorClearEPK9Character>:
  625144:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  625148:	e59037d4 	ldr	r3, [r0, #2004]
  62514c:	e24dd014 	sub	sp, sp, #20	; 0x14
  625150:	e1a05000 	mov	r5, r0
  625154:	e3530000 	cmp	r3, #0	; 0x0
  625158:	e1a06001 	mov	r6, r1
  62515c:	da000016 	ble	6251bc <_ZN7Vehicle14isAnyDoorClearEPK9Character+0x78>
  625160:	e3a04000 	mov	r4, #0	; 0x0
  625164:	e28d800c 	add	r8, sp, #12	; 0xc
  625168:	e1a0a004 	mov	sl, r4
  62516c:	ea000002 	b	62517c <_ZN7Vehicle14isAnyDoorClearEPK9Character+0x38>
  625170:	e59537d4 	ldr	r3, [r5, #2004]
  625174:	e1530004 	cmp	r3, r4
  625178:	da00000f 	ble	6251bc <_ZN7Vehicle14isAnyDoorClearEPK9Character+0x78>
  62517c:	e5953000 	ldr	r3, [r5]
  625180:	e1a00006 	mov	r0, r6
  625184:	e58da00c 	str	sl, [sp, #12]
  625188:	e59371c4 	ldr	r7, [r3, #452]
  62518c:	ebfd16dc 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  625190:	e1a01004 	mov	r1, r4
  625194:	e1a02006 	mov	r2, r6
  625198:	e1a03008 	mov	r3, r8
  62519c:	e2844001 	add	r4, r4, #1	; 0x1
  6251a0:	e58d0000 	str	r0, [sp]
  6251a4:	e1a00005 	mov	r0, r5
  6251a8:	e12fff37 	blx	r7
  6251ac:	e3500000 	cmp	r0, #0	; 0x0
  6251b0:	0affffee 	beq	625170 <_ZN7Vehicle14isAnyDoorClearEPK9Character+0x2c>
  6251b4:	e3a00001 	mov	r0, #1	; 0x1
  6251b8:	ea000000 	b	6251c0 <_ZN7Vehicle14isAnyDoorClearEPK9Character+0x7c>
  6251bc:	e3a00000 	mov	r0, #0	; 0x0
  6251c0:	e28dd014 	add	sp, sp, #20	; 0x14
  6251c4:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
