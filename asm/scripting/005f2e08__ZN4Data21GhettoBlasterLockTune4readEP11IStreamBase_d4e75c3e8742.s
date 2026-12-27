/* _ZN4Data21GhettoBlasterLockTune4readEP11IStreamBase
 * Data::GhettoBlasterLockTune::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10783
 * Address: 0x005f2e08  Size: 0xec
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::GhettoBlasterLockTune
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10783
 * Status: analysis listing
 */

005f2e08 <_ZN4Data21GhettoBlasterLockTune4readEP11IStreamBase>:
  5f2e08:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f2e0c:	e2806004 	add	r6, r0, #4	; 0x4
  5f2e10:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f2e14:	e1a04001 	mov	r4, r1
  5f2e18:	e591c000 	ldr	ip, [r1]
  5f2e1c:	e1a05000 	mov	r5, r0
  5f2e20:	e3a02004 	mov	r2, #4	; 0x4
  5f2e24:	e3a03000 	mov	r3, #0	; 0x0
  5f2e28:	e1a00001 	mov	r0, r1
  5f2e2c:	e1a01006 	mov	r1, r6
  5f2e30:	e1a0e00f 	mov	lr, pc
  5f2e34:	e59cf014 	ldr	pc, [ip, #20]
  5f2e38:	e28d7004 	add	r7, sp, #4	; 0x4
  5f2e3c:	e1a00006 	mov	r0, r6
  5f2e40:	e2856008 	add	r6, r5, #8	; 0x8
  5f2e44:	ebfd545f 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f2e48:	e594c000 	ldr	ip, [r4]
  5f2e4c:	e3a02004 	mov	r2, #4	; 0x4
  5f2e50:	e3a03000 	mov	r3, #0	; 0x0
  5f2e54:	e1a00004 	mov	r0, r4
  5f2e58:	e1a01007 	mov	r1, r7
  5f2e5c:	e1a0e00f 	mov	lr, pc
  5f2e60:	e59cf014 	ldr	pc, [ip, #20]
  5f2e64:	e1a00007 	mov	r0, r7
  5f2e68:	eb008ccc 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f2e6c:	e59d1004 	ldr	r1, [sp, #4]
  5f2e70:	e1a00006 	mov	r0, r6
  5f2e74:	e3a07000 	mov	r7, #0	; 0x0
  5f2e78:	ebfd56aa 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f2e7c:	e1a00006 	mov	r0, r6
  5f2e80:	eb009417 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f2e84:	e59d2004 	ldr	r2, [sp, #4]
  5f2e88:	e1a03007 	mov	r3, r7
  5f2e8c:	e285500c 	add	r5, r5, #12	; 0xc
  5f2e90:	e1a0600d 	mov	r6, sp
  5f2e94:	e1a01000 	mov	r1, r0
  5f2e98:	e1a00004 	mov	r0, r4
  5f2e9c:	ebf6715f 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f2ea0:	e3a02004 	mov	r2, #4	; 0x4
  5f2ea4:	e3a03000 	mov	r3, #0	; 0x0
  5f2ea8:	e594c000 	ldr	ip, [r4]
  5f2eac:	e1a00004 	mov	r0, r4
  5f2eb0:	e1a0100d 	mov	r1, sp
  5f2eb4:	e1a0e00f 	mov	lr, pc
  5f2eb8:	e59cf014 	ldr	pc, [ip, #20]
  5f2ebc:	e1a0000d 	mov	r0, sp
  5f2ec0:	eb008cb6 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f2ec4:	e59d1000 	ldr	r1, [sp]
  5f2ec8:	e1a00005 	mov	r0, r5
  5f2ecc:	ebfd5695 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f2ed0:	e1a00005 	mov	r0, r5
  5f2ed4:	eb009402 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f2ed8:	e1a03007 	mov	r3, r7
  5f2edc:	e59d2000 	ldr	r2, [sp]
  5f2ee0:	e1a01000 	mov	r1, r0
  5f2ee4:	e1a00004 	mov	r0, r4
  5f2ee8:	ebf6714c 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f2eec:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f2ef0:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
