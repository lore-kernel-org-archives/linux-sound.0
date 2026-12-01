Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796143057;
	b=rfkKNx/vPHZX9b7C55KnDiZ9DAmXzk2AcPeDVKVfWVHW2ZLlJOMoMlRLzuwFjQSfvxDB
	 G/xcEBhBe5e6Aa9UEEjhB19dyVFsE5e5ripklocbGKRaMhXdze/8gcpcREsx27bnCYrkX
	 F+bzEu2E9x4U49m5hdbbCM+O+cwpGvNIoWaPZQt7jpb+sHe8QGNLFJBfIftIL+3u6vG+M
	 GPgLtQgsvyuI04G6CAOblU3m8VUlHQ47lKFCC0lmkaUg0Lch2B2sDhesM5CxND5f6AylW
	 8FbDm+hwtZHjFLvU0Sa639utizNU/g7Rrx2hndOvw34qIZzGvdQkfxEQwv0HWwgycgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Content-Type:Mime-Version:Subject:Message-Id:
	 Date:Cc:To:X-Mailer;
	bh=X9AFe8ewBJIeW5BcBNvNL3CIedtS9b/KSivoBCx1bM0=;
	b=w/h3wASrMGth73gAMdLoF7l4uQYqIH4HN8biJs7rltP3Jf2ANN+YxlmDk1h34+cjLIjT
	 52lVhMH2vO2uxCy7/QsjvL7GUMssMnkQsX7H9LMQxWLdGIjc7VlszqAVBpKzU8YfoOvWe
	 W2Iu8DleiWvdOfjLuCNFpRyn4CaMRUZmvTOSajD/VEymZgRnfjOzXR+FnuKaJtF1anT2B
	 NB4AeNdJU+9RZMMgF/7IWUhWbYcb76GeSrclWgb52TN2pTIb3ggW0Xn11rq+fvWICtVrC
	 PNLR5unPIh9TlrHh8fnphQcmlj/jbjWk4r/Izrj6ygPvFcElJUYtIWsLlOCxA8f1V+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DvCkXAsD;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DECB9606A322
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 16:37:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DECB9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DvCkXAsD
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38190551625so22457625eec.1
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 08:37:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796143056; x=1796747856; darn=vger.kernel.org;
        h=to:cc:date:message-id:subject:mime-version:content-type:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X9AFe8ewBJIeW5BcBNvNL3CIedtS9b/KSivoBCx1bM0=;
        b=DvCkXAsDJ3Cn9DDUbUYbklYwE3Z1upnuEHzEqA/XbZ0qRC9sHCeIAWRTbv0CdcuBWn
         1ajNZmHc3Ial2HZ7OZM9dUp4lrFWHgvULAGP0HXTDmZkhSOOvU5vSSp7qqBX8Ha3+UJU
         nt6pv9i/t0AjH+aOthjYhvd1Bf2AZcXf72LMHxE1E9J6O/cr/7yWnlLb4ADOaGJ5pAiR
         N1BB7EOEPiDPNXsqBx7SDoCg/LXXoWhhdaL4SbDuqVWyNFBD2GC77rcphbALJUEQFiSs
         CfGJCl9ajeYAXYyRMH4sn00unv9sUogyHSkbaZ0VaKBxPFrUnhvhPOyN9BQXItt27tnq
         AVYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143056; x=1796747856;
        h=to:cc:date:message-id:subject:mime-version:content-type:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=X9AFe8ewBJIeW5BcBNvNL3CIedtS9b/KSivoBCx1bM0=;
        b=FfLawjPS+4aYy/AdSJ7VQrvwdcKojnc9A7i8w5iLqxlTuVD3OanJHxMgRx/FTTCouU
         K0yzHLdeR0ocI56+ZAERar11TnoyEjuE3ACKVIm9BDxKatdIg8oS83ofhrQIOE0gVNH/
         w6dsjym8qHYgJzxP1DNax5P+JPAkthjj3/+PwYUNXpNB7War9KgDIOVz4dU9+94bUxyg
         W1CGY/IXR8UHvhXVaSBGbNr6mXVKKCTPmGo5tghZQ+I6aUwq5w/eKCCv49aGh0pQR9yy
         QVRwWpf8cRID9Smi0P13QHWh3blYpaDy4FT1rVgb53w79JdvL9vRy3cMC+4bml4nKK1X
         VQuA==
X-Gm-Message-State: APuU4Z/lXhN1gBVlIIC3WEX2MG8JmA++cIFUKe58dos0M1dspZRu7WaR
	crUzSVmSacu6eSHu1NskWKcf24mOHzT32gRbEYVfvRxpRJBp6wPry/l6XFV3bD9q
X-Gm-Gg: AZFdTZewF9JuCdtAfyACIU4eDZ3id4lxNb6i//cjWTbCmcb5Os+QW/+ketpk8o/wke4
	k1pgKsWJeulrin6ioC+qT3CMa9kCvjEGDNG7sZ4PiZhtxCgz6aIniJPDcpnaLQ3yU4UsRpKjd8I
	nQdvs7FraOHbgthZdXjAj0Xao5UhiuhcqiqwRNrDIT5Q3VxmkWMA442n+VOBYSq54UQF4P3yWbi
	64v0XdNN2FANTabqywMRAHsDr2kreKOHlYapLsDoZJHAB+ChOp5kv43hsBclmE3wKmNHQb8Obdf
	FOuLR2wfCYnM44l5gT1SFNkmVUMChuw3LOHWpZwkDi5dYjS5q44X57vao0zqsBHGdWRr/FKzVYE
	i8h6isv/cAZTP78H1Rjo+6xaoGde8aKwFiTTJ6sQmBhneYxtnoCkoz151UR6BM4DzyOS6loCSTM
	zEDBwP1a4hrluVQtt20f32dlzAxZN7kgiAJFXvSRJXdCmOYbdUqYSz+6t5qEexzKm4xC0MZ0r3G
	O+kSo4mpZXBAqKzbn+RHUWoobZo5zHBFFsruWvtOaZ0WRnwMacQp7P3TmLePZXmQbxTZaz5pbvc
	PwBWPigYQIbjQQA1K4MwoOwyH4ONA/5Yw4AvUgtT0Xb/ZYCVP50/Wf5Tzj/0u1OqesdAZ5PVWUC
	WPangYFeW
X-Received: by 2002:a05:693c:41d0:10b0:386:b950:6ed with SMTP id 5a478bee46e88-386b9500827mr26103592eec.38.1796143055702;
        Tue, 01 Dec 2026 08:37:35 -0800 (PST)
Received: from smtpclient.apple (211-20-119-214.hinet-ip.hinet.net. [211.20.119.214])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm45598897eec.4.2026.12.01.08.37.33
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 08:37:35 -0800 (PST)
From: "=?utf-8?B?57+B6Iez5byY?=" <chihhung.weng@gmail.com>
X-Google-Original-From: =?utf-8?B?57+B6Iez5byY?= <ChihHung.Weng@gmail.com>
Content-Type: multipart/mixed;
	boundary="Apple-Mail=_89AF119A-EBDD-462F-9CF2-B457EA78DE9D"
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3731.700.6.1.21\))
Subject: [BUG] ALSA: hda/cirrus: Macmini7,1 has no S/PDIF capture PCM
Message-Id: <EF7E76A9-2792-4A27-A87A-748E456CE36E@gmail.com>
Date: Wed, 2 Dec 2026 00:37:19 +0800
Cc: tiwai@suse.com,
 perex@perex.cz,
 david.rhodes@cirrus.com,
 rf@opensource.cirrus.com,
 patches@opensource.cirrus.com
To: linux-sound@vger.kernel.org
X-Mailer: Apple Mail (2.3731.700.6.1.21)


--Apple-Mail=_89AF119A-EBDD-462F-9CF2-B457EA78DE9D
Content-Transfer-Encoding: 7bit
Content-Type: text/plain;
	charset=us-ascii

Hi,

On a Late 2014 Mac mini (Macmini7,1), the built-in optical input
does not appear as an ALSA capture PCM with the default HDA pin
configuration. A single pin override exposes the capture PCM. With
the IEC958 Capture Switch enabled, I can record stereo LPCM from an
external optical CD player, including after a cold boot.

Test system:
 Ubuntu 24.04.2 LTS, x86_64
 Canonical mainline test build 7.4.0-070400rc5-generic
   Version 7.4.0-070400rc5.202611292253, build commit 9284d5d4ee74
   Kernel taint 0 before and after capture
 Also reproduced on 6.11.0-25-generic
 Ubuntu kernel source package linux-hwe-6.11 6.11.0-25.25~24.04.1
 Intel HDA controller 8086:9c20, PCI subsystem 8086:7270
 Cirrus CS4208 0x10134208, codec subsystem 0x106b6c00, rev 0x100300

On both kernels, the default CS4208 Digital PCM is playback-only.
Converter 0x0f is a stereo digital input and its only connection is
pin 0x22. The pin is input-capable, but its initial
default is 0x400000f0 (not connected), so the HDA parser skips it.
The existing Mac mini fixup changes the pin configurations for
0x18 and 0x21, but leaves 0x22 with this default.

With the ALSA card idle, I applied the override as follows. The
example uses hwC0D0 on 6.11; the same codec was hwC1D0 on 7.4-rc5.

 echo '0x22 0x00cbe160' > /sys/class/sound/hwC0D0/user_pin_configs
 echo 1 > /sys/class/sound/hwC0D0/reconfig

The parser logs dig-in=0x22 and the CS4208 Digital PCM gains a
capture stream. After enabling the IEC958 Capture Switch, I used
direct hardware capture at 44.1 kHz, 16-bit stereo:

 amixer -c PCH cset name='IEC958 Capture Switch' on
 arecord -D hw:CARD=PCH,DEV=1 -r 44100 -f S16_LE -c 2 -d 5 out.wav

On 7.4-rc5, the five-second capture completed with 220,500 frames
and nonzero samples on both channels while the CD was playing.
On the Ubuntu 6.11 kernel I listened and confirmed it matched the CD. The
capture stream also transitioned from zero samples to audio when
the optical source was powered back on, without reopening ALSA. An
HDA early patch with the same pin override plus ALSA mixer-state
restoration preserved capture across a cold boot. Pin, PCM and
capture excerpts are in macmini71-spdif-in-evidence.txt.

I checked the upstream v7.4-rc5 source. The fixup still does
not configure 0x22, and MacPro6,1 shares that fixup. If a kernel
quirk is appropriate, I suggest limiting the new pin setting to
codec subsystem 0x106b6c00, while keeping the existing fixup for
the other machine.

The newer test used Canonical's mainline build. I have not tested a
self-built upstream kernel or a patch that adds the override to the driver.

Thanks

--Apple-Mail=_89AF119A-EBDD-462F-9CF2-B457EA78DE9D
Content-Disposition: attachment;
	filename=macmini71-spdif-in-evidence.txt
Content-Type: text/plain;
	x-unix-mode=0666;
	name="macmini71-spdif-in-evidence.txt"
Content-Transfer-Encoding: quoted-printable

Macmini7,1 CS4208 S/PDIF capture
Selected ALSA and kernel excerpts from a physical Late 2014 Mac mini

Test system
-----------
Ubuntu 24.04.2 LTS, x86_64
Linux version 6.11.0-25-generic
Ubuntu linux-hwe-6.11 6.11.0-25.25~24.04.1
GCC 13.3.0, GNU ld 2.42
Intel HDA controller 8086:9c20, PCI subsystem 8086:7270
Driver snd_hda_intel
Codec Cirrus Logic CS4208, codec address 0
Codec vendor/device 0x10134208, subsystem 0x106b6c00, rev 0x100300
CONFIG_SND_HDA_INTEL=3Dm
CONFIG_SND_HDA_RECONFIG=3Dy
CONFIG_SND_HDA_PATCH_LOADER=3Dy

Before intervention
-------------------
Selected lines from init_pin_configs:
0x18 0x00ab9050
0x21 0x004be040
0x22 0x400000f0

driver_pin_configs:
0x18 0x00ab9150
0x21 0x004be140

user_pin_configs was empty.

Selected /proc/asound/card0/codec#0 nodes:
Node 0x0f [Audio Input] wcaps 0x1b0791: Stereo Digital
  Converter: stream=3D0, channel=3D0
  SDI-Select: 0
  Digital:
  Digital category: 0x0
  IEC Coding Type: 0x0
  PCM:
    rates [0x5f0]: 32000 44100 48000 88200 96000 192000
    bits [0xe]: 16 20 24
    formats [0x5]: PCM AC3
  Unsolicited: tag=3D00, enabled=3D0
  Power states:  D0 D3 EPSS
  Power: setting=3DD3, actual=3DD3
  Delay: 11 samples
  Connection: 1
     0x22
Node 0x22 [Pin Complex] wcaps 0x400281: Stereo Digital
  Pincap 0x00000024: IN Detect
  Pin Default 0x400000f0: [N/A] Line Out at Ext N/A
    Conn =3D Unknown, Color =3D Unknown
    DefAssociation =3D 0xf, Sequence =3D 0x0
  Pin-ctls: 0x00:
  Unsolicited: tag=3D00, enabled=3D0

/proc/asound/pcm, CS4208 entries:
00-00: CS4208 Analog : CS4208 Analog : playback 1 : capture 1
00-01: CS4208 Digital : CS4208 Digital : playback 1

After adding one user pin and reconfiguring
-------------------------------------------
user_pin_configs:
0x22 0x00cbe160

The raw Pin Default remained 0x400000f0. The effective override set
the input pin's Pin-ctls to 0x20 (IN). Selected kernel log:
snd_hda_codec_cirrus hdaudioC0D0:    dig-in=3D0x22

/proc/asound/pcm, CS4208 entries:
00-00: CS4208 Analog : CS4208 Analog : playback 1 : capture 1
00-01: CS4208 Digital : CS4208 Digital : playback 1 : capture 1

Physical optical capture
------------------------
IEC958 Capture Switch was initially off and reads failed with EIO.
After enabling it, the direct hardware stream could be read. With an
external CD player connected to the optical input, 44.1 kHz, S16_LE,
stereo captured recognizable program audio. Powering off the source
produced all-zero capture windows. In a continuous stream started
while the source was off, nonzero samples returned when the source
was powered back on. No ALSA capture reopen was needed.

After cold boot with the same pin via the HDA early patch and the
capture switch restored by ALSA, a 5-second direct capture of CD
audio produced the following summary. Peak values are absolute
signed 16-bit sample magnitudes.
Recording raw data 'stdin' : Signed 16 bit Little Endian, Rate 44100 Hz, =
Stereo
channel_frames,nonzero,peak [(220500, 218159, 21539), (220500, 218172, =
20635)]
capture_exit=3D0

7.4-rc5 cross-check
-------------------
Canonical mainline test build 7.4.0-070400rc5-generic
Package version 7.4.0-070400rc5.202611292253
Build commit 9284d5d4ee74e8e9d372ae45739b7c0ac226ea91
Booted via wired Ethernet without the proprietary wl module.
Loaded snd_hda_intel with an empty modprobe config for the baseline.
Kernel taint was 0 before HDA loaded and after the recording.

CS4208 was card 1 on this boot. Selected baseline values:
init_pin_configs: 0x22 0x400000f0
driver_pin_configs: 0x18 0x00ab9150; 0x21 0x004be140
user_pin_configs was empty.
Pin-ctls: 0x00:
01-01: CS4208 Digital : CS4208 Digital : playback 1

After writing 0x22 0x00cbe160 to user_pin_configs and reconfiguring:
Pin-ctls: 0x20: IN
01-01: CS4208 Digital : CS4208 Digital : playback 1 : capture 1
IEC958 Capture Switch: on

Five-second direct capture at 44.1 kHz, S16_LE, stereo, while the
external optical CD player was playing. WAV frame count, per-channel
nonzero sample count and peak:
left   220500  218167  25319
right  220500  218179  25823
capture_exit=3D0

--Apple-Mail=_89AF119A-EBDD-462F-9CF2-B457EA78DE9D--
