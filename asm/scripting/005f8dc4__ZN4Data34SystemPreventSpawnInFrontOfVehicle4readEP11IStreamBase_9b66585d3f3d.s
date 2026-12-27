/* _ZN4Data34SystemPreventSpawnInFrontOfVehicle4readEP11IStreamBase
 * Data::SystemPreventSpawnInFrontOfVehicle::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35722
 * Address: 0x005f8dc4  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::SystemPreventSpawnInFrontOfVehicle
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35722
 * Status: analysis listing
 */

005f8dc4 <_ZN4Data34SystemPreventSpawnInFrontOfVehicle4readEP11IStreamBase>:
  5f8dc4:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f8dc8:	e2807004 	add	r7, r0, #4	; 0x4
  5f8dcc:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f8dd0:	e1a04001 	mov	r4, r1
  5f8dd4:	e591c000 	ldr	ip, [r1]
  5f8dd8:	e1a05000 	mov	r5, r0
  5f8ddc:	e3a02004 	mov	r2, #4	; 0x4
  5f8de0:	e3a03000 	mov	r3, #0	; 0x0
  5f8de4:	e1a00001 	mov	r0, r1
  5f8de8:	e1a01007 	mov	r1, r7
  5f8dec:	e1a0e00f 	mov	lr, pc
  5f8df0:	e59cf014 	ldr	pc, [ip, #20]
  5f8df4:	e1a00007 	mov	r0, r7
  5f8df8:	ebfd3c72 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f8dfc:	e28d6004 	add	r6, sp, #4	; 0x4
  5f8e00:	e594c000 	ldr	ip, [r4]
  5f8e04:	e3a02001 	mov	r2, #1	; 0x1
  5f8e08:	e3a03000 	mov	r3, #0	; 0x0
  5f8e0c:	e1a00004 	mov	r0, r4
  5f8e10:	e2851008 	add	r1, r5, #8	; 0x8
  5f8e14:	e285500c 	add	r5, r5, #12	; 0xc
  5f8e18:	e1a0e00f 	mov	lr, pc
  5f8e1c:	e59cf014 	ldr	pc, [ip, #20]
  5f8e20:	e3a02004 	mov	r2, #4	; 0x4
  5f8e24:	e3a03000 	mov	r3, #0	; 0x0
  5f8e28:	e594c000 	ldr	ip, [r4]
  5f8e2c:	e1a00004 	mov	r0, r4
  5f8e30:	e1a01006 	mov	r1, r6
  5f8e34:	e1a0e00f 	mov	lr, pc
  5f8e38:	e59cf014 	ldr	pc, [ip, #20]
  5f8e3c:	e1a00006 	mov	r0, r6
  5f8e40:	eb0074d6 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f8e44:	e59d1004 	ldr	r1, [sp, #4]
  5f8e48:	e1a00005 	mov	r0, r5
  5f8e4c:	ebfd3eb5 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f8e50:	e1a00005 	mov	r0, r5
  5f8e54:	eb007c22 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f8e58:	e59d2004 	ldr	r2, [sp, #4]
  5f8e5c:	e3a03000 	mov	r3, #0	; 0x0
  5f8e60:	e1a01000 	mov	r1, r0
  5f8e64:	e1a00004 	mov	r0, r4
  5f8e68:	ebf6596c 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f8e6c:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f8e70:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
