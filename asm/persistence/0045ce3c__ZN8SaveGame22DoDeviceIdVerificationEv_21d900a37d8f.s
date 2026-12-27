/* _ZN8SaveGame22DoDeviceIdVerificationEv
 * SaveGame::DoDeviceIdVerification()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23941
 * Address: 0x0045ce3c  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23941
 * Status: analysis listing
 */

0045ce3c <_ZN8SaveGame22DoDeviceIdVerificationEv>:
  45ce3c:	e92d4030 	push	{r4, r5, lr}
  45ce40:	e24dd024 	sub	sp, sp, #36	; 0x24
  45ce44:	e1a05000 	mov	r5, r0
  45ce48:	e1a0000d 	mov	r0, sp
  45ce4c:	ebffd4d5 	bl	4521a8 <_ZN11Persistence11BlockStringC1Ev>
  45ce50:	e1a00005 	mov	r0, r5
  45ce54:	e1a0100d 	mov	r1, sp
  45ce58:	e1a0400d 	mov	r4, sp
  45ce5c:	eb000015 	bl	45ceb8 <_ZN8SaveGame11GetDeviceIdERN11Persistence11BlockStringE>
  45ce60:	e3500000 	cmp	r0, #0	; 0x0
  45ce64:	0a000010 	beq	45ceac <_ZN8SaveGame22DoDeviceIdVerificationEv+0x70>
  45ce68:	e59d000c 	ldr	r0, [sp, #12]
  45ce6c:	e28d2018 	add	r2, sp, #24	; 0x18
  45ce70:	e28d1014 	add	r1, sp, #20	; 0x14
  45ce74:	e240000c 	sub	r0, r0, #12	; 0xc
  45ce78:	ebfea088 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  45ce7c:	e28d1020 	add	r1, sp, #32	; 0x20
  45ce80:	e5210010 	str	r0, [r1, #-16]!
  45ce84:	e1a00005 	mov	r0, r5
  45ce88:	ebffffcb 	bl	45cdbc <_ZN8SaveGame13CheckDeviceIdESbIcSt11char_traitsIcE13GameAllocatorIcEE>
  45ce8c:	e59d0010 	ldr	r0, [sp, #16]
  45ce90:	e28d101c 	add	r1, sp, #28	; 0x1c
  45ce94:	e240000c 	sub	r0, r0, #12	; 0xc
  45ce98:	ebfea070 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  45ce9c:	e1a0000d 	mov	r0, sp
  45cea0:	ebffd4ea 	bl	452250 <_ZN11Persistence11BlockStringD1Ev>
  45cea4:	e28dd024 	add	sp, sp, #36	; 0x24
  45cea8:	e8bd8030 	pop	{r4, r5, pc}
  45ceac:	e1a0000d 	mov	r0, sp
  45ceb0:	ebffd4e6 	bl	452250 <_ZN11Persistence11BlockStringD1Ev>
  45ceb4:	eafffffa 	b	45cea4 <_ZN8SaveGame22DoDeviceIdVerificationEv+0x68>
