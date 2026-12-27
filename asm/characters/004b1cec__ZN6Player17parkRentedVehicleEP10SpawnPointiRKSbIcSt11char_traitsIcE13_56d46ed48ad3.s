/* _ZN6Player17parkRentedVehicleEP10SpawnPointiRKSbIcSt11char_traitsIcE13GameAllocatorIcEE
 * Player::parkRentedVehicle(SpawnPoint*, int, std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1903
 * Address: 0x004b1cec  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 1903
 * Status: analysis listing
 */

004b1cec <_ZN6Player17parkRentedVehicleEP10SpawnPointiRKSbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  4b1cec:	e2513000 	subs	r3, r1, #0	; 0x0
  4b1cf0:	e92d4010 	push	{r4, lr}
  4b1cf4:	e1a04000 	mov	r4, r0
  4b1cf8:	01a00003 	moveq	r0, r3
  4b1cfc:	08bd8010 	popeq	{r4, pc}
  4b1d00:	e1a00003 	mov	r0, r3
  4b1d04:	e1a01002 	mov	r1, r2
  4b1d08:	eb003b7b 	bl	4c0afc <_ZN10SpawnPoint12spawnAtPlaceEi>
  4b1d0c:	e5840cf8 	str	r0, [r4, #3320]
  4b1d10:	e8bd8010 	pop	{r4, pc}
