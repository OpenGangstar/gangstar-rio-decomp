/* _ZN16PhysicAttributes13SetPhysicInfoERKS_ii
 * PhysicAttributes::SetPhysicInfo(PhysicAttributes const&, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35616
 * Address: 0x003e0fa4  Size: 0x114
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes; source candidate from embedded path
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Alias symbol indices: 35616
 * Status: analysis listing
 */

003e0fa4 <_ZN16PhysicAttributes13SetPhysicInfoERKS_ii>:
  3e0fa4:	e3a0cf9a 	mov	ip, #616	; 0x268
  3e0fa8:	e92d0070 	push	{r4, r5, r6}
  3e0fac:	e5914094 	ldr	r4, [r1, #148]
  3e0fb0:	e003039c 	mul	r3, ip, r3
  3e0fb4:	e5906094 	ldr	r6, [r0, #148]
  3e0fb8:	e002029c 	mul	r2, ip, r2
  3e0fbc:	e0866003 	add	r6, r6, r3
  3e0fc0:	e0845002 	add	r5, r4, r2
  3e0fc4:	edd57a01 	flds	s15, [r5, #4]
  3e0fc8:	edc67a01 	fsts	s15, [r6, #4]
  3e0fcc:	edd57a02 	flds	s15, [r5, #8]
  3e0fd0:	edc67a02 	fsts	s15, [r6, #8]
  3e0fd4:	edd57a03 	flds	s15, [r5, #12]
  3e0fd8:	edc67a03 	fsts	s15, [r6, #12]
  3e0fdc:	e5906094 	ldr	r6, [r0, #148]
  3e0fe0:	edd57a04 	flds	s15, [r5, #16]
  3e0fe4:	e0866003 	add	r6, r6, r3
  3e0fe8:	edc67a04 	fsts	s15, [r6, #16]
  3e0fec:	edd57a05 	flds	s15, [r5, #20]
  3e0ff0:	edc67a05 	fsts	s15, [r6, #20]
  3e0ff4:	edd57a06 	flds	s15, [r5, #24]
  3e0ff8:	edc67a06 	fsts	s15, [r6, #24]
  3e0ffc:	e5906094 	ldr	r6, [r0, #148]
  3e1000:	edd57a07 	flds	s15, [r5, #28]
  3e1004:	e0866003 	add	r6, r6, r3
  3e1008:	edc67a07 	fsts	s15, [r6, #28]
  3e100c:	edd57a08 	flds	s15, [r5, #32]
  3e1010:	edc67a08 	fsts	s15, [r6, #32]
  3e1014:	edd57a09 	flds	s15, [r5, #36]
  3e1018:	edc67a09 	fsts	s15, [r6, #36]
  3e101c:	e794c002 	ldr	ip, [r4, r2]
  3e1020:	e5902094 	ldr	r2, [r0, #148]
  3e1024:	e782c003 	str	ip, [r2, r3]
  3e1028:	edd57a0a 	flds	s15, [r5, #40]
  3e102c:	e5902094 	ldr	r2, [r0, #148]
  3e1030:	e3a0c001 	mov	ip, #1	; 0x1
  3e1034:	e0822003 	add	r2, r2, r3
  3e1038:	edc27a0a 	fsts	s15, [r2, #40]
  3e103c:	edd57a0b 	flds	s15, [r5, #44]
  3e1040:	edc27a0b 	fsts	s15, [r2, #44]
  3e1044:	edd57a0c 	flds	s15, [r5, #48]
  3e1048:	edc27a0c 	fsts	s15, [r2, #48]
  3e104c:	e5902094 	ldr	r2, [r0, #148]
  3e1050:	e0822003 	add	r2, r2, r3
  3e1054:	e5c2c034 	strb	ip, [r2, #52]
  3e1058:	edd57a0e 	flds	s15, [r5, #56]
  3e105c:	e5902094 	ldr	r2, [r0, #148]
  3e1060:	e0822003 	add	r2, r2, r3
  3e1064:	edc27a0e 	fsts	s15, [r2, #56]
  3e1068:	edd57a0f 	flds	s15, [r5, #60]
  3e106c:	edc27a0f 	fsts	s15, [r2, #60]
  3e1070:	edd57a10 	flds	s15, [r5, #64]
  3e1074:	edc27a10 	fsts	s15, [r2, #64]
  3e1078:	e5902094 	ldr	r2, [r0, #148]
  3e107c:	edd57a11 	flds	s15, [r5, #68]
  3e1080:	e0823003 	add	r3, r2, r3
  3e1084:	edc37a11 	fsts	s15, [r3, #68]
  3e1088:	edd57a12 	flds	s15, [r5, #72]
  3e108c:	edc37a12 	fsts	s15, [r3, #72]
  3e1090:	edd57a13 	flds	s15, [r5, #76]
  3e1094:	edc37a13 	fsts	s15, [r3, #76]
  3e1098:	edd17a05 	flds	s15, [r1, #20]
  3e109c:	edc07a05 	fsts	s15, [r0, #20]
  3e10a0:	edd17a06 	flds	s15, [r1, #24]
  3e10a4:	edc07a06 	fsts	s15, [r0, #24]
  3e10a8:	edd17a07 	flds	s15, [r1, #28]
  3e10ac:	edc07a07 	fsts	s15, [r0, #28]
  3e10b0:	e8bd0070 	pop	{r4, r5, r6}
  3e10b4:	e12fff1e 	bx	lr
