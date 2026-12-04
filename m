Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796389903;
	b=vIvAvtHRDzmiWawFfMVbYqxLTB2cl7h9Yw0y+wQcxS93xPz5vB9pmqefDAPYwmxw7Ek2
	 +B7yu3W+0KauPRsZ8xmna0rmLDGoFwt4eQaDI7rXsADUdkiLz4Dng7/v16odyb1h2ifZq
	 UJwqegB7P1UM3OPfgtbvI5TB4JNtWnW4FOWjU+RqjY+nDDzsVMRGIkW+eU8Vf0XLCnnhY
	 hdh7r3Oq3tSPAQfayVIDoR7zPsaGqnHR420hdWb2GXvBSY/QctLLYrRYyH0QXK0ORFy8I
	 RidAO72jB+ez0rjD4jS/HqvxHnRRNPcWNt2MmusSLCb71wZpD1tOkaLiLVxftXrWj4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389903;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=J+wFT7sN24CZQcZg+EZzlRBDNtN5yUJEmy1r8jcgUQ0=;
	b=Era9y2C44UombGag4U1ZKBlurM6M5cmcz+HyfZVcxUsedOKSNrB1x9i3MguZjr0NhfPW
	 E4F3QjtNC1pcaQOKdyMNRwAm0/BBwAtuSYMjW/TmsIEUUfaGqKvkPpJWta3j9Gfzsifxr
	 S5RNVST6S7b/Nmoxyr6hi97m9b7pl//Kjq7tAJ1pbG0C/FPUFYajuiNyVqDP4mvfewW9G
	 zEQFF6/vW/iOsLy9zBk55Vw2HBZn5JhEpY3uFjNInivjuZzE/dZKIaGsnJjHUvfZKpU0+
	 wq0MbkQFlXbWu8vHigAzUWbRLMag0aFnMr+Swryp8kEQo6K8r9rL0/aReQ4190+qAUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TJlMSGTO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A89606A322
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 13:11:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8A89606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TJlMSGTO
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5126505cb3so157990366b.0
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 05:11:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796389901; cv=none;
        d=google.com; s=arc-20260327;
        b=g70p8Km3HNJF5w/bIRZXk69f6OG2hkc7VIwYN3nvwtyOyebaZ2MT5z8MLZRXjepmdW
         dIkS5Dar7W13ykEcpC/cAv3CaldqHjjee4jjAKySlvm0WE0PvFt5d5alTn9f0l6/u5LA
         fBtOT8i+vwpcauqwyW3nwueRin2wmXIHGdqQEZnmV3pwJWfx+fhhx3PXd1k9vtjsq6e1
         Mma6EwK28us9I1EBUFT4b6tNfrNDkBO4Wesvzc2+NPJr2RK2Oa18Dc9YHlAXh68U2WG4
         08jYRJHj7lwrFYahPyShzRaYvr0sjVFdL4+NYljJxEW7OptELX9tcKup1XrpsmvFgX2a
         vN2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=J+wFT7sN24CZQcZg+EZzlRBDNtN5yUJEmy1r8jcgUQ0=;
        fh=7FLZ1ee2g7CCTzKvJ3xhJsow+Jy0BMxLkSJbdJsi8Dg=;
        b=nF+m9WU6wjPU6Wd5lmxagN04wo3zupdeCd4UDdzLlFYfVRrr1jIEet2ECfsc36hezb
         +8sxgEvHB77pezA6C6U6oPsdQq7Xx9ND+zlEeNshbZg/yywgfShMPFej5R8ZcHvmoLvz
         5tyxSPVWXLWpT1byeHC93E+KA2dGeqDSk4NgjzMrA2jfb68i81ttEB3c7YLoV3B4Uplx
         D4K0PYWxF0bmDKipIWyf458llt+q6aJXktnGEt6+ytADpegAheY2ooFvsZhpJieJtxPB
         t+GsVUsqnjEZbMhGKgIox5WBYQR2ti2PUYzUg2n9ZjL3dXXK2ONVlY4SpihRuYhfRFkm
         qaTA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796389901; x=1796994701; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J+wFT7sN24CZQcZg+EZzlRBDNtN5yUJEmy1r8jcgUQ0=;
        b=TJlMSGTOcFbvlaAwXEMe56bnFUsA79NOZuO++fMK2NRjiroeuB/c+QffPOoLhw4kGi
         leQwgWkPuzMP4sq3bFZxkVgxLMJ91sAAwQoaU89Jt4DFlkr2TN/bW/fhJ5mSovbASLta
         h/wjXQjcbOz897eFaYCYM5ZB6YcjZI6FCCDgzv1vCyenzq3Bg1s5ow/4BVWhN/RHPAtE
         KiQMarjn5F+81ImF8VRNx6peqVtOBA+Ri3uqkyFIjzmdwD50YZAo3xzEySWnwgkesCC1
         n8jmqjSu7QTHa31nt9A71sv4LOzc7U9SQXoITGXVx0/MGVx88Y+QUUv4VQ3O0cZJr0hn
         Ww1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796389901; x=1796994701;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=J+wFT7sN24CZQcZg+EZzlRBDNtN5yUJEmy1r8jcgUQ0=;
        b=ZBhCo9QS7VrmigDy25q/1/6CujxqZJM4k1DRKVwVN6T5mu+Mop/IcOuXKOVaEFnOfJ
         +gnSx9+ApVtfGTqMvS23xfdGnyqRg2j9KlNrY9DV4GN3N/1UAZDc3zIWxEb00cGlkInr
         XanDYYoyLeFj3avt5TEjHlZ6LUxfbVNIlZksw5+DciROEXfQdUDBdMVDdcReYaNANXqv
         Kvk/FWqYQDsudS33h91FA0Xf5IEil2riVeM4ShHf9SMevggD/J4xEPqJKcvjkKis/bS1
         cejNNsjVXl4hDbTaMWua8HUTycb1IULtQEakA0XnZtsQ8Pzkhh7ufXDFMhpHoTB7NjzJ
         7WUA==
X-Gm-Message-State: APuU4Z/2mMGZLYrmhz/5fd/zN22dekvk9nX+xJbD9UzU3ct081sUIKIM
	CbRJQYMe7OZQCr/ivsazaMle2hrouGz4qnPo8VTyOdQPgTJcvJZeb+RuY7e48r3+NXJRRpjc9hp
	HfwTSLSpK9tXQQr6zsBMbR+mdvevA8s/2UpSpbmb3Pw==
X-Gm-Gg: AZFdTZf3eXPz5nvylQLjTif7e/ISCBpnSoQn4VLwoCJvSpKVpyxd6ThCGgIP4A/ebc2
	nzP6HhAohUCnQR8+adWkpSFQNiD6UajTabxDtOpzs0pOtsWy5vDdbs24Jk4C0r/rstBBXR9/kSt
	D8U5I28rxLgqXI7oVgV4Aum4WbK1WrH8qJtEjFdzTAfF/8UR0YL/oSrM4V5fZe1hj/m01JomRpg
	xWIzNlWSKBRzh9uifpGpa9iEsOd+n5jQp7VpS3vJ+vJyXDqFS8IaZy6+sOxseIiA6cxaZk757zc
	KFIFH57q5ctAyZdWTXyYndpZ4O3AfveEQyM5QKs0I/f7NOYklGIAFH/eXB/1AnOO/w7AvevRTQj
	VkRSCw8UEHgeB6VTDceVOE4mjUEHlSKZRMzKETkclQJhLG2tNTs47NdMnK+dX9A1UYkE5
X-Received: by 2002:a17:907:868f:b0:c4c:b4fe:c9e8 with SMTP id
 a640c23a62f3a-c52624bf986mr141108866b.38.1796389901172; Fri, 04 Dec 2026
 05:11:41 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: makai81 <makai81@gmail.com>
Date: Fri, 4 Dec 2026 14:11:29 +0100
X-Gm-Features: Aa3M54o9WX5eEE9QqkyaAajCR2VjegG8V9pC5yRo6UBShMImoaPk_naLhGE_6ks
Message-ID: <CAGnaGqvnJq3hova549o0eC3p-e4cjStePRDOunmbjrKHw=3=rg@mail.gmail.com>
Subject: [ALC245] No sound from internal speakers on One-Netbook 5 (SSID
 1f75:1603); headphones OK, no existing fixup helps
To: linux-sound@vger.kernel.org
Cc: perex@perex.cz, tiwai@suse.com
Content-Type: text/plain; charset="UTF-8"

Hello,

The internal speakers of a One-Netbook 5 (DMI product name ONEMIX5,
BIOS 1.59) are completely silent under Linux. Headphones work, and the
speakers work under Windows. I could not find an existing quirk for this
machine and would like to know what it needs.

Hardware
  - Intel Alder Lake PCH HDA controller 8086:51cc (Core i7-1250U),
    legacy snd_hda_intel path
  - Codec: Realtek ALC245, vendor id 0x10ec0245, subsystem id
    0x1f751603 (HDA address 0); HDMI codec at address 2
  - Windows reports the same codec
    (HDAUDIO\FUNC_01&VEN_10EC&DEV_0245&SUBSYS_1F751603) plus the Realtek
    software components; no separate amplifier device is listed.

Kernels tested, same result on all: 7.2.10 and 7.3.6 (Nobara 44),
6.14 and 7.0 (Linux Mint 22.3 live, standard and HWE ISO).

Codec state
  - Autoconfig: line_outs=1 (0x17) speaker, hp_outs=1 (0x21)
  - Pin 0x17: default 0x90170110 (fixed, internal speaker), routed to
    DAC 0x03, pin control OUT, amp unmuted, no EAPD capability.
    All mixer switches are on and at 100%.
  - Pins 0x14 and 0x1b are EAPD-capable but have default 0x411111f0
    (not connected).
  - Codec GPIOs: 3 pins, all disabled/low as probed.
  - The PCM runs and the DACs carry the stream; the same test tone is
    audible on the headphone pin 0x21.

ACPI
  No CSC3551/TIAS or other amplifier devices, and no audio-related
  names or methods in the DSDT/SSDTs beyond generic HDAS scaffolding.
  SoundWire/UAOL property nodes exist under HDAS, but Windows shows only
  the HDA codec. The NHLT table lists no endpoints.

What I tried
All with direct ALSA playback (aplay -D plughw:0,0), PipeWire and
alsactl stopped, and with headphones confirmed working afterwards.
The speakers were silent every time.

1. GPIO0-2 driven as outputs via hda-verb (masks 0x01, 0x02, 0x04,
   0x07), both polarities.

2. COEF differences between a cold boot and a restart after playing
   audio in Windows (node 0x20, COEF 0-141, raw capture with
   snd_hda_intel.probe_only=1):

     COEF   cold     after Windows
     0x08   0x6a8c   0x6a0c
     0x10   0x0020   0x0220
     0x1a   0x8003   0x8d0b
     0x24   0x0000   0x0010
     0x26   0x0000   0xf10b
     0x28   0x0000   0x005c
     0x29   0x3000   0xb003
     0x2b   0x0000   0xffff
     0x40   0x9800   0x8800
     0x67   0xf000   0x1000

   Applying all of these on a cold boot (0x2b does not stick) gives no
   sound. Restarting from Windows straight into Linux after playing
   audio there also gives no sound.

3. Pins 0x14 and 0x1b remapped as an internal speaker through
   user_pin_configs and reconfig: the driver accepts it (line_outs=2)
   and streams, but there is no sound.

4. These model= fixups, checked with an internal-mic tone detector
   (a further batch ran after the capture path died and is not
   counted): alc233-eapd, alc245-fixup-bass-hp-dac,
   alc245-hp-x360-amp, alc283-dac-wcaps, alc285-hp-amp-init,
   alc285-speaker2-to-dac1, alc287-ideapad-bass-spk-amp,
   alc287-lenovo-legion-aw88399, alc287-yoga9-bass-spk-pin,
   alc295-disable-dac3, alc298-samsung-amp,
   alc298-samsung-amp-v2-2-amps, alc298-samsung-amp-v2-4-amps,
   alc298-samsung-max98390-4-amps, alc298-spk-volume.

Questions
  - Is there a known GPIO/COEF/amp-init sequence for this subsystem ID,
    or for similar One-Netbook/OneXPlayer-class boards?
  - Is there a practical way to see what the Windows Realtek driver
    writes at stream start? A restart after playback only shows the
    state it leaves behind.

I can provide full codec dumps, acpidump output and test patches.

Full alsa-info:
https://alsa-project.org/db/?f=c4d691850eb8c0134835b57bc1af0356e29bff2f
Discussion: https://github.com/Nobara-Project/rpm-sources/issues/676

Thanks,
Rad
