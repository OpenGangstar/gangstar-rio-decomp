/* _ZN20SniperControlHandler19handleVirtualButtonEPK15EvVirtualButton
 * SniperControlHandler::handleVirtualButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1481
 * Address: 0x00442870  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:SniperControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1481
 * Status: analysis listing
 */

00442870 <_ZN20SniperControlHandler19handleVirtualButtonEPK15EvVirtualButton>:
  442870:	e591300c 	ldr	r3, [r1, #12]
  442874:	e3530014 	cmp	r3, #20	; 0x14
  442878:	908ff103 	addls	pc, pc, r3, lsl #2
  44287c:	ea00001b 	b	4428f0 <_ZN20SniperControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x80>
  442880:	ea000014 	b	4428d8 <_ZN20SniperControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x68>
  442884:	ea000019 	b	4428f0 <_ZN20SniperControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x80>
  442888:	ea000018 	b	4428f0 <_ZN20SniperControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x80>
  44288c:	ea000017 	b	4428f0 <_ZN20SniperControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x80>
  442890:	ea000016 	b	4428f0 <_ZN20SniperControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x80>
  442894:	ea000015 	b	4428f0 <_ZN20SniperControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x80>
  442898:	ea000014 	b	4428f0 <_ZN20SniperControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x80>
  44289c:	ea000013 	b	4428f0 <_ZN20SniperControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x80>
  4428a0:	ea000012 	b	4428f0 <_ZN20SniperControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x80>
  4428a4:	ea000011 	b	4428f0 <_ZN20SniperControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x80>
  4428a8:	ea000010 	b	4428f0 <_ZN20SniperControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x80>
  4428ac:	ea00000a 	b	4428dc <_ZN20SniperControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x6c>
  4428b0:	ea00000e 	b	4428f0 <_ZN20SniperControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x80>
  4428b4:	ea00000a 	b	4428e4 <_ZN20SniperControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x74>
  4428b8:	ea00000c 	b	4428f0 <_ZN20SniperControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x80>
  4428bc:	ea00000b 	b	4428f0 <_ZN20SniperControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x80>
  4428c0:	ea00000a 	b	4428f0 <_ZN20SniperControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x80>
  4428c4:	ea000009 	b	4428f0 <_ZN20SniperControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x80>
  4428c8:	ea000007 	b	4428ec <_ZN20SniperControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x7c>
  4428cc:	ea000007 	b	4428f0 <_ZN20SniperControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x80>
  4428d0:	eaffffff 	b	4428d4 <_ZN20SniperControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x64>
  4428d4:	ea000064 	b	442a6c <_ZN20SniperControlHandler21handleTakeCoverButtonEPK15EvVirtualButton>
  4428d8:	ea000005 	b	4428f4 <_ZN20SniperControlHandler18handleAttackButtonEPK15EvVirtualButton>
  4428dc:	e3a02001 	mov	r2, #1	; 0x1
  4428e0:	ea000053 	b	442a34 <_ZN20SniperControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButtoni>
  4428e4:	e3e02000 	mvn	r2, #0	; 0x0
  4428e8:	ea000051 	b	442a34 <_ZN20SniperControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButtoni>
  4428ec:	ea000051 	b	442a38 <_ZN20SniperControlHandler15handleExitSightEPK15EvVirtualButton>
  4428f0:	e12fff1e 	bx	lr
