Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797042913;
	b=mHQwa8SkYWryz4hMUdYU74HNgXfHG3WLm9aMH0ENZ3cEJ6DnNmHR5CAf66f4LL+BPsB5
	 wNZZHv4gOJQtAIRXMMDvUpB7Q1Pa76elLUHIieCGyc2Ozfb1bXLsPcCDUp6e1z/6HkK0B
	 2EZQn6dPvPYQBBICo+Rb7bMOigbEEKRTX4f9ypJeR8WywB4YE0wk28NW+tEEpqdpPXMO8
	 TxZNPkzJ7qWp1lbj87zNk+zejP69kN66XefPclrprJnn8YFA0wa3nVSE9pBmlVGRnJTyM
	 Mz0wIfiMgP5W2Uz6d8X0F3/je2ExQqDP7llJkcJYeY5pj2FGdO8teW6XfxX4oduSSRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797042913;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9P3dZQyGADbs1jUIxwfKE2CUTbnAq4p+08kY890COW0=;
	b=kUI1Yezm89Xnx5WiecUlELpUCvGCN5lwh5wQ2AmTRDSV1PEzb18KY7NCAXIAcbW0MyO8
	 VeZ1UjkNDIUsYr/FfvENr2NN4PLlFGAezCgJdO1za6wj97fcsS5TKhiZMcEYRY02l9GQl
	 M8MKWNPr63se+Jbkl4ce/YnJA21JvTem973hPlThP6pBLtuNWNMcTCXhklzUCRxmtkngu
	 w/QauPlavYgqsQV2DT4wroyFYQ7dN3xGIFvj75gTffBQexIMdQ4uYZ3tbYDS0/Wz9u1yX
	 5Qylb0QH6u0fxKemXH7PlVYg4jJtZltS7p+RQ2o1JHQvKys3bOcg83W0Bp1KKxveE1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=zEDcr2vW;
	arc=none smtp.remote-ip=109.224.244.28
Received: from mail-24428.protonmail.ch (mail-24428.protonmail.ch [109.224.244.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34855606A31A
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 02:35:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34855606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=zEDcr2vW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797042906; x=1797302106;
	bh=9P3dZQyGADbs1jUIxwfKE2CUTbnAq4p+08kY890COW0=;
	h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=zEDcr2vWoCSAoO9xNbimKqam/WffO2VCKPHtOoK3eRKcPCaGW58mxeLyBFKoAkpz/
	 FtevJYFuaD+mc2rAfPJTS/Gleb9s9sV7h1EyfKKgLHzaGJ3M0Bq3PDghzKQrDw1yYD
	 nqt1jCq5v2xJzlhOM6GzjIxrVt9jjDr335zcMDtb/tNhaUkXWhm3gmHE/8G4ADngfT
	 qP5UQ5+9oX/vMJYeXPhkP775ymHUJZjSeYuqxS1VWJUttW9wm3QPXMR3GonXRrixqL
	 ZZOI0ByVH2m6O/Yr8yRX0VRMLU9fQif1SGyVQF3YIGpiq71lNZnu9lVo3Xzn+JWImo
	 9s7hP2NuXxonw==
Date: Sat, 12 Dec 2026 02:35:03 +0000
To: "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>
From: aukiqu <aukiqu@proton.me>
Subject: ALSA: hda/tas2781: ASUS Vivobook 16 Flip TP3607SA (1043:3e30) speakers nearly silent, "Get speaker id gpio failed -2"
Message-ID: <F0DPzD0mb5d9VMRe4H7KjXPiZEP1QRYpXu7Qlq8O7nu7qNqMaYZUUEyaHygl7PebeEowbDwcjA_LQEN5rIzh79rDVqRqTj71eWmwvZsTI6c=@proton.me>
Feedback-ID: 157912632:user:proton
X-Pm-Message-ID: cda1486f9c5431c1960db8a41810a2fb05782465
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Laptop: ASUS Vivobook 16 Flip TP3607SA, Lunar Lake-M, Debian 13, kernel 7.1=
.13+deb13-amd64, BIOS [your version]. Dual boots with Windows, where the sp=
eakers work normally.

The ALC294 quirk for 1043:3e30 applies and tas2781-hda binds, but probe log=
s "Get speaker id gpio failed -2" and the amp never requests firmware. Inte=
rnal speakers are almost inaudible at max volume. Headphones, Bluetooth and=
 HDMI work.

Upstream linux-firmware contains `ti/audio/tas2781/TAS2XXX3E300.bin` and `T=
AS2XXX3E301.bin`, which I installed in `/lib/firmware/ti/audio/tas2781/` an=
d rebuilt the initramfs. No firmware request appears in dmesg afterwards.

Relevant dmesg and alsa-info output attached. Happy to test patches. Is the=
re a fallback for when the ACPI speaker-ID GPIO is missing, or does this mo=
del need an ACPI quirk?

=E2=9D=AF sudo dmesg | grep -iE 'tas2|tias'[sudo] password for jking:
[    5.923181] tas2781-hda i2c-TIAS2781:00: Get speaker id gpio failed -2.
[    6.637917] snd_hda_codec_alc269 ehdaudio0D0: bound i2c-TIAS2781:00 (ops=
 tas2781_hda_comp_ops [snd_hda_scodec_tas2781_i2c])


Alsa info output:
upload=3Dtrue&script=3Dtrue&cardinfo=3D
!!################################
!!ALSA Information Script v 0.5.3
!!################################

!!Script ran on: Sat Nov 28 19:29:19 UTC 2026


!!Linux Distribution
!!------------------

Debian GNU/Linux 13 \n \l PRETTY_NAME=3D"Debian GNU/Linux 13 (trixie)" NAME=
=3D"Debian GNU/Linux" DEBIAN_VERSION_FULL=3D13.8 ID=3Ddebian HOME_URL=3D"ht=
tps://www.debian.org/" SUPPORT_URL=3D"https://www.debian.org/support" BUG_R=
EPORT_URL=3D"https://bugs.debian.org/"


!!DMI Information
!!---------------

Manufacturer:      ASUSTeK COMPUTER INC.
Product Name:      ASUS Vivobook 16 Flip TP3607SA_TP3607SA
Product Version:   1.0
Firmware Version:  TP3607SA.304
System SKU:       =20
Board Vendor:      ASUSTeK COMPUTER INC.
Board Name:        TP3607SA


!!ACPI Device Status Information
!!---------------

/sys/bus/acpi/devices/ACPI0003:00/status =09 15
/sys/bus/acpi/devices/ACPI000C:00/status =09 15
/sys/bus/acpi/devices/ACPI000E:00/status =09 15
/sys/bus/acpi/devices/ASCF1201:00/status =09 15
/sys/bus/acpi/devices/ASUH2024:00/status =09 15
/sys/bus/acpi/devices/ASUS2018:00/status =09 15
/sys/bus/acpi/devices/INT33A1:00/status =09 15
/sys/bus/acpi/devices/INT33D3:00/status =09 15
/sys/bus/acpi/devices/INT340E:00/status =09 15
/sys/bus/acpi/devices/INTC105D:00/status =09 15
/sys/bus/acpi/devices/INTC105D:01/status =09 15
/sys/bus/acpi/devices/INTC105D:02/status =09 15
/sys/bus/acpi/devices/INTC105D:03/status =09 15
/sys/bus/acpi/devices/INTC105D:04/status =09 15
/sys/bus/acpi/devices/INTC1068:00/status =09 15
/sys/bus/acpi/devices/INTC1069:01/status =09 15
/sys/bus/acpi/devices/INTC1069:02/status =09 15
/sys/bus/acpi/devices/INTC1069:03/status =09 15
/sys/bus/acpi/devices/INTC1069:04/status =09 15
/sys/bus/acpi/devices/INTC1069:05/status =09 15
/sys/bus/acpi/devices/INTC1069:06/status =09 15
/sys/bus/acpi/devices/INTC1069:07/status =09 15
/sys/bus/acpi/devices/INTC107B:00/status =09 15
/sys/bus/acpi/devices/INTC109D:00/status =09 15
/sys/bus/acpi/devices/LNXPOWER:01/status =09 1
/sys/bus/acpi/devices/LNXPOWER:03/status =09 1
/sys/bus/acpi/devices/LNXPOWER:04/status =09 1
/sys/bus/acpi/devices/LNXPOWER:07/status =09 1
/sys/bus/acpi/devices/LNXPOWER:08/status =09 1
/sys/bus/acpi/devices/LNXPOWER:0a/status =09 1
/sys/bus/acpi/devices/MSFT0001:00/status =09 15
/sys/bus/acpi/devices/MSFT0101:00/status =09 15
/sys/bus/acpi/devices/PNP0103:00/status =09 15
/sys/bus/acpi/devices/PNP0A05:00/status =09 15
/sys/bus/acpi/devices/PNP0C02:01/status =09 8
/sys/bus/acpi/devices/PNP0C02:02/status =09 8
/sys/bus/acpi/devices/PNP0C02:04/status =09 8
/sys/bus/acpi/devices/PNP0C02:06/status =09 3
/sys/bus/acpi/devices/PNP0C02:07/status =09 3
/sys/bus/acpi/devices/PNP0C0A:03/status =09 31
/sys/bus/acpi/devices/PNP0C0C:00/status =09 15
/sys/bus/acpi/devices/PNP0C0E:00/status =09 11
/sys/bus/acpi/devices/PNP0C0F:00/status =09 9
/sys/bus/acpi/devices/PNP0C0F:01/status =09 9
/sys/bus/acpi/devices/PNP0C0F:02/status =09 9
/sys/bus/acpi/devices/PNP0C0F:03/status =09 9
/sys/bus/acpi/devices/PNP0C0F:04/status =09 9
/sys/bus/acpi/devices/PNP0C0F:05/status =09 9
/sys/bus/acpi/devices/PNP0C0F:06/status =09 9
/sys/bus/acpi/devices/PNP0C0F:07/status =09 9
/sys/bus/acpi/devices/PRP00001:00/status =09 15
/sys/bus/acpi/devices/PRP00001:01/status =09 11
/sys/bus/acpi/devices/TIAS2781:00/status =09 15
/sys/bus/acpi/devices/TXNW3643:01/status =09 15
/sys/bus/acpi/devices/USBC000:00/status =09 15
/sys/bus/acpi/devices/WDHT1F01:00/status =09 15
/sys/bus/acpi/devices/device:1f/status =09 15
/sys/bus/acpi/devices/device:34/status =09 15
/sys/bus/acpi/devices/device:45/status =09 15
/sys/bus/acpi/devices/device:46/status =09 15
/sys/bus/acpi/devices/device:47/status =09 15
/sys/bus/acpi/devices/device:49/status =09 15
/sys/bus/acpi/devices/device:4a/status =09 15
/sys/bus/acpi/devices/device:4b/status =09 15
/sys/bus/acpi/devices/device:51/status =09 15
/sys/bus/acpi/devices/device:58/status =09 15
/sys/bus/acpi/devices/device:5a/status =09 15


!!ACPI SoundWire Device Status Information
!!---------------



!!Kernel Information
!!------------------

Kernel release:    #1 SMP PREEMPT_DYNAMIC Debian 7.1.13-1~bpo13+1 (2026-09-=
15)
Operating System:  GNU/Linux
Architecture:      x86_64
Processor:         unknown
SMP Enabled:       Yes


!!ALSA Version
!!------------

Driver version:     k7.1.13+deb13-amd64
Library version:   =20
Utilities version:  1.2.14


!!Loaded ALSA modules
!!-------------------

snd_soc_skl_hda_dsp (card 0)


!!Sound Servers on this system
!!----------------------------

PipeWire:
      Installed - Yes (/usr/bin/pipewire)
      Running - Yes

No sound servers found.


!!Soundcards recognised by ALSA
!!-----------------------------

 0 [sofhdadsp      ]: sof-hda-dsp - sof-hda-dsp
                      ASUSTeKCOMPUTERINC.-ASUSVivobook16FlipTP3607SA_TP3607=
SA-1.0-TP3607SA


!!PCI Soundcards installed in the system
!!--------------------------------------

00:1f.3 Multimedia audio controller [0401]: Intel Corporation Lunar Lake-M =
HD Audio Controller [8086:a828] (rev 10)
=09DeviceName: Onboard - Sound


!!Modprobe options (Sound related)
!!--------------------------------

snd_pcsp: index=3D-2
snd_atiixp_modem: index=3D-2
snd_intel8x0m: index=3D-2
snd_via82xx_modem: index=3D-2


!!Loaded sound module options
!!---------------------------

!!Module: snd_soc_skl_hda_dsp
=09* :=20


!!Sysfs card info
!!---------------

!!Card: /sys/class/sound/card0
Driver: /sys/bus/platform/drivers/skl_hda_dsp_generic
Tree:
=09/sys/class/sound/card0
=09|-- controlC0
=09|   |-- dev
=09|   |-- device -> ../../card0
=09|   |-- led-mic -> ../../../../../../virtual/sound/ctl-led/mic/card0
=09|   |-- led-speaker -> ../../../../../../virtual/sound/ctl-led/speaker/c=
ard0
=09|   |-- power
=09|   |-- subsystem -> ../../../../../../../class/sound
=09|   `-- uevent
=09|-- device -> ../../../skl_hda_dsp_generic
=09|-- hwC0D0
=09|   |-- afg
=09|   |-- chip_name
=09|   |-- clear
=09|   |-- dev
=09|   |-- device -> ../../card0
=09|   |-- driver_pin_configs
=09|   |-- hints
=09|   |-- init_pin_configs
=09|   |-- init_verbs
=09|   |-- mfg
=09|   |-- modelname
=09|   |-- power
=09|   |-- power_off_acct
=09|   |-- power_on_acct
=09|   |-- reconfig
=09|   |-- revision_id
=09|   |-- subsystem -> ../../../../../../../class/sound
=09|   |-- subsystem_id
=09|   |-- uevent
=09|   |-- user_pin_configs
=09|   |-- vendor_id
=09|   `-- vendor_name
=09|-- hwC0D2
=09|   |-- afg
=09|   |-- chip_name
=09|   |-- clear
=09|   |-- dev
=09|   |-- device -> ../../card0
=09|   |-- driver_pin_configs
=09|   |-- hints
=09|   |-- init_pin_configs
=09|   |-- init_verbs
=09|   |-- mfg
=09|   |-- modelname
=09|   |-- power
=09|   |-- power_off_acct
=09|   |-- power_on_acct
=09|   |-- reconfig
=09|   |-- revision_id
=09|   |-- subsystem -> ../../../../../../../class/sound
=09|   |-- subsystem_id
=09|   |-- uevent
=09|   |-- user_pin_configs
=09|   |-- vendor_id
=09|   `-- vendor_name
=09|-- id
=09|-- input21
=09|   |-- capabilities
=09|   |-- device -> ../../card0
=09|   |-- event13
=09|   |-- id
=09|   |-- inhibited
=09|   |-- modalias
=09|   |-- name
=09|   |-- phys
=09|   |-- power
=09|   |-- properties
=09|   |-- subsystem -> ../../../../../../../class/input
=09|   |-- uevent
=09|   `-- uniq
=09|-- input22
=09|   |-- capabilities
=09|   |-- device -> ../../card0
=09|   |-- event14
=09|   |-- id
=09|   |-- inhibited
=09|   |-- modalias
=09|   |-- name
=09|   |-- phys
=09|   |-- power
=09|   |-- properties
=09|   |-- subsystem -> ../../../../../../../class/input
=09|   |-- uevent
=09|   `-- uniq
=09|-- input23
=09|   |-- capabilities
=09|   |-- device -> ../../card0
=09|   |-- event15
=09|   |-- id
=09|   |-- inhibited
=09|   |-- modalias
=09|   |-- name
=09|   |-- phys
=09|   |-- power
=09|   |-- properties
=09|   |-- subsystem -> ../../../../../../../class/input
=09|   |-- uevent
=09|   `-- uniq
=09|-- input24
=09|   |-- capabilities
=09|   |-- device -> ../../card0
=09|   |-- event16
=09|   |-- id
=09|   |-- inhibited
=09|   |-- modalias
=09|   |-- name
=09|   |-- phys
=09|   |-- power
=09|   |-- properties
=09|   |-- subsystem -> ../../../../../../../class/input
=09|   |-- uevent
=09|   `-- uniq
=09|-- number
=09|-- pcmC0D0c
=09|   |-- dev
=09|   |-- device -> ../../card0
=09|   |-- pcm_class
=09|   |-- power
=09|   |-- subsystem -> ../../../../../../../class/sound
=09|   `-- uevent
=09|-- pcmC0D0p
=09|   |-- dev
=09|   |-- device -> ../../card0
=09|   |-- pcm_class
=09|   |-- power
=09|   |-- subsystem -> ../../../../../../../class/sound
=09|   `-- uevent
=09|-- pcmC0D31p
=09|   |-- dev
=09|   |-- device -> ../../card0
=09|   |-- pcm_class
=09|   |-- power
=09|   |-- subsystem -> ../../../../../../../class/sound
=09|   `-- uevent
=09|-- pcmC0D3p
=09|   |-- dev
=09|   |-- device -> ../../card0
=09|   |-- pcm_class
=09|   |-- power
=09|   |-- subsystem -> ../../../../../../../class/sound
=09|   `-- uevent
=09|-- pcmC0D4p
=09|   |-- dev
=09|   |-- device -> ../../card0
=09|   |-- pcm_class
=09|   |-- power
=09|   |-- subsystem -> ../../../../../../../class/sound
=09|   `-- uevent
=09|-- pcmC0D5p
=09|   |-- dev
=09|   |-- device -> ../../card0
=09|   |-- pcm_class
=09|   |-- power
=09|   |-- subsystem -> ../../../../../../../class/sound
=09|   `-- uevent
=09|-- pcmC0D6c
=09|   |-- dev
=09|   |-- device -> ../../card0
=09|   |-- pcm_class
=09|   |-- power
=09|   |-- subsystem -> ../../../../../../../class/sound
=09|   `-- uevent
=09|-- power
=09|   |-- async
=09|   |-- autosuspend_delay_ms
=09|   |-- control
=09|   |-- runtime_active_kids
=09|   |-- runtime_active_time
=09|   |-- runtime_enabled
=09|   |-- runtime_status
=09|   |-- runtime_suspended_time
=09|   `-- runtime_usage
=09|-- subsystem -> ../../../../../../class/sound
=09`-- uevent


!!Sysfs ctl-led info
!!---------------

!!CTL-LED: /sys/class/sound/ctl-led/mic/card0
List: 49

!!CTL-LED: /sys/class/sound/ctl-led/speaker/card0
List:=20

!!HDA-Intel Codec information
!!---------------------------
--startcollapse--

Codec: Realtek ALC294
Address: 0
AFG Function Id: 0x1 (unsol 1)
Vendor Id: 0x10ec0294
Subsystem Id: 0x10433e30
Revision Id: 0x100004
No Modem Function Group found
Default PCM:
    rates [0x560]: 44100 48000 96000 192000
    bits [0xe]: 16 20 24
    formats [0x1]: PCM
Default Amp-In caps: N/A
Default Amp-Out caps: N/A
State of AFG node 0x01:
  Power states:  D0 D1 D2 D3 D3cold CLKSTOP EPSS
  Power: setting=3DD0, actual=3DD0
GPIO: io=3D4, o=3D0, i=3D0, unsolicited=3D1, wake=3D0
  IO[0]: enable=3D0, dir=3D0, wake=3D0, sticky=3D0, data=3D0, unsol=3D0
  IO[1]: enable=3D0, dir=3D0, wake=3D0, sticky=3D0, data=3D0, unsol=3D0
  IO[2]: enable=3D0, dir=3D0, wake=3D0, sticky=3D0, data=3D0, unsol=3D0
  IO[3]: enable=3D0, dir=3D0, wake=3D0, sticky=3D0, data=3D0, unsol=3D0
Node 0x02 [Audio Output] wcaps 0x41d: Stereo Amp-Out
  Amp-Out caps: ofs=3D0x57, nsteps=3D0x57, stepsize=3D0x02, mute=3D0
  Amp-Out vals:  [0x57 0x57]
  Converter: stream=3D0, channel=3D0
  PCM:
    rates [0x60]: 44100 48000
    bits [0xe]: 16 20 24
    formats [0x1]: PCM
  Power states:  D0 D1 D2 D3 EPSS
  Power: setting=3DD0, actual=3DD0
Node 0x03 [Audio Output] wcaps 0x41d: Stereo Amp-Out
  Control: name=3D"Line Out Playback Volume", index=3D0, device=3D0
    ControlAmp: chs=3D3, dir=3DOut, idx=3D0, ofs=3D0
  Amp-Out caps: ofs=3D0x57, nsteps=3D0x57, stepsize=3D0x02, mute=3D0
  Amp-Out vals:  [0x00 0x00]
  Converter: stream=3D0, channel=3D0
  PCM:
    rates [0x60]: 44100 48000
    bits [0xe]: 16 20 24
    formats [0x1]: PCM
  Power states:  D0 D1 D2 D3 EPSS
  Power: setting=3DD0, actual=3DD0
Node 0x04 [Vendor Defined Widget] wcaps 0xf00000: Mono
Node 0x05 [Vendor Defined Widget] wcaps 0xf00000: Mono
Node 0x06 [Audio Output] wcaps 0x411: Stereo
  Converter: stream=3D0, channel=3D0
  PCM:
    rates [0x40]: 48000
    bits [0xe]: 16 20 24
    formats [0x1]: PCM
  Power states:  D0 D1 D2 D3 EPSS
  Power: setting=3DD0, actual=3DD0
Node 0x07 [Audio Input] wcaps 0x10051b: Stereo Amp-In
  Amp-In caps: ofs=3D0x17, nsteps=3D0x3f, stepsize=3D0x02, mute=3D1
  Amp-In vals:  [0x97 0x97]
  Converter: stream=3D0, channel=3D0
  SDI-Select: 0
  PCM:
    rates [0x560]: 44100 48000 96000 192000
    bits [0xe]: 16 20 24
    formats [0x1]: PCM
  Power states:  D0 D1 D2 D3 EPSS
  Power: setting=3DD0, actual=3DD0
  Connection: 1
     0x24
Node 0x08 [Audio Input] wcaps 0x10051b: Stereo Amp-In
  Amp-In caps: ofs=3D0x17, nsteps=3D0x3f, stepsize=3D0x02, mute=3D1
  Amp-In vals:  [0x97 0x97]
  Converter: stream=3D0, channel=3D0
  SDI-Select: 0
  PCM:
    rates [0x560]: 44100 48000 96000 192000
    bits [0xe]: 16 20 24
    formats [0x1]: PCM
  Power states:  D0 D1 D2 D3 EPSS
  Power: setting=3DD0, actual=3DD0
  Connection: 1
     0x23
Node 0x09 [Audio Input] wcaps 0x10051b: Stereo Amp-In
  Amp-In caps: ofs=3D0x17, nsteps=3D0x3f, stepsize=3D0x02, mute=3D1
  Amp-In vals:  [0x97 0x97]
  Converter: stream=3D0, channel=3D0
  SDI-Select: 0
  PCM:
    rates [0x560]: 44100 48000 96000 192000
    bits [0xe]: 16 20 24
    formats [0x1]: PCM
  Power states:  D0 D1 D2 D3 EPSS
  Power: setting=3DD0, actual=3DD0
  Connection: 1
     0x22
Node 0x0a [Audio Input] wcaps 0x100711: Stereo Digital
  Converter: stream=3D0, channel=3D0
  SDI-Select: 0
  Digital:
  Digital category: 0x0
  IEC Coding Type: 0x0
  PCM:
    rates [0x560]: 44100 48000 96000 192000
    bits [0xe]: 16 20 24
    formats [0x1]: PCM
  Power states:  D0 D1 D2 D3 EPSS
  Power: setting=3DD0, actual=3DD0
  Connection: 1
     0x1f
Node 0x0b [Vendor Defined Widget] wcaps 0xf00000: Mono
Node 0x0c [Vendor Defined Widget] wcaps 0xf00000: Mono
Node 0x0d [Vendor Defined Widget] wcaps 0xf00000: Mono
Node 0x0e [Vendor Defined Widget] wcaps 0xf00000: Mono
Node 0x0f [Vendor Defined Widget] wcaps 0xf00000: Mono
Node 0x10 [Vendor Defined Widget] wcaps 0xf00000: Mono
Node 0x11 [Vendor Defined Widget] wcaps 0xf00000: Mono
Node 0x12 [Pin Complex] wcaps 0x40040b: Stereo Amp-In
  Amp-In caps: ofs=3D0x00, nsteps=3D0x03, stepsize=3D0x27, mute=3D0
  Amp-In vals:  [0x00 0x00]
  Pincap 0x00000020: IN
  Pin Default 0x40000000: [N/A] Line Out at Ext N/A
    Conn =3D Unknown, Color =3D Unknown
    DefAssociation =3D 0x0, Sequence =3D 0x0
  Pin-ctls: 0x00:
  Power states:  D0 D1 D2 D3 EPSS
  Power: setting=3DD0, actual=3DD0
Node 0x13 [Pin Complex] wcaps 0x40040b: Stereo Amp-In
  Amp-In caps: ofs=3D0x00, nsteps=3D0x03, stepsize=3D0x27, mute=3D0
  Amp-In vals:  [0x00 0x00]
  Pincap 0x00000020: IN
  Pin Default 0x411111f0: [N/A] Speaker at Ext Rear
    Conn =3D 1/8, Color =3D Black
    DefAssociation =3D 0xf, Sequence =3D 0x0
    Misc =3D NO_PRESENCE
  Pin-ctls: 0x00:
  Power states:  D0 D1 D2 D3 EPSS
  Power: setting=3DD0, actual=3DD0
Node 0x14 [Pin Complex] wcaps 0x40058d: Stereo Amp-Out
  Amp-Out caps: ofs=3D0x00, nsteps=3D0x00, stepsize=3D0x00, mute=3D1
  Amp-Out vals:  [0x80 0x80]
  Pincap 0x00010010: OUT EAPD
  EAPD 0x2: EAPD
  Pin Default 0x411111f0: [N/A] Speaker at Ext Rear
    Conn =3D 1/8, Color =3D Black
    DefAssociation =3D 0xf, Sequence =3D 0x0
    Misc =3D NO_PRESENCE
  Pin-ctls: 0x00:
  Unsolicited: tag=3D00, enabled=3D0
  Power states:  D0 D1 D2 D3 EPSS
  Power: setting=3DD0, actual=3DD0
  Connection: 1
     0x02
Node 0x15 [Pin Complex] wcaps 0x40058d: Stereo Amp-Out
  Amp-Out caps: ofs=3D0x00, nsteps=3D0x00, stepsize=3D0x00, mute=3D1
  Amp-Out vals:  [0x80 0x80]
  Pincap 0x0001001c: OUT HP EAPD Detect
  EAPD 0x2: EAPD
  Pin Default 0x411111f0: [N/A] Speaker at Ext Rear
    Conn =3D 1/8, Color =3D Black
    DefAssociation =3D 0xf, Sequence =3D 0x0
    Misc =3D NO_PRESENCE
  Pin-ctls: 0x00:
  Unsolicited: tag=3D00, enabled=3D0
  Power states:  D0 D1 D2 D3 EPSS
  Power: setting=3DD0, actual=3DD0
  Connection: 3
     0x02* 0x03 0x06
Node 0x16 [Pin Complex] wcaps 0x40058d: Stereo Amp-Out
  Amp-Out caps: ofs=3D0x00, nsteps=3D0x00, stepsize=3D0x00, mute=3D1
  Amp-Out vals:  [0x80 0x80]
  Pincap 0x00010014: OUT EAPD Detect
  EAPD 0x2: EAPD
  Pin Default 0x411111f0: [N/A] Speaker at Ext Rear
    Conn =3D 1/8, Color =3D Black
    DefAssociation =3D 0xf, Sequence =3D 0x0
    Misc =3D NO_PRESENCE
  Pin-ctls: 0x00:
  Unsolicited: tag=3D00, enabled=3D0
  Power states:  D0 D1 D2 D3 EPSS
  Power: setting=3DD0, actual=3DD0
  Connection: 2
     0x02* 0x03
Node 0x17 [Pin Complex] wcaps 0x40058d: Stereo Amp-Out
  Control: name=3D"Speaker Playback Switch", index=3D0, device=3D0
    ControlAmp: chs=3D3, dir=3DOut, idx=3D0, ofs=3D0
  Amp-Out caps: ofs=3D0x00, nsteps=3D0x00, stepsize=3D0x00, mute=3D1
  Amp-Out vals:  [0x80 0x80]
  Pincap 0x0001001c: OUT HP EAPD Detect
  EAPD 0x2: EAPD
  Pin Default 0x90170110: [Fixed] Speaker at Int N/A
    Conn =3D Analog, Color =3D Unknown
    DefAssociation =3D 0x1, Sequence =3D 0x0
    Misc =3D NO_PRESENCE
  Pin-ctls: 0x40: OUT
  Unsolicited: tag=3D00, enabled=3D0
  Power states:  D0 D1 D2 D3 EPSS
  Power: setting=3DD0, actual=3DD0
  Connection: 3
     0x02 0x03* 0x06
  In-driver Connection: 2
     0x02 0x03
Node 0x18 [Pin Complex] wcaps 0x400481: Stereo
  Pincap 0x00000024: IN Detect
  Pin Default 0x411111f0: [N/A] Speaker at Ext Rear
    Conn =3D 1/8, Color =3D Black
    DefAssociation =3D 0xf, Sequence =3D 0x0
    Misc =3D NO_PRESENCE
  Pin-ctls: 0x00:
  Unsolicited: tag=3D00, enabled=3D0
  Power states:  D0 D1 D2 D3 EPSS
  Power: setting=3DD0, actual=3DD0
Node 0x19 [Pin Complex] wcaps 0x40048b: Stereo Amp-In
  Amp-In caps: ofs=3D0x00, nsteps=3D0x03, stepsize=3D0x27, mute=3D0
  Amp-In vals:  [0x00 0x00]
  Pincap 0x00003724: IN Detect
    Vref caps: HIZ 50 GRD 80 100
  Pin Default 0x411111f0: [N/A] Speaker at Ext Rear
    Conn =3D 1/8, Color =3D Black
    DefAssociation =3D 0xf, Sequence =3D 0x0
    Misc =3D NO_PRESENCE
  Pin-ctls: 0x20: IN VREF_HIZ
  Unsolicited: tag=3D00, enabled=3D0
  Power states:  D0 D1 D2 D3 EPSS
  Power: setting=3DD0, actual=3DD0
Node 0x1a [Pin Complex] wcaps 0x40048b: Stereo Amp-In
  Amp-In caps: ofs=3D0x00, nsteps=3D0x03, stepsize=3D0x27, mute=3D0
  Amp-In vals:  [0x00 0x00]
  Pincap 0x00003724: IN Detect
    Vref caps: HIZ 50 GRD 80 100
  Pin Default 0x411111f0: [N/A] Speaker at Ext Rear
    Conn =3D 1/8, Color =3D Black
    DefAssociation =3D 0xf, Sequence =3D 0x0
    Misc =3D NO_PRESENCE
  Pin-ctls: 0x00: VREF_HIZ
  Unsolicited: tag=3D00, enabled=3D0
  Power states:  D0 D1 D2 D3 EPSS
  Power: setting=3DD0, actual=3DD0
Node 0x1b [Pin Complex] wcaps 0x40058f: Stereo Amp-In Amp-Out
  Amp-In caps: ofs=3D0x00, nsteps=3D0x03, stepsize=3D0x27, mute=3D0
  Amp-In vals:  [0x00 0x00]
  Amp-Out caps: ofs=3D0x00, nsteps=3D0x00, stepsize=3D0x00, mute=3D1
  Amp-Out vals:  [0x80 0x80]
  Pincap 0x00013734: IN OUT EAPD Detect
    Vref caps: HIZ 50 GRD 80 100
  EAPD 0x2: EAPD
  Pin Default 0x411111f0: [N/A] Speaker at Ext Rear
    Conn =3D 1/8, Color =3D Black
    DefAssociation =3D 0xf, Sequence =3D 0x0
    Misc =3D NO_PRESENCE
  Pin-ctls: 0x20: IN VREF_HIZ
  Unsolicited: tag=3D00, enabled=3D0
  Power states:  D0 D1 D2 D3 EPSS
  Power: setting=3DD0, actual=3DD0
  Connection: 2
     0x02* 0x03
Node 0x1c [Vendor Defined Widget] wcaps 0xf00000: Mono
Node 0x1d [Pin Complex] wcaps 0x400400: Mono
  Pincap 0x00000020: IN
  Pin Default 0x40461b45: [N/A] SPDIF Out at Ext N/A
    Conn =3D Digital, Color =3D Black
    DefAssociation =3D 0x4, Sequence =3D 0x5
    Misc =3D NO_PRESENCE
  Pin-ctls: 0x20: IN
  Power states:  D0 D1 D2 D3 EPSS
  Power: setting=3DD0, actual=3DD0
Node 0x1e [Pin Complex] wcaps 0x400581: Stereo
  Pincap 0x00000014: OUT Detect
  Pin Default 0x411111f0: [N/A] Speaker at Ext Rear
    Conn =3D 1/8, Color =3D Black
    DefAssociation =3D 0xf, Sequence =3D 0x0
    Misc =3D NO_PRESENCE
  Pin-ctls: 0x40: OUT
  Unsolicited: tag=3D00, enabled=3D0
  Power states:  D0 D1 D2 D3 EPSS
  Power: setting=3DD0, actual=3DD0
  Connection: 1
     0x06
Node 0x1f [Pin Complex] wcaps 0x400681: Stereo Digital
  Pincap 0x00000024: IN Detect
  Pin Default 0x411111f0: [N/A] Speaker at Ext Rear
    Conn =3D 1/8, Color =3D Black
    DefAssociation =3D 0xf, Sequence =3D 0x0
    Misc =3D NO_PRESENCE
  Pin-ctls: 0x20: IN
  Unsolicited: tag=3D00, enabled=3D0
  Power states:  D0 D1 D2 D3 EPSS
  Power: setting=3DD0, actual=3DD0
Node 0x20 [Vendor Defined Widget] wcaps 0xf00040: Mono
  Processing caps: benign=3D0, ncoeff=3D130
Node 0x21 [Pin Complex] wcaps 0x40058d: Stereo Amp-Out
  Control: name=3D"Headphone Playback Switch", index=3D0, device=3D0
    ControlAmp: chs=3D3, dir=3DOut, idx=3D0, ofs=3D0
  Amp-Out caps: ofs=3D0x00, nsteps=3D0x00, stepsize=3D0x00, mute=3D1
  Amp-Out vals:  [0x80 0x80]
  Pincap 0x0001001c: OUT HP EAPD Detect
  EAPD 0x2: EAPD
  Pin Default 0x04211020: [Jack] HP Out at Ext Right
    Conn =3D 1/8, Color =3D Black
    DefAssociation =3D 0x2, Sequence =3D 0x0
  Pin-ctls: 0xc0: OUT HP
  Unsolicited: tag=3D02, enabled=3D1
  Power states:  D0 D1 D2 D3 EPSS
  Power: setting=3DD0, actual=3DD0
  Connection: 2
     0x02 0x03*
Node 0x22 [Audio Selector] wcaps 0x300101: Stereo
  Connection: 4
     0x19* 0x1a 0x1b 0x12
Node 0x23 [Audio Selector] wcaps 0x300101: Stereo
  Connection: 4
     0x19* 0x1a 0x1b 0x13
Node 0x24 [Audio Selector] wcaps 0x300101: Stereo
  Connection: 3
     0x12* 0x13 0x18
Node 0x25 [Vendor Defined Widget] wcaps 0xf00000: Mono
Codec: Intel Lunar Lake HDMI
Address: 2
AFG Function Id: 0x1 (unsol 0)
Vendor Id: 0x80862820
Subsystem Id: 0x80860101
Revision Id: 0x100000
No Modem Function Group found
Default PCM:
    rates [0x0]:
    bits [0x0]:
    formats [0x0]:
Default Amp-In caps: N/A
Default Amp-Out caps: N/A
State of AFG node 0x01:
  Power states:  D0 D3 CLKSTOP EPSS
  Power: setting=3DD0, actual=3DD0, Clock-stop-OK
GPIO: io=3D0, o=3D0, i=3D0, unsolicited=3D0, wake=3D0
Node 0x03 [Audio Output] wcaps 0x6611: 8-Channels Digital
  Converter: stream=3D0, channel=3D0
  Digital: Enabled
  Digital category: 0x0
  IEC Coding Type: 0x0
  PCM:
    rates [0x7f0]: 32000 44100 48000 88200 96000 176400 192000
    bits [0x1a]: 16 24 32
    formats [0x5]: PCM AC3
  Power states:  D0 D3 EPSS
  Power: setting=3DD0, actual=3DD0
Node 0x04 [Pin Complex] wcaps 0x40778d: 8-Channels Digital Amp-Out CP
  Amp-Out caps: ofs=3D0x00, nsteps=3D0x00, stepsize=3D0x00, mute=3D1
  Amp-Out vals:  [0x00 0x00]
  Pincap 0x09000094: OUT Detect HBR HDMI DP
  Pin Default 0x18560010: [Jack] Digital Out at Int HDMI
    Conn =3D Digital, Color =3D Unknown
    DefAssociation =3D 0x1, Sequence =3D 0x0
  Pin-ctls: 0x00:
  Unsolicited: tag=3D00, enabled=3D0
  Power states:  D0 D3 EPSS
  Power: setting=3DD0, actual=3DD0
  Devices: 0
  Connection: 0
Node 0x05 [Audio Output] wcaps 0x6611: 8-Channels Digital
  Converter: stream=3D0, channel=3D0
  Digital: Enabled
  Digital category: 0x0
  IEC Coding Type: 0x0
  PCM:
    rates [0x7f0]: 32000 44100 48000 88200 96000 176400 192000
    bits [0x1a]: 16 24 32
    formats [0x5]: PCM AC3
  Power states:  D0 D3 EPSS
  Power: setting=3DD0, actual=3DD0
Node 0x06 [Pin Complex] wcaps 0x40778d: 8-Channels Digital Amp-Out CP
  Amp-Out caps: ofs=3D0x00, nsteps=3D0x00, stepsize=3D0x00, mute=3D1
  Amp-Out vals:  [0x00 0x00]
  Pincap 0x09000094: OUT Detect HBR HDMI DP
  Pin Default 0x18560010: [Jack] Digital Out at Int HDMI
    Conn =3D Digital, Color =3D Unknown
    DefAssociation =3D 0x1, Sequence =3D 0x0
  Pin-ctls: 0x00:
  Unsolicited: tag=3D00, enabled=3D0
  Power states:  D0 D3 EPSS
  Power: setting=3DD0, actual=3DD0
  Devices: 0
  Connection: 0
Node 0x07 [Audio Output] wcaps 0x6611: 8-Channels Digital
  Converter: stream=3D0, channel=3D0
  Digital: Enabled
  Digital category: 0x0
  IEC Coding Type: 0x0
  PCM:
    rates [0x7f0]: 32000 44100 48000 88200 96000 176400 192000
    bits [0x1a]: 16 24 32
    formats [0x5]: PCM AC3
  Power states:  D0 D3 EPSS
  Power: setting=3DD0, actual=3DD0
Node 0x08 [Pin Complex] wcaps 0x40778d: 8-Channels Digital Amp-Out CP
  Amp-Out caps: ofs=3D0x00, nsteps=3D0x00, stepsize=3D0x00, mute=3D1
  Amp-Out vals:  [0x00 0x00]
  Pincap 0x09000094: OUT Detect HBR HDMI DP
  Pin Default 0x18560010: [Jack] Digital Out at Int HDMI
    Conn =3D Digital, Color =3D Unknown
    DefAssociation =3D 0x1, Sequence =3D 0x0
  Pin-ctls: 0x00:
  Unsolicited: tag=3D00, enabled=3D0
  Power states:  D0 D3 EPSS
  Power: setting=3DD0, actual=3DD0
  Devices: 0
  Connection: 0
Node 0x09 [Audio Output] wcaps 0x6611: 8-Channels Digital
  Converter: stream=3D0, channel=3D0
  Digital: Enabled
  Digital category: 0x0
  IEC Coding Type: 0x0
  PCM:
    rates [0x7f0]: 32000 44100 48000 88200 96000 176400 192000
    bits [0x1a]: 16 24 32
    formats [0x5]: PCM AC3
  Power states:  D0 D3 EPSS
  Power: setting=3DD0, actual=3DD0
Node 0x0a [Pin Complex] wcaps 0x40778d: 8-Channels Digital Amp-Out CP
  Amp-Out caps: ofs=3D0x00, nsteps=3D0x00, stepsize=3D0x00, mute=3D1
  Amp-Out vals:  [0x00 0x00]
  Pincap 0x09000094: OUT Detect HBR HDMI DP
  Pin Default 0x18560010: [Jack] Digital Out at Int HDMI
    Conn =3D Digital, Color =3D Unknown
    DefAssociation =3D 0x1, Sequence =3D 0x0
  Pin-ctls: 0x00:
  Unsolicited: tag=3D00, enabled=3D0
  Power states:  D0 D3 EPSS
  Power: setting=3DD0, actual=3DD0
  Devices: 0
  Connection: 0
Node 0x0b [Pin Complex] wcaps 0x40778d: 8-Channels Digital Amp-Out CP
  Amp-Out caps: ofs=3D0x00, nsteps=3D0x00, stepsize=3D0x00, mute=3D1
  Amp-Out vals:  [0x00 0x00]
  Pincap 0x09000094: OUT Detect HBR HDMI DP
  Pin Default 0x18560010: [Jack] Digital Out at Int HDMI
    Conn =3D Digital, Color =3D Unknown
    DefAssociation =3D 0x1, Sequence =3D 0x0
  Pin-ctls: 0x00:
  Unsolicited: tag=3D00, enabled=3D0
  Power states:  D0 D3 EPSS
  Power: setting=3DD0, actual=3DD0
  Devices: 0
  Connection: 0
Node 0x0c [Pin Complex] wcaps 0x40778d: 8-Channels Digital Amp-Out CP
  Amp-Out caps: ofs=3D0x00, nsteps=3D0x00, stepsize=3D0x00, mute=3D1
  Amp-Out vals:  [0x00 0x00]
  Pincap 0x09000094: OUT Detect HBR HDMI DP
  Pin Default 0x18560010: [Jack] Digital Out at Int HDMI
    Conn =3D Digital, Color =3D Unknown
    DefAssociation =3D 0x1, Sequence =3D 0x0
  Pin-ctls: 0x00:
  Unsolicited: tag=3D00, enabled=3D0
  Power states:  D0 D3 EPSS
  Power: setting=3DD0, actual=3DD0
  Devices: 0
  Connection: 0
Node 0x0d [Pin Complex] wcaps 0x40778d: 8-Channels Digital Amp-Out CP
  Amp-Out caps: ofs=3D0x00, nsteps=3D0x00, stepsize=3D0x00, mute=3D1
  Amp-Out vals:  [0x00 0x00]
  Pincap 0x09000094: OUT Detect HBR HDMI DP
  Pin Default 0x18560010: [Jack] Digital Out at Int HDMI
    Conn =3D Digital, Color =3D Unknown
    DefAssociation =3D 0x1, Sequence =3D 0x0
  Pin-ctls: 0x00:
  Unsolicited: tag=3D00, enabled=3D0
  Power states:  D0 D3 EPSS
  Power: setting=3DD0, actual=3DD0
  Devices: 0
  Connection: 0
Node 0x0e [Pin Complex] wcaps 0x40778d: 8-Channels Digital Amp-Out CP
  Amp-Out caps: ofs=3D0x00, nsteps=3D0x00, stepsize=3D0x00, mute=3D1
  Amp-Out vals:  [0x00 0x00]
  Pincap 0x09000094: OUT Detect HBR HDMI DP
  Pin Default 0x18560010: [Jack] Digital Out at Int HDMI
    Conn =3D Digital, Color =3D Unknown
    DefAssociation =3D 0x1, Sequence =3D 0x0
  Pin-ctls: 0x00:
  Unsolicited: tag=3D00, enabled=3D0
  Power states:  D0 D3 EPSS
  Power: setting=3DD0, actual=3DD0
  Devices: 0
  Connection: 0
Node 0x0f [Pin Complex] wcaps 0x40778d: 8-Channels Digital Amp-Out CP
  Amp-Out caps: ofs=3D0x00, nsteps=3D0x00, stepsize=3D0x00, mute=3D1
  Amp-Out vals:  [0x00 0x00]
  Pincap 0x09000094: OUT Detect HBR HDMI DP
  Pin Default 0x18560010: [Jack] Digital Out at Int HDMI
    Conn =3D Digital, Color =3D Unknown
    DefAssociation =3D 0x1, Sequence =3D 0x0
  Pin-ctls: 0x00:
  Unsolicited: tag=3D00, enabled=3D0
  Power states:  D0 D3 EPSS
  Power: setting=3DD0, actual=3DD0
  Devices: 0
  Connection: 0
--endcollapse--


!!ALSA Device nodes
!!-----------------

crw-rw----+ 1 root audio 116, 11 Nov 28 11:04 /dev/snd/controlC0
crw-rw----+ 1 root audio 116, 10 Nov 28 11:04 /dev/snd/hwC0D0
crw-rw----+ 1 root audio 116,  9 Nov 28 11:04 /dev/snd/hwC0D2
crw-rw----+ 1 root audio 116,  6 Nov 28 11:05 /dev/snd/pcmC0D0c
crw-rw----+ 1 root audio 116,  5 Nov 28 14:17 /dev/snd/pcmC0D0p
crw-rw----+ 1 root audio 116,  7 Nov 28 11:05 /dev/snd/pcmC0D31p
crw-rw----+ 1 root audio 116,  2 Nov 28 11:05 /dev/snd/pcmC0D3p
crw-rw----+ 1 root audio 116,  3 Nov 28 11:05 /dev/snd/pcmC0D4p
crw-rw----+ 1 root audio 116,  4 Nov 28 11:05 /dev/snd/pcmC0D5p
crw-rw----+ 1 root audio 116,  8 Nov 28 11:05 /dev/snd/pcmC0D6c
crw-rw----+ 1 root audio 116,  1 Nov 28 11:04 /dev/snd/seq
crw-rw----+ 1 root audio 116, 33 Nov 28 11:04 /dev/snd/timer

/dev/snd/by-path:
total 0
drwxr-xr-x 2 root root  60 Nov 28 11:04 .
drwxr-xr-x 3 root root 300 Nov 28 11:04 ..
lrwxrwxrwx 1 root root  12 Nov 28 11:04 pci-0000:00:1f.3-platform-skl_hda_d=
sp_generic -> ../controlC0


!!Aplay/Arecord output
!!--------------------

APLAY

**** List of PLAYBACK Hardware Devices ****
card 0: sofhdadsp [sof-hda-dsp], device 0: HDA Analog (*) []
  Subdevices: 1/1
  Subdevice #0: subdevice #0
card 0: sofhdadsp [sof-hda-dsp], device 3: HDMI1 (*) [HDMI 1]
  Subdevices: 1/1
  Subdevice #0: subdevice #0
card 0: sofhdadsp [sof-hda-dsp], device 4: HDMI2 (*) [HDMI 2]
  Subdevices: 1/1
  Subdevice #0: subdevice #0
card 0: sofhdadsp [sof-hda-dsp], device 5: HDMI3 (*) [HDMI 3]
  Subdevices: 1/1
  Subdevice #0: subdevice #0
card 0: sofhdadsp [sof-hda-dsp], device 31: Deepbuffer HDA Analog (*) []
  Subdevices: 1/1
  Subdevice #0: subdevice #0

ARECORD

**** List of CAPTURE Hardware Devices ****
card 0: sofhdadsp [sof-hda-dsp], device 0: HDA Analog (*) []
  Subdevices: 1/1
  Subdevice #0: subdevice #0
card 0: sofhdadsp [sof-hda-dsp], device 6: DMIC Raw (*) []
  Subdevices: 1/1
  Subdevice #0: subdevice #0

!!Amixer output
!!-------------

!!-------Mixer controls for card sofhdadsp

Card sysdefault:0 'sofhdadsp'/'ASUSTeKCOMPUTERINC.-ASUSVivobook16FlipTP3607=
SA_TP3607SA-1.0-TP3607SA'
  Mixer name=09: 'Realtek ALC294'
  Components=09: 'HDA:80862820,80860101,00100000 HDA:10ec0294,10433e30,0010=
0004 cfg-dmics:2 iec61937-pcm:5,4,3'
  Controls      : 50
  Simple ctrls  : 16
Simple mixer control 'Master',0
  Capabilities: pvolume pvolume-joined pswitch pswitch-joined
  Playback channels: Mono
  Limits: Playback 0 - 87
  Mono: Playback 0 [0%] [-65.25dB] [off]
Simple mixer control 'Headphone',0
  Capabilities: pswitch
  Playback channels: Front Left - Front Right
  Mono:
  Front Left: Playback [off]
  Front Right: Playback [off]
Simple mixer control 'Speaker',0
  Capabilities: pswitch
  Playback channels: Front Left - Front Right
  Mono:
  Front Left: Playback [off]
  Front Right: Playback [off]
Simple mixer control 'Line Out',0
  Capabilities: pvolume
  Playback channels: Front Left - Front Right
  Limits: Playback 0 - 87
  Mono:
  Front Left: Playback 87 [100%] [0.00dB]
  Front Right: Playback 87 [100%] [0.00dB]
Simple mixer control 'IEC958',0
  Capabilities: pswitch pswitch-joined
  Playback channels: Mono
  Mono: Playback [off]
Simple mixer control 'IEC958',1
  Capabilities: pswitch pswitch-joined
  Playback channels: Mono
  Mono: Playback [off]
Simple mixer control 'IEC958',2
  Capabilities: pswitch pswitch-joined
  Playback channels: Mono
  Mono: Playback [off]
Simple mixer control 'Auto-Mute Mode',0
  Capabilities: enum
  Items: 'Disabled' 'Enabled'
  Item0: 'Disabled'
Simple mixer control 'Dmic0',0
  Capabilities: cvolume cswitch
  Capture channels: Front Left - Front Right - Rear Left - Rear Right
  Limits: Capture 0 - 45
  Front Left: Capture 45 [100%] [0.00dB] [on]
  Front Right: Capture 45 [100%] [0.00dB] [on]
  Rear Left: Capture 45 [100%] [0.00dB] [on]
  Rear Right: Capture 45 [100%] [0.00dB] [on]
Simple mixer control 'Dmic0 Capture DRC switch',0
  Capabilities: pswitch pswitch-joined
  Playback channels: Mono
  Mono: Playback [on]
Simple mixer control 'Dmic0 Capture TDFB angle set enum',0
  Capabilities: enum
  Items: '-90' '-75' '-60' '-45' '-30' '-15' '0' '15' '30' '45' '60' '75' '=
90'
  Item0: '0'
Simple mixer control 'Dmic0 Capture TDFB beam switch',0
  Capabilities: pswitch pswitch-joined
  Playback channels: Mono
  Mono: Playback [on]
Simple mixer control 'Post Mixer Analog',0
  Capabilities: pvolume
  Playback channels: Front Left - Front Right
  Limits: Playback 0 - 45
  Mono:
  Front Left: Playback 45 [100%] [0.00dB]
  Front Right: Playback 45 [100%] [0.00dB]
Simple mixer control 'Post Mixer Analog Playback DRC switch',0
  Capabilities: pswitch pswitch-joined
  Playback channels: Mono
  Mono: Playback [on]
Simple mixer control 'Pre Mixer Analog',0
  Capabilities: pvolume
  Playback channels: Front Left - Front Right
  Limits: Playback 0 - 45
  Mono:
  Front Left: Playback 45 [100%] [0.00dB]
  Front Right: Playback 45 [100%] [0.00dB]
Simple mixer control 'Pre Mixer Deepbuffer HDA Analog',0
  Capabilities: volume
  Playback channels: Front Left - Front Right
  Capture channels: Front Left - Front Right
  Limits: 0 - 45
  Front Left: 45 [100%] [0.00dB]
  Front Right: 45 [100%] [0.00dB]


!!Alsactl output
!!--------------

--startcollapse--
state.sofhdadsp {
=09control.1 {
=09=09iface CARD
=09=09name 'Speaker Profile Id'
=09=09value 1
=09=09comment {
=09=09=09access 'read write'
=09=09=09type INTEGER
=09=09=09count 1
=09=09=09range '0 - 2'
=09=09}
=09}
=09control.2 {
=09=09iface CARD
=09=09name 'Speaker Analog Volume'
=09=09value 20
=09=09comment {
=09=09=09access 'read write'
=09=09=09type INTEGER
=09=09=09count 1
=09=09=09range '0 - 20'
=09=09=09dbmin 1100
=09=09=09dbmax 2100
=09=09=09dbvalue.0 2100
=09=09}
=09}
=09control.3 {
=09=09iface CARD
=09=09name 'Speaker Force Firmware Load'
=09=09value false
=09=09comment {
=09=09=09access 'read write'
=09=09=09type BOOLEAN
=09=09=09count 1
=09=09}
=09}
=09control.4 {
=09=09iface CARD
=09=09name 'Speaker Program Id'
=09=09value 0
=09=09comment {
=09=09=09access 'read write'
=09=09=09type INTEGER
=09=09=09count 1
=09=09=09range '0 - 0'
=09=09}
=09}
=09control.5 {
=09=09iface CARD
=09=09name 'Speaker Config Id'
=09=09value 0
=09=09comment {
=09=09=09access 'read write'
=09=09=09type INTEGER
=09=09=09count 1
=09=09=09range '0 - 1'
=09=09}
=09}
=09control.6 {
=09=09iface MIXER
=09=09name 'Line Out Playback Volume'
=09=09value.0 87
=09=09value.1 87
=09=09comment {
=09=09=09access 'read write'
=09=09=09type INTEGER
=09=09=09count 2
=09=09=09range '0 - 87'
=09=09=09dbmin -6525
=09=09=09dbmax 0
=09=09=09dbvalue.0 0
=09=09=09dbvalue.1 0
=09=09}
=09}
=09control.7 {
=09=09iface MIXER
=09=09name 'Headphone Playback Switch'
=09=09value.0 false
=09=09value.1 false
=09=09comment {
=09=09=09access 'read write'
=09=09=09type BOOLEAN
=09=09=09count 2
=09=09}
=09}
=09control.8 {
=09=09iface MIXER
=09=09name 'Speaker Playback Switch'
=09=09value.0 false
=09=09value.1 false
=09=09comment {
=09=09=09access 'read write'
=09=09=09type BOOLEAN
=09=09=09count 2
=09=09}
=09}
=09control.9 {
=09=09iface MIXER
=09=09name 'Auto-Mute Mode'
=09=09value Disabled
=09=09comment {
=09=09=09access 'read write'
=09=09=09type ENUMERATED
=09=09=09count 1
=09=09=09item.0 Disabled
=09=09=09item.1 Enabled
=09=09}
=09}
=09control.10 {
=09=09iface MIXER
=09=09name 'Master Playback Volume'
=09=09value 0
=09=09comment {
=09=09=09access 'read write'
=09=09=09type INTEGER
=09=09=09count 1
=09=09=09range '0 - 87'
=09=09=09dbmin -6525
=09=09=09dbmax 0
=09=09=09dbvalue.0 -6525
=09=09}
=09}
=09control.11 {
=09=09iface MIXER
=09=09name 'Master Playback Switch'
=09=09value false
=09=09comment {
=09=09=09access 'read write'
=09=09=09type BOOLEAN
=09=09=09count 1
=09=09}
=09}
=09control.12 {
=09=09iface CARD
=09=09name 'Headphone Jack'
=09=09value false
=09=09comment {
=09=09=09access read
=09=09=09type BOOLEAN
=09=09=09count 1
=09=09}
=09}
=09control.13 {
=09=09iface CARD
=09=09name 'Speaker Phantom Jack'
=09=09value true
=09=09comment {
=09=09=09access read
=09=09=09type BOOLEAN
=09=09=09count 1
=09=09}
=09}
=09control.14 {
=09=09iface CARD
=09=09name 'HDMI/DP,pcm=3D3 Jack'
=09=09value false
=09=09comment {
=09=09=09access read
=09=09=09type BOOLEAN
=09=09=09count 1
=09=09}
=09}
=09control.15 {
=09=09iface MIXER
=09=09name 'IEC958 Playback Con Mask'
=09=09value '0fff0000000000000000000000000000000000000000000000000000000000=
000000000000000000000000000000000000000000000000000000000000000000000000000=
000000000000000000000000000000000000000000000000000000000000000000000000000=
000000000000000000000000000000000000000000000000000000000000000000000000000=
00000000000000000000000000000000000000000000000000000000000000000'
=09=09comment {
=09=09=09access read
=09=09=09type IEC958
=09=09=09count 1
=09=09}
=09}
=09control.16 {
=09=09iface MIXER
=09=09name 'IEC958 Playback Pro Mask'
=09=09value '0f000000000000000000000000000000000000000000000000000000000000=
000000000000000000000000000000000000000000000000000000000000000000000000000=
000000000000000000000000000000000000000000000000000000000000000000000000000=
000000000000000000000000000000000000000000000000000000000000000000000000000=
00000000000000000000000000000000000000000000000000000000000000000'
=09=09comment {
=09=09=09access read
=09=09=09type IEC958
=09=09=09count 1
=09=09}
=09}
=09control.17 {
=09=09iface MIXER
=09=09name 'IEC958 Playback Default'
=09=09value '04000000000000000000000000000000000000000000000000000000000000=
000000000000000000000000000000000000000000000000000000000000000000000000000=
000000000000000000000000000000000000000000000000000000000000000000000000000=
000000000000000000000000000000000000000000000000000000000000000000000000000=
00000000000000000000000000000000000000000000000000000000000000000'
=09=09comment {
=09=09=09access 'read write'
=09=09=09type IEC958
=09=09=09count 1
=09=09}
=09}
=09control.18 {
=09=09iface MIXER
=09=09name 'IEC958 Playback Switch'
=09=09value false
=09=09comment {
=09=09=09access 'read write'
=09=09=09type BOOLEAN
=09=09=09count 1
=09=09}
=09}
=09control.19 {
=09=09iface PCM
=09=09device 3
=09=09name ELD
=09=09value ''
=09=09comment {
=09=09=09access 'read volatile'
=09=09=09type BYTES
=09=09=09count 0
=09=09}
=09}
=09control.20 {
=09=09iface CARD
=09=09name 'HDMI/DP,pcm=3D4 Jack'
=09=09value false
=09=09comment {
=09=09=09access read
=09=09=09type BOOLEAN
=09=09=09count 1
=09=09}
=09}
=09control.21 {
=09=09iface MIXER
=09=09name 'IEC958 Playback Con Mask'
=09=09index 1
=09=09value '0fff0000000000000000000000000000000000000000000000000000000000=
000000000000000000000000000000000000000000000000000000000000000000000000000=
000000000000000000000000000000000000000000000000000000000000000000000000000=
000000000000000000000000000000000000000000000000000000000000000000000000000=
00000000000000000000000000000000000000000000000000000000000000000'
=09=09comment {
=09=09=09access read
=09=09=09type IEC958
=09=09=09count 1
=09=09}
=09}
=09control.22 {
=09=09iface MIXER
=09=09name 'IEC958 Playback Pro Mask'
=09=09index 1
=09=09value '0f000000000000000000000000000000000000000000000000000000000000=
000000000000000000000000000000000000000000000000000000000000000000000000000=
000000000000000000000000000000000000000000000000000000000000000000000000000=
000000000000000000000000000000000000000000000000000000000000000000000000000=
00000000000000000000000000000000000000000000000000000000000000000'
=09=09comment {
=09=09=09access read
=09=09=09type IEC958
=09=09=09count 1
=09=09}
=09}
=09control.23 {
=09=09iface MIXER
=09=09name 'IEC958 Playback Default'
=09=09index 1
=09=09value '04000000000000000000000000000000000000000000000000000000000000=
000000000000000000000000000000000000000000000000000000000000000000000000000=
000000000000000000000000000000000000000000000000000000000000000000000000000=
000000000000000000000000000000000000000000000000000000000000000000000000000=
00000000000000000000000000000000000000000000000000000000000000000'
=09=09comment {
=09=09=09access 'read write'
=09=09=09type IEC958
=09=09=09count 1
=09=09}
=09}
=09control.24 {
=09=09iface MIXER
=09=09name 'IEC958 Playback Switch'
=09=09index 1
=09=09value false
=09=09comment {
=09=09=09access 'read write'
=09=09=09type BOOLEAN
=09=09=09count 1
=09=09}
=09}
=09control.25 {
=09=09iface PCM
=09=09device 4
=09=09name ELD
=09=09value ''
=09=09comment {
=09=09=09access 'read volatile'
=09=09=09type BYTES
=09=09=09count 0
=09=09}
=09}
=09control.26 {
=09=09iface CARD
=09=09name 'HDMI/DP,pcm=3D5 Jack'
=09=09value false
=09=09comment {
=09=09=09access read
=09=09=09type BOOLEAN
=09=09=09count 1
=09=09}
=09}
=09control.27 {
=09=09iface MIXER
=09=09name 'IEC958 Playback Con Mask'
=09=09index 2
=09=09value '0fff0000000000000000000000000000000000000000000000000000000000=
000000000000000000000000000000000000000000000000000000000000000000000000000=
000000000000000000000000000000000000000000000000000000000000000000000000000=
000000000000000000000000000000000000000000000000000000000000000000000000000=
00000000000000000000000000000000000000000000000000000000000000000'
=09=09comment {
=09=09=09access read
=09=09=09type IEC958
=09=09=09count 1
=09=09}
=09}
=09control.28 {
=09=09iface MIXER
=09=09name 'IEC958 Playback Pro Mask'
=09=09index 2
=09=09value '0f000000000000000000000000000000000000000000000000000000000000=
000000000000000000000000000000000000000000000000000000000000000000000000000=
000000000000000000000000000000000000000000000000000000000000000000000000000=
000000000000000000000000000000000000000000000000000000000000000000000000000=
00000000000000000000000000000000000000000000000000000000000000000'
=09=09comment {
=09=09=09access read
=09=09=09type IEC958
=09=09=09count 1
=09=09}
=09}
=09control.29 {
=09=09iface MIXER
=09=09name 'IEC958 Playback Default'
=09=09index 2
=09=09value '04000000000000000000000000000000000000000000000000000000000000=
000000000000000000000000000000000000000000000000000000000000000000000000000=
000000000000000000000000000000000000000000000000000000000000000000000000000=
000000000000000000000000000000000000000000000000000000000000000000000000000=
00000000000000000000000000000000000000000000000000000000000000000'
=09=09comment {
=09=09=09access 'read write'
=09=09=09type IEC958
=09=09=09count 1
=09=09}
=09}
=09control.30 {
=09=09iface MIXER
=09=09name 'IEC958 Playback Switch'
=09=09index 2
=09=09value false
=09=09comment {
=09=09=09access 'read write'
=09=09=09type BOOLEAN
=09=09=09count 1
=09=09}
=09}
=09control.31 {
=09=09iface PCM
=09=09device 5
=09=09name ELD
=09=09value ''
=09=09comment {
=09=09=09access 'read volatile'
=09=09=09type BYTES
=09=09=09count 0
=09=09}
=09}
=09control.32 {
=09=09iface PCM
=09=09device 3
=09=09name 'Playback Channel Map'
=09=09value.0 0
=09=09value.1 0
=09=09value.2 0
=09=09value.3 0
=09=09value.4 0
=09=09value.5 0
=09=09value.6 0
=09=09value.7 0
=09=09comment {
=09=09=09access 'read write volatile'
=09=09=09type INTEGER
=09=09=09count 8
=09=09=09range '0 - 36'
=09=09}
=09}
=09control.33 {
=09=09iface PCM
=09=09device 4
=09=09name 'Playback Channel Map'
=09=09value.0 0
=09=09value.1 0
=09=09value.2 0
=09=09value.3 0
=09=09value.4 0
=09=09value.5 0
=09=09value.6 0
=09=09value.7 0
=09=09comment {
=09=09=09access 'read write volatile'
=09=09=09type INTEGER
=09=09=09count 8
=09=09=09range '0 - 36'
=09=09}
=09}
=09control.34 {
=09=09iface PCM
=09=09device 5
=09=09name 'Playback Channel Map'
=09=09value.0 0
=09=09value.1 0
=09=09value.2 0
=09=09value.3 0
=09=09value.4 0
=09=09value.5 0
=09=09value.6 0
=09=09value.7 0
=09=09comment {
=09=09=09access 'read write volatile'
=09=09=09type INTEGER
=09=09=09count 8
=09=09=09range '0 - 36'
=09=09}
=09}
=09control.35 {
=09=09iface MIXER
=09=09name 'Pre Mixer Analog Playback Volume'
=09=09value.0 45
=09=09value.1 45
=09=09comment {
=09=09=09access 'read write'
=09=09=09type INTEGER
=09=09=09count 2
=09=09=09range '0 - 45'
=09=09=09dbmin -9999999
=09=09=09dbmax 0
=09=09=09dbvalue.0 0
=09=09=09dbvalue.1 0
=09=09}
=09}
=09control.36 {
=09=09iface MIXER
=09=09name 'Post Mixer Analog Playback Volume'
=09=09value.0 45
=09=09value.1 45
=09=09comment {
=09=09=09access 'read write'
=09=09=09type INTEGER
=09=09=09count 2
=09=09=09range '0 - 45'
=09=09=09dbmin -9999999
=09=09=09dbmax 0
=09=09=09dbvalue.0 0
=09=09=09dbvalue.1 0
=09=09}
=09}
=09control.40 {
=09=09iface MIXER
=09=09name 'Post Mixer Analog Playback DRC switch'
=09=09value true
=09=09comment {
=09=09=09access 'read write'
=09=09=09type BOOLEAN
=09=09=09count 1
=09=09}
=09}
=09control.43 {
=09=09iface MIXER
=09=09name 'Dmic0 Capture TDFB beam switch'
=09=09value true
=09=09comment {
=09=09=09access 'read write'
=09=09=09type BOOLEAN
=09=09=09count 1
=09=09}
=09}
=09control.44 {
=09=09iface MIXER
=09=09name 'Dmic0 Capture TDFB angle set enum'
=09=09value '0'
=09=09comment {
=09=09=09access 'read write'
=09=09=09type ENUMERATED
=09=09=09count 1
=09=09=09item.0 '-90'
=09=09=09item.1 '-75'
=09=09=09item.2 '-60'
=09=09=09item.3 '-45'
=09=09=09item.4 '-30'
=09=09=09item.5 '-15'
=09=09=09item.6 '0'
=09=09=09item.7 '15'
=09=09=09item.8 '30'
=09=09=09item.9 '45'
=09=09=09item.10 '60'
=09=09=09item.11 '75'
=09=09=09item.12 '90'
=09=09}
=09}
=09control.46 {
=09=09iface MIXER
=09=09name 'Dmic0 Capture DRC switch'
=09=09value true
=09=09comment {
=09=09=09access 'read write'
=09=09=09type BOOLEAN
=09=09=09count 1
=09=09}
=09}
=09control.48 {
=09=09iface MIXER
=09=09name 'Dmic0 Capture Volume'
=09=09value.0 45
=09=09value.1 45
=09=09comment {
=09=09=09access 'read write'
=09=09=09type INTEGER
=09=09=09count 2
=09=09=09range '0 - 45'
=09=09=09dbmin -9999999
=09=09=09dbmax 0
=09=09=09dbvalue.0 0
=09=09=09dbvalue.1 0
=09=09}
=09}
=09control.49 {
=09=09iface MIXER
=09=09name 'Dmic0 Capture Switch'
=09=09value.0 true
=09=09value.1 true
=09=09value.2 true
=09=09value.3 true
=09=09comment {
=09=09=09access 'read write'
=09=09=09type BOOLEAN
=09=09=09count 4
=09=09}
=09}
=09control.50 {
=09=09iface MIXER
=09=09name 'Pre Mixer Deepbuffer HDA Analog Volume'
=09=09value.0 45
=09=09value.1 45
=09=09comment {
=09=09=09access 'read write'
=09=09=09type INTEGER
=09=09=09count 2
=09=09=09range '0 - 45'
=09=09=09dbmin -9999999
=09=09=09dbmax 0
=09=09=09dbvalue.0 0
=09=09=09dbvalue.1 0
=09=09}
=09}
}
--endcollapse--


!!All Loaded Modules
!!------------------

ac
acpi_pad
acpi_tad
acpi_thermal_rel
aesni_intel
af_alg
algif_hash
algif_skcipher
apple_mfi_fastcharge
asus_armoury
asus_nb_wmi
asus_wmi
autofs4
battery
binfmt_misc
bluetooth
bnep
bridge
btbcm
btintel
btmtk
btrfs
btrtl
btusb
button
ccm
cdc_ether
cdc_ncm
cec
cfg80211
configfs
coretemp
cqhci
crc16
crc32c_cryptoapi
crc8
drm
drm_buddy
drm_client_lib
drm_display_helper
drm_exec
drm_gpusvm_helper
drm_gpuvm
drm_kms_helper
drm_shmem_helper
drm_suballoc_helper
drm_ttm_helper
ecdh_generic
efi_pstore
efivarfs
evdev
ext4
fan
fat
firmware_attributes_class
gf128mul
gpu_sched
hid
hid_generic
hid_multitouch
i2c_algo_bit
i2c_dev
i2c_hid
i2c_hid_acpi
idma64
int3400_thermal
int3403_thermal
int340x_thermal_zone
intel_cstate
intel_hid
intel_ish_ipc
intel_ishtp
intel_lpss
intel_lpss_pci
intel_pmc_core
intel_pmc_ssram_telemetry
intel_powerclamp
intel_rapl_common
intel_rapl_msr
intel_uncore
intel_uncore_frequency
intel_uncore_frequency_common
intel_vpu
intel_vsec
ip_tables
ipheth
irqbypass
iwlmld
iwlwifi
jbd2
joydev
kvm
kvm_intel
libarc4
libblake2b
llc
loop
lp
mac80211
mbcache
mc
mei
mei_gsc_proxy
mei_me
mii
mmc_core
msr
nf_conntrack
nf_defrag_ipv4
nf_defrag_ipv6
nf_nat
nf_reject_ipv4
nf_reject_ipv6
nf_tables
nfnetlink
nft_chain_nat
nft_masq
nft_reject
nft_reject_inet
nls_ascii
nls_cp437
nvme
nvme_auth
nvme_core
nvme_keyring
parport
parport_pc
pcspkr
pinctrl_intel_platform
platform_temperature_control
pmt_class
pmt_discovery
pmt_telemetry
ppdev
processor_thermal_device
processor_thermal_device_pci
processor_thermal_mbox
processor_thermal_power_floor
processor_thermal_rapl
processor_thermal_rfim
processor_thermal_soc_slider
processor_thermal_wt_hint
processor_thermal_wt_req
qrtr
raid6_pq
rapl
rc_core
rfcomm
rfkill
roles
scsi_common
scsi_mod
sd_mod
sdhci
sdhci_pci
sdhci_uhs2
serio_raw
snd
snd_compress
snd_ctl_led
snd_hda_codec
snd_hda_codec_alc269
snd_hda_codec_generic
snd_hda_codec_hdmi
snd_hda_codec_intelhdmi
snd_hda_codec_realtek_lib
snd_hda_core
snd_hda_ext_core
snd_hda_intel
snd_hda_scodec_component
snd_hda_scodec_tas2781
snd_hda_scodec_tas2781_i2c
snd_hrtimer
snd_hwdep
snd_intel_dspcfg
snd_intel_sdw_acpi
snd_pcm
snd_pcm_dmaengine
snd_seq
snd_seq_device
snd_seq_dummy
snd_soc_acpi
snd_soc_acpi_intel_match
snd_soc_acpi_intel_sdca_quirks
snd_soc_core
snd_soc_dmic
snd_soc_hdac_hda
snd_soc_intel_hda_dsp_common
snd_soc_intel_sof_board_helpers
snd_soc_sdca
snd_soc_sdw_utils
snd_soc_skl_hda_dsp
snd_soc_tas2781_comlib
snd_soc_tas2781_comlib_i2c
snd_soc_tas2781_fmwlib
snd_sof
snd_sof_intel_hda
snd_sof_intel_hda_common
snd_sof_intel_hda_generic
snd_sof_intel_hda_mlink
snd_sof_intel_hda_sdw_bpt
snd_sof_pci
snd_sof_pci_intel_lnl
snd_sof_pci_intel_mtl
snd_sof_probes
snd_sof_utils
snd_sof_xtensa_dsp
snd_timer
soc_button_array
soundcore
soundwire_bus
soundwire_cadence
soundwire_generic_allocation
soundwire_intel
sparse_keymap
squashfs
stp
thunderbolt
ttm
typec
typec_ucsi
ucsi_acpi
uhid
usb_common
usbcore
usbnet
uvc
uvcvideo
vfat
video
videobuf2_common
videobuf2_memops
videobuf2_v4l2
videobuf2_vmalloc
videodev
wmi
wmi_bmof
x86_pkg_temp_thermal
x_tables
xe
xhci_hcd
xhci_pci
xor


!!Sysfs Files
!!-----------

/sys/class/sound/hwC0D0/init_pin_configs:
0x12 0x40000000
0x13 0x411111f0
0x14 0x411111f0
0x15 0x411111f0
0x16 0x411111f0
0x17 0x90170110
0x18 0x411111f0
0x19 0x411111f0
0x1a 0x411111f0
0x1b 0x411111f0
0x1d 0x40461b45
0x1e 0x411111f0
0x1f 0x411111f0
0x21 0x04211020

/sys/class/sound/hwC0D0/driver_pin_configs:

/sys/class/sound/hwC0D0/user_pin_configs:

/sys/class/sound/hwC0D0/init_verbs:

/sys/class/sound/hwC0D0/hints:

/sys/class/sound/hwC0D2/init_pin_configs:
0x04 0x18560010
0x06 0x18560010
0x08 0x18560010
0x0a 0x18560010
0x0b 0x18560010
0x0c 0x18560010
0x0d 0x18560010
0x0e 0x18560010
0x0f 0x18560010

/sys/class/sound/hwC0D2/driver_pin_configs:

/sys/class/sound/hwC0D2/user_pin_configs:

/sys/class/sound/hwC0D2/init_verbs:

/sys/class/sound/hwC0D2/hints:


!!ALSA/HDA dmesg
!!--------------

[    6.178097] intel_rapl_common: Found RAPL domain dram
[    6.226479] sof-audio-pci-intel-lnl 0000:00:1f.3: Digital mics found on =
Skylake+ platform, using SOF driver
[    6.226495] sof-audio-pci-intel-lnl 0000:00:1f.3: enabling device (0000 =
-> 0002)
[    6.226654] sof-audio-pci-intel-lnl 0000:00:1f.3: DSP detected with PCI =
class/subclass/prog-if 0x040100
[    6.226715] sof-audio-pci-intel-lnl 0000:00:1f.3: bound 0000:00:02.0 (op=
s intel_audio_component_bind_ops [xe])
[    6.235131] sof-audio-pci-intel-lnl 0000:00:1f.3: use msi interrupt mode
[    6.301638] sof-audio-pci-intel-lnl 0000:00:1f.3: hda codecs found, mask=
 5
[    6.301643] sof-audio-pci-intel-lnl 0000:00:1f.3: using HDA machine driv=
er skl_hda_dsp_generic now
[    6.301647] sof-audio-pci-intel-lnl 0000:00:1f.3: NHLT device BT(0) dete=
cted, ssp_mask 0x4
[    6.301648] sof-audio-pci-intel-lnl 0000:00:1f.3: BT link detected in NH=
LT tables: 0x4
[    6.301650] sof-audio-pci-intel-lnl 0000:00:1f.3: DMICs detected in NHLT=
 tables: 2
[    6.305426] sof-audio-pci-intel-lnl 0000:00:1f.3: Firmware paths/files f=
or ipc type 1:
[    6.305430] sof-audio-pci-intel-lnl 0000:00:1f.3:  Firmware file:     in=
tel/sof-ipc4/lnl/sof-lnl.ri
[    6.305431] sof-audio-pci-intel-lnl 0000:00:1f.3:  Firmware lib path: in=
tel/sof-ipc4-lib/lnl
[    6.305432] sof-audio-pci-intel-lnl 0000:00:1f.3:  Topology file:     in=
tel/sof-ipc4-tplg/sof-hda-generic-2ch.tplg
[    6.306234] sof-audio-pci-intel-lnl 0000:00:1f.3: Loaded firmware librar=
y: ADSPFW, version: 2.12.0.1
[    6.356756] loop: module loaded
--
[    6.553962] iwlwifi 0000:00:14.3 wlo1: renamed from wlan0
[    6.571730] sof-audio-pci-intel-lnl 0000:00:1f.3: firmware: failed to lo=
ad intel/sof-ipc4/lnl/sof-lnl-openmodules.ri (-2)
[    6.571739] sof-audio-pci-intel-lnl 0000:00:1f.3: firmware: failed to lo=
ad intel/sof-ipc4/lnl/sof-lnl-openmodules.ri (-2)
[    6.571744] sof-audio-pci-intel-lnl 0000:00:1f.3: firmware: failed to lo=
ad intel/sof-ipc4/lnl/sof-lnl-openmodules.ri (-2)
[    6.571750] sof-audio-pci-intel-lnl 0000:00:1f.3: firmware: failed to lo=
ad intel/sof-ipc4/lnl/sof-lnl-debug.ri (-2)
[    6.571754] sof-audio-pci-intel-lnl 0000:00:1f.3: firmware: failed to lo=
ad intel/sof-ipc4/lnl/sof-lnl-debug.ri (-2)
[    6.571758] sof-audio-pci-intel-lnl 0000:00:1f.3: firmware: failed to lo=
ad intel/sof-ipc4/lnl/sof-lnl-debug.ri (-2)
[    6.573579] sof-audio-pci-intel-lnl 0000:00:1f.3: Booted firmware versio=
n: 2.12.0.1
[    6.601953] sof-audio-pci-intel-lnl 0000:00:1f.3: loading topology: inte=
l/sof-ipc4-tplg/sof-hda-generic-2ch.tplg
[    6.602073] sof-audio-pci-intel-lnl 0000:00:1f.3: Topology: ABI 3:29:1 K=
ernel ABI 3:23:1
[    6.602500] skl_hda_dsp_generic skl_hda_dsp_generic: ASoC: Parent card n=
ot yet available, widget card binding deferred
[    6.603085] sof-audio-pci-intel-lnl 0000:00:1f.3: Loaded firmware librar=
y: ADSPFW, version: 2.12.0.1
[    6.637824] snd_hda_codec_alc269 ehdaudio0D0: ALC294: picked fixup  for =
PCI SSID 1043:3e30
[    6.637917] snd_hda_codec_alc269 ehdaudio0D0: bound i2c-TIAS2781:00 (ops=
 tas2781_hda_comp_ops [snd_hda_scodec_tas2781_i2c])
[    6.638053] snd_hda_codec_alc269 ehdaudio0D0: autoconfig for ALC294: lin=
e_outs=3D1 (0x17/0x0/0x0/0x0/0x0) type:speaker
[    6.638055] snd_hda_codec_alc269 ehdaudio0D0:    speaker_outs=3D0 (0x0/0=
x0/0x0/0x0/0x0)
[    6.638056] snd_hda_codec_alc269 ehdaudio0D0:    hp_outs=3D1 (0x21/0x0/0=
x0/0x0/0x0)
[    6.638057] snd_hda_codec_alc269 ehdaudio0D0:    mono: mono_out=3D0x0
[    6.638058] snd_hda_codec_alc269 ehdaudio0D0:    inputs:
[    7.057349] skl_hda_dsp_generic skl_hda_dsp_generic: hda_dsp_hdmi_build_=
controls: no PCM in topology for HDMI converter 3
[    7.073128] input: sof-hda-dsp Headphone as /devices/pci0000:00/0000:00:=
1f.3/skl_hda_dsp_generic/sound/card0/input21
[    7.073321] input: sof-hda-dsp HDMI/DP,pcm=3D3 as /devices/pci0000:00/00=
00:00:1f.3/skl_hda_dsp_generic/sound/card0/input22
[    7.073468] input: sof-hda-dsp HDMI/DP,pcm=3D4 as /devices/pci0000:00/00=
00:00:1f.3/skl_hda_dsp_generic/sound/card0/input23
[    7.073589] input: sof-hda-dsp HDMI/DP,pcm=3D5 as /devices/pci0000:00/00=
00:00:1f.3/skl_hda_dsp_generic/sound/card0/input24
[    7.943865] Bluetooth: hci0: Waiting for firmware download to complete


!!Packages installed
!!--------------------

ii  alsa-tools                                          1.2.14-1           =
                  amd64        Console based ALSA utilities for specific ha=
rdware
ii  alsa-tools-gui                                      1.2.14-1           =
                  amd64        GUI based ALSA utilities for specific hardwa=
re
ii  alsa-topology-conf                                  1.2.5.1-3          =
                  all          ALSA topology configuration files
ii  alsa-ucm-conf                                       1.2.14-1           =
                  all          ALSA Use Case Manager configuration files
ii  alsa-utils                                          1.2.14-1           =
                  amd64        Utilities for configuring and using ALSA

