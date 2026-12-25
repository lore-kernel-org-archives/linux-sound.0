Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798182713;
	b=XCaQ++GWitM08d+jrXqjIC7aYkiXE9/GS+JN7QLQMaijHeR0nJ2DnvUUVP2ETpU/wWGf
	 u1Vb3ZFFFXHFmmvIP0+Ol2EZVfQVxoyGQNSeS0GY7wBg+SMRBiN2oj9cgmkJ00kVGySLf
	 I1LCFlaLS7r113hxSh2m4LlpBb65XOpF1SjAnBMSowSrv3u12qdMk02SfNVxXde6yjalS
	 TnQEo59N0++Bdjs6fMF5Cgy2vYunw6fQekKYZ2yBneLmTEIQ9RUhspst4TV6Wqqmm1JNr
	 0M7NZPkW+nkDZma0d7DDHmwiOFGaAmiCkNGu4OhO+hlZ8552BdxgVEmiQQ9wNVU8Tyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798182713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=1t8YcJMHFq7joPsbis3a0ZhN94tTgul8P6+RiwS9fVA=;
	b=PZVRkOPrvjxlW+tJy1y8LgmwYOYFTwd4EzMbR2YTMnyeXpY6+szDxjOxCr0iuqaVW+jw
	 Q/RuTlADTHOdEm81v/moPSSZm+4Ir1WSHC1ggEUgzoeIuuwHkT2b4N1e5urqLvqvmCfG1
	 b0YryS6AzgksyTXqg3ca3a9OoNrHdT6s4DAfHH4EnvmQXVutfuRe+hqF21INGpi5jdIKk
	 YzIjoSKdH64+yd82/H8QJ/u858z+gW6hzNZCoBmJlcuwCT1L5FgXnEHIYmgi4CQUBRe2l
	 qytQKCHrI13EZNWjq6ErzgJnE4NNclZzhP7k4YwlJ4J0wYm4oFvGfWox02r48hAuc7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dlk.ca;
	spf=pass smtp.mailfrom=dlk.ca;
	dkim=pass header.d=dlk-ca.20260707.gappssmtp.com header.i=@dlk-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=txK8cvj6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4023B606A31A
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 07:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4023B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dlk.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dlk.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dlk-ca.20260707.gappssmtp.com header.i=@dlk-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=txK8cvj6
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38ab8092b33so5389254eec.1
        for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 23:11:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798182712; cv=none;
        d=google.com; s=arc-20260327;
        b=jTh5f2t7P0txWiW50s1x4AkhDoH/7k/Gr0ftzQj0GZNHDXXztR+lWco4WdFim7h/ST
         eDqVZs+89sDi1YoK5lKPTQ9tfnUDUjvgb1BwlOsfv+WxkVsdixK+49K/t1/vtzNDGjBa
         SlSUYzFAsqcBZW6v2EB2qXkKJP5Be8JTdQnJXEiDG4TdwoDDLdLmMI4wltReEbHqPskK
         B5ZcGYHoiyPxmgU4MW7xnL5XQP5VHendZ2M3O8veRrYbfEEY09ECZSA03NyXYGrYwwEU
         BJfM0L073Mvo5ogtTydz+5LasTmfMEfj3d0CflLg/J1bJ6CZH/YCuBc+wV6cedelh9av
         Rzgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=1t8YcJMHFq7joPsbis3a0ZhN94tTgul8P6+RiwS9fVA=;
        fh=kpr3ikDI9t/iP00V5GxYhsBExhJhFddqJGY75LSRDmw=;
        b=SECPziL0IegtQYXZywP26QmILB5KR3thYZtu3ZRmKAwKM2hYn/+nt3PkWljCoYycB/
         F8LcJMDSRfpnGR5r2qciFv4glRPwmAtJsPMH93UczW++anUomHnvAKWPEcFdVwrP+BvN
         SS/L+0+fXHirdD7IZtnNMcEliDlzw6yNLtUhETVnZbG+G8e/JtSU/AesNXBowvR9MT+N
         n8gOAEi09BApXEBPEVdNmwFCAU5O8PgnBYVh1qqo113XF833vtLTq5LNXbZzHVTy1YGD
         F0a8UHy57EJCc7zIADtXvKufUz8bkM26u0Hi8rvbyZLzDlN6HbG8cA0yftz39C82YhTj
         /HTg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dlk-ca.20260707.gappssmtp.com; s=20260707; t=1798182712; x=1798787512; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=1t8YcJMHFq7joPsbis3a0ZhN94tTgul8P6+RiwS9fVA=;
        b=txK8cvj6MoqLjMNM8XYTJsZ3/kpzMPeLrlk0KU0CrNFOqjUuGLaPI1nElLTLGelA0a
         enVW4jZyDCnBe6rBuay5SiS/gMk64zlfc/TYlGPWRy1PLrkHqtb6jmID7WEjc6/10ZNP
         2LLsPiuzB6qWIA42/WbmHgm3uQdMs1A/wfWEGy0qgz1rAc4OkwQObx1tejLj8fX0Y9Zc
         C1cLt9JC+nq4FoheVVw0tRQXxp4WO+hp47uH/8NkTZjMyRExqA4vlD+kr1qm9if5lwzK
         1n2TqldTuN06Jgy4lJ0fcnB9rqDwtR2tnE/k4cJdpfT4x6zgbw5r4PCcic2xAwZcOoqu
         dTmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798182712; x=1798787512;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1t8YcJMHFq7joPsbis3a0ZhN94tTgul8P6+RiwS9fVA=;
        b=NWUk2jmNAvE+ry8SvOvwXzbKOxAJgVf9xSyOu/y7Uaf5x9Mi5sJEFHDsHC6hj0mWyT
         5TrQi2JKfVds1yUdjl/yGZfPLnhC6PyMMxBcSzeuKH8EEnVr+2nRD4nu19GWywybxDbj
         EO8+skCUdNH/1MilsH/2w1leNQHYIGo6wZRMHmE2NINOfMMq3cqivB2PX7rhK7gq0R4T
         ihRYvHSV4ZVtqRX0V4OM91G56c3OPWujzinwgcJb03GhVpfDCFqf0pe3j3V2SxcjYzAF
         bJfOdeuF/HB2/NDwS1fd7u9PE5I9bV9nIR/b3tGmNJQVuTsPCtA0rUDicNahe2SdPVwi
         ioWg==
X-Gm-Message-State: AB4q+uFvZUO7VemGjswhi16si+k3iG32zvHo57mpyp9Wiv5AzWQWCrGj
	DnsJ2TAvR0sgavXTKxDdQF6qvtP6iB+U5mwDTNB8PwlmlVN/v749+1nYXWZkusnJAX8PfcxrbPD
	z2tbsLpnBFbJGnL4dugd0qgvHFI0BoBkpxbd40sDs5EVtmvrpS25gwCjk
X-Gm-Gg: AZFdTZdWDhu7LfTuW/OT/FEmOSeN+jD7Z75trGVH7w2xgFDMT/7sU3gCnw3uSu16+t8
	E0SMvHhorYsRBPqMTzb2ceOxH2prXOuSwGVZ8mHeATy482RulfRrcJrg02OL+IXiM7Aw7hJ2eUo
	0153N6yOpYHI2ThhqFmQ7VQMjoEOxOmaLD19B0N8uFUgeWwWO7RphnTK+YXQGM1KYN2vCut3khs
	zs+F+Jik/2cwEnYFxWwfRA7WHwdBhHN40S96W3Ry7adwUFjpVi/VnvYabjgDu71OIlkzm+40dCd
	adNDn1y+iFIpMRBUjZpTJLbRVmOuz5JhF//I4oiBFM9lMiDhpc4y6wPxHNVY7AiV/jn25QKNc+L
	041H2qFYdenn3U35LYbyRP4m7EGq6NHbLptvrvkBsldIqX8drmtEI0S7ZYB+AwYqt/gRo+rmEUa
	1ICgYT2BxPqKPpd8I=
X-Received: by 2002:a05:7300:8c15:b0:385:cbc5:7eeb with SMTP id
 5a478bee46e88-38b278b26b2mr16477560eec.15.1798182712140; Thu, 24 Dec 2026
 23:11:52 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Darrell LaRiviere <darrell@dlk.ca>
Date: Fri, 25 Dec 2026 00:11:40 -0700
X-Gm-Features: Aa3M54raVGvSCz4EfiPiwa4b8jEnhXTUydX6coSH6-7cObIUoWM8k0inDTOn5lM
Message-ID: <CAOfZiFbs91eDXjgDMvqn8jhpeu4jzic2Wuy-fY95GzNdMQRmtg@mail.gmail.com>
Subject: Built-in speakers stop working after warm reboot on EUROCOM FOX 4.0
 (Clevo/KAPOK) with VIA VT1802
To: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Built-in speakers stop working after warm reboot on EUROCOM FOX 4.0
(Clevo/KAPOK) with VIA VT1802

Hello,

I am reporting a reproducible issue where the built-in speakers on my
EUROCOM FOX 4.0 laptop stop working after a normal software reboot.
The headphone output continues to work.

The issue has been reproduced with two kernel versions.

HARDWARE

Laptop: EUROCOM FOX 4.0
Platform: Clevo/KAPOK
Audio controller: Intel 7 Series/C216 HDA controller [8086:1e20]
PCI address: 0000:00:1b.0
PCI subsystem ID: 1558:1550
Audio codec: VIA VT1802
Codec drivers: snd_hda_intel, snd_hda_codec_via

SOFTWARE

Distribution: Arch Linux / CachyOS
Kernels tested:
- 6.18.68-1-cachyos-lts
- 7.3.9-1-cachyos

PipeWire: 1.6.12
Desktop: KDE Plasma on Wayland

STEPS TO REPRODUCE

1. Boot normally. Confirm that the built-in speakers work.
2. Perform a normal software reboot.
3. After reboot, the built-in speakers no longer produce sound.

EXPECTED RESULT

The built-in speakers should continue working after a normal software reboot.

ACTUAL RESULT

The built-in speakers are silent after reboot, while the headphone
output continues to work.

The audio devices remain enumerated, and mixer controls appear
unmuted. Direct ALSA playback using:

speaker-test -D plughw:0,0 -c 2 -t sine -f 440 -l 1

also produces no sound in the failed state.

DIAGNOSTIC FINDINGS

The system uses the VIA VT1802 codec. ALSA identifies the internal
speaker output on codec node 0x24 and the headphone output on node
0x25.

The kernel log includes:

snd_hda_codec_via hdaudioC0D0: VT1802: picked fixup for PCI SSID 1558:0000

However, the PCI device reports subsystem ID 1558:1550.

The VIA codec driver already contains a Clevo vendor-wide
VIA_FIXUP_POWER_SAVE quirk. I am not asserting that this quirk is
missing; I would appreciate investigation into whether it adequately
handles this particular model and its reboot sequence.

TROUBLESHOOTING ALREADY ATTEMPTED

The following did not resolve the issue:

- Restarting PipeWire and WirePlumber.
- Removing EasyEffects from the audio path.
- Restoring ALSA mixer settings.
- Reloading the snd_hda_intel driver.
- Toggling the speaker pin's EAPD setting.
- Disabling HDA power saving.
- Disabling Dynamic Power-Control and Auto-Mute.
- Testing the VIA VT1802 loopback-mixing workaround reported for an ASUS X55A.
- Changing codec runtime power-management settings.
- Unbinding and rebinding the PCI audio controller.
- Performing a PCI function reset.

Importantly, codec runtime suspend/resume did not restore speaker
output when the system was already in the failed state.

RELATED REPORTS

An existing report describes a similar VIA VT1802 internal-speaker
problem on an ASUS X55A:

https://bugzilla.altlinux.org/show_bug.cgi?id=45606

There is also a Linux kernel patch discussion concerning a runtime
power-management workaround for the ASUS X55A VT1802:

https://lists.openwall.net/linux-kernel/2026/10/17/579

The ASUS model is different, and the suggested workaround did not
restore speaker output on this EUROCOM laptop.

REQUEST

Could someone investigate whether the HDA controller, VT1802 codec, or
speaker amplifier is failing to return to a usable state across a warm
reboot?

In particular, I would appreciate advice on whether the existing Clevo
VIA power-management quirk adequately handles this hardware, or
whether a model-specific fix or additional reset sequence may be
needed.

Thank you.
