/* _ZN16CollisionHelpers15getClosestPointERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE
 * CollisionHelpers::getClosestPoint(glitch::core::line3d<float> const&, glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11264
 * Address: 0x003c8fc4  Size: 0x168
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CollisionHelpers
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11264
 * Status: analysis listing
 */

003c8fc4 <_ZN16CollisionHelpers15getClosestPointERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE>:
  3c8fc4:	e92d4070 	push	{r4, r5, r6, lr}
  3c8fc8:	edd15a00 	flds	s11, [r1]
  3c8fcc:	ed914a03 	flds	s8, [r1, #12]
  3c8fd0:	eef45a44 	fcmps	s11, s8
  3c8fd4:	e24dd028 	sub	sp, sp, #40	; 0x28
  3c8fd8:	e1a04001 	mov	r4, r1
  3c8fdc:	e1a05000 	mov	r5, r0
  3c8fe0:	eef1fa10 	fmstat
  3c8fe4:	1a000011 	bne	3c9030 <_ZN16CollisionHelpers15getClosestPointERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE+0x6c>
  3c8fe8:	ed915a01 	flds	s10, [r1, #4]
  3c8fec:	ed917a04 	flds	s14, [r1, #16]
  3c8ff0:	eeb45a47 	fcmps	s10, s14
  3c8ff4:	eef1fa10 	fmstat
  3c8ff8:	1a00003c 	bne	3c90f0 <_ZN16CollisionHelpers15getClosestPointERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE+0x12c>
  3c8ffc:	edd14a02 	flds	s9, [r1, #8]
  3c9000:	edd16a05 	flds	s13, [r1, #20]
  3c9004:	eef44a66 	fcmps	s9, s13
  3c9008:	eef1fa10 	fmstat
  3c900c:	1a00000b 	bne	3c9040 <_ZN16CollisionHelpers15getClosestPointERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE+0x7c>
  3c9010:	edc55a00 	fsts	s11, [r5]
  3c9014:	edd47a01 	flds	s15, [r4, #4]
  3c9018:	edc57a01 	fsts	s15, [r5, #4]
  3c901c:	edd47a02 	flds	s15, [r4, #8]
  3c9020:	edc57a02 	fsts	s15, [r5, #8]
  3c9024:	e1a00005 	mov	r0, r5
  3c9028:	e28dd028 	add	sp, sp, #40	; 0x28
  3c902c:	e8bd8070 	pop	{r4, r5, r6, pc}
  3c9030:	ed915a01 	flds	s10, [r1, #4]
  3c9034:	edd14a02 	flds	s9, [r1, #8]
  3c9038:	ed917a04 	flds	s14, [r1, #16]
  3c903c:	edd16a05 	flds	s13, [r1, #20]
  3c9040:	ee377a45 	fsubs	s14, s14, s10
  3c9044:	edd22a01 	flds	s5, [r2, #4]
  3c9048:	ed923a00 	flds	s6, [r2]
  3c904c:	edd23a02 	flds	s7, [r2, #8]
  3c9050:	ee677a07 	fmuls	s15, s14, s14
  3c9054:	ed8d7a08 	fsts	s14, [sp, #32]
  3c9058:	ee346a65 	fsubs	s12, s8, s11
  3c905c:	ee467a06 	fmacs	s15, s12, s12
  3c9060:	ed8d6a07 	fsts	s12, [sp, #28]
  3c9064:	ee325ac5 	fsubs	s10, s5, s10
  3c9068:	ee766ae4 	fsubs	s13, s13, s9
  3c906c:	ee257a07 	fmuls	s14, s10, s14
  3c9070:	edcd6a09 	fsts	s13, [sp, #36]
  3c9074:	ee335a65 	fsubs	s10, s6, s11
  3c9078:	ee467aa6 	fmacs	s15, s13, s13
  3c907c:	ee057a06 	fmacs	s14, s10, s12
  3c9080:	ee734ae4 	fsubs	s9, s7, s9
  3c9084:	eef57ac0 	fcmpezs	s15
  3c9088:	ee047aa6 	fmacs	s14, s9, s13
  3c908c:	eef1fa10 	fmstat
  3c9090:	ca000019 	bgt	3c90fc <_ZN16CollisionHelpers15getClosestPointERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE+0x138>
  3c9094:	eeb57ac0 	fcmpezs	s14
  3c9098:	eef1fa10 	fmstat
  3c909c:	caffffdb 	bgt	3c9010 <_ZN16CollisionHelpers15getClosestPointERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE+0x4c>
  3c90a0:	eef47ac7 	fcmpes	s15, s14
  3c90a4:	eef1fa10 	fmstat
  3c90a8:	ca000019 	bgt	3c9114 <_ZN16CollisionHelpers15getClosestPointERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE+0x150>
  3c90ac:	eec76a27 	fdivs	s13, s14, s15
  3c90b0:	e28d6010 	add	r6, sp, #16	; 0x10
  3c90b4:	e1a00006 	mov	r0, r6
  3c90b8:	e28d101c 	add	r1, sp, #28	; 0x1c
  3c90bc:	ee162a90 	fmrs	r2, s13
  3c90c0:	eb00addd 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  3c90c4:	e1a01004 	mov	r1, r4
  3c90c8:	e1a02006 	mov	r2, r6
  3c90cc:	e28d0004 	add	r0, sp, #4	; 0x4
  3c90d0:	eb00adb0 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  3c90d4:	eddd7a02 	flds	s15, [sp, #8]
  3c90d8:	edc57a01 	fsts	s15, [r5, #4]
  3c90dc:	eddd7a03 	flds	s15, [sp, #12]
  3c90e0:	edc57a02 	fsts	s15, [r5, #8]
  3c90e4:	eddd7a01 	flds	s15, [sp, #4]
  3c90e8:	edc57a00 	fsts	s15, [r5]
  3c90ec:	eaffffcc 	b	3c9024 <_ZN16CollisionHelpers15getClosestPointERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE+0x60>
  3c90f0:	edd14a02 	flds	s9, [r1, #8]
  3c90f4:	edd16a05 	flds	s13, [r1, #20]
  3c90f8:	eaffffd0 	b	3c9040 <_ZN16CollisionHelpers15getClosestPointERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE+0x7c>
  3c90fc:	eeb57ac0 	fcmpezs	s14
  3c9100:	eef1fa10 	fmstat
  3c9104:	4affffc1 	bmi	3c9010 <_ZN16CollisionHelpers15getClosestPointERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE+0x4c>
  3c9108:	eef47ac7 	fcmpes	s15, s14
  3c910c:	eef1fa10 	fmstat
  3c9110:	5affffe5 	bpl	3c90ac <_ZN16CollisionHelpers15getClosestPointERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE+0xe8>
  3c9114:	ed854a00 	fsts	s8, [r5]
  3c9118:	edd47a04 	flds	s15, [r4, #16]
  3c911c:	edc57a01 	fsts	s15, [r5, #4]
  3c9120:	edd47a05 	flds	s15, [r4, #20]
  3c9124:	edc57a02 	fsts	s15, [r5, #8]
  3c9128:	eaffffbd 	b	3c9024 <_ZN16CollisionHelpers15getClosestPointERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE+0x60>
