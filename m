Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797131354;
	b=qrZADO0XuSQGZ8T4E6HAMUDTdQctkOdgkAjsxaRMeEKcfBQE2VgC+071VZUtg1NMEDKa
	 N5i4gMIkcnzlcVzjiqSkixnjWcSgHH2VH1H96JkViQuhGbzkX/TPXLx0c8nl3L8vb4a3I
	 b9m4Qy0KJfgQJiFECZJZjfDUtSfgUVkRgWihywIL5t6wSfcZLCwrT6XynSuh56TX0rxce
	 V2EUmaEiZomcKdH3UzuyPARNl9iawtSicM/AoCdPHWXu9fXpg8lKa5mfWikGfOpav4HV+
	 iyr/viVkQ2t01YqV2Ar6ZxoYGk91D4ZbiMPqmBkztSCyaC1Pn1G00y6W/s4VRgyaYLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797131354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=/Mi3jvism2T/h8e7QLViND8vsTxcpEaKy8a7K0RVij8=;
	b=RHjus/eD5EUm1n3XQH0FYhjHpTLBLovDNRM0jvOTbbSPE05U62R/Od3anmQNb8LBHSkZ
	 hyfERWQcWjSrSeB4JVKOgWiNoBFJx6gNQt8rfBR9iSh/KQdV6UYQgWHnkN5iqk2qtaGkF
	 TN7XuQIVSa0tB3zv2Qwq5/fMYEQq/2tdgC56U8APoaptLlucrgPejyeLseoD/YqBOXMFg
	 CxjFoqB0EWtXApI8QsTNDzjwv2NLxm4xIgWV3V71Xiim0RfVDbYvAuijGNvpOT5tOmq1Q
	 oLRqq+VO1Daj2ViFksoIA3X5o4B6tfLbsXubsDdNXuANjtLbffvXGMSkJa0Cl9U9fCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VcARNnFw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D00E606A31D
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 03:09:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D00E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VcARNnFw
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-4adae3eb4d3so728251fac.1
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 19:09:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797131353; cv=none;
        d=google.com; s=arc-20260327;
        b=nCWj/Cebc7Yu74kM5a5771dwdq+rTgrXBYh+YDuFPq/4iwD2NQ/wNKOzBBebpYZ8QP
         XoAJoZbD3yRsJLh4AmxRKjbwlf5sJbdrUlvw66L8ul4Bll9o+cCo4yToRs7BLQuduUJu
         Z91u+SJHjyTmfCGFI4/e6EG5//6bi740gl9wiUUjm3arl8SSGtYCANHe84s4Ng28m1FB
         O7E+twUo3V8xgvW1AgUF6ir6RqOqnvVLwTzPPOEwCoC1c5ewLWt5ALEH9wTupzfjYBi7
         KY67MiV6O7NYsM0HCgzNwakkscHjkbcxjgu8OkIaBQPhv2J7z0kTSmnYL61hAtpKjCRL
         2OBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/Mi3jvism2T/h8e7QLViND8vsTxcpEaKy8a7K0RVij8=;
        fh=ehEutJm4psDHFOCNY8mNb2KyLcXp4wmqZ3xZinzfsgE=;
        b=Lgzeh6yO2ocRTsMKozaJP20ImX5p3QXWNb1IFFFLXR/ra0c3sOVkI54Xl5j7yghLxJ
         EbPKWUIlIykEymhyGkTNK7AbKZLXxWfT4IrdvS+IIHV8n/aL7KYKZ0bdWCSDXIVJ9eGE
         MnlX2kTCgQN1GiDVpv9s6HmXAaeNdOMTY5j0AKm7N4MQoRBMd1hgfeVNkhF1om+fWYyJ
         JVjVDHhHurG67dgQkRL/zsbOcY3GqsAeb/p0oYWtrGuyRmKqHlXKjxPJKxqIr09pZsxy
         M0AfcmPkKFWvraAJT+G6EhTT539RoWlFvX2VJoJPiRXBmLtUpi6kuJlbAsWjSm2EGbOZ
         E+GA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797131353; x=1797736153; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/Mi3jvism2T/h8e7QLViND8vsTxcpEaKy8a7K0RVij8=;
        b=VcARNnFwQJD9pBDYk7uT0BEmwBF9E56WKXhMGfp1BdhBFaZxjk0vz8ieKqVaPUoxVX
         uUjb9oRumbRlEtXudhV/odGkBiqcVFuEmhUsi4l2obSteDO4wSJNdu6B+abBggbaQKUn
         FHcylemj4zDTtqia2o77hYpZXHhquX7Ax0V8vY5PRzDfkE+bP0YFW7ofm256j/ONJd7U
         G0nBP/gCAB7/GdAp3SD9ePXxP2M8GHjL+NKNtjBC2/pjpkLLyDdV0fap26YKPg0jqL0a
         KjNK13B3DNJ3nBr87ry3uqySUnsWI9DcBagclITFywfe9EIVYOhIp3RwviXz9+yfkuww
         zJ6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797131353; x=1797736153;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Mi3jvism2T/h8e7QLViND8vsTxcpEaKy8a7K0RVij8=;
        b=YZcvaAeRTdmZbeBwYd1GWBxVdS85dFr02szFRkxUTGQHYDIM7rnYYf2k0cpmR1BUPj
         aA350oUC1c5osuubDpkc03VX3mUlLftIWm41FiIAO5MBC7DaKutYKW5blds0k2ZjC6ek
         ftI0BIRDZzzc866Ew+5PDetzsUPSToOmqz9OPVMkHVY8VzHGbSdNYj9Eg7fy/c7onEGB
         +LGj5WvzSJgWIrAaww5vFb5DUmszEvJZTMD4FeG6hJXBTYf2knMDk7MvpdiYbFmLv8MD
         sUyd3o/JmFrhLOgkSj04qH9dh678xGo0GZ61Bi8Zwjna4W0DX2Ed465cMmM9rIhcAA+u
         ioXw==
X-Gm-Message-State: AB4q+uHrMhR+VO72PuT1Ey74guR2s/92LYcL9aY4fehmKtslYXmE1IUo
	1TZbyMxDNFVpEBnpnnK4rOHoXPS9RhweSKaXJvKlrmkOYFiGB//hdfzhnltkr7eg6Zr14xpmOy3
	gkANMMapdND7b3v3Gcv61XTNQ1yl6eOOMXKfpu6E=
X-Gm-Gg: AZFdTZeyn/Rf4MhqB1dLGqzK6BupgO+VS3HCThCG/4Lx81J1aD+Txao77LGjGiVwOgE
	Dt9IzRF64bZa+kA8AJBWPdphtsQ1J5nu+xxcVM7i6uicmfOLY72wU7GQ//ankt57pKGMCGllaS2
	YuyGS3VfYelQJmttnlKZcbQivdIqf+rJHqeHdUyUdHl/M9qb63rgnuzlxWouBQ5SCN7cNB7GJj1
	a5UQZTTbf/4b5lcviZsofEDI2EUTjt3iXzsSm6Zfil9VzTKO3WT/Ej+Y8vTvLgV4xgpYEvZ62QC
	xMvWfeMfhuAnnCBcKiS9JoUQGZ2/gsGWxww9GEIMJrG+lUoGJm/nVhUFcYpYt+AyEOkg3sD9Ynz
	I4gJ84m6WZj5RHnXErtQrutlVaEg0jOesyHxWng==
X-Received: by 2002:a05:6871:b2c:b0:4dd:fd92:72b7 with SMTP id
 586e51a60fabf-4fef3831cb1mr2220603fac.37.1797131352598; Sat, 12 Dec 2026
 19:09:12 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAFTWVfxqDKKBCisdGCfFCvNPCoMTpzhrco4h+3VU8HZYzujQhw@mail.gmail.com>
In-Reply-To: <CAFTWVfxqDKKBCisdGCfFCvNPCoMTpzhrco4h+3VU8HZYzujQhw@mail.gmail.com>
From: David Well <dave.dabbelju@gmail.com>
Date: Sun, 13 Dec 2026 04:09:00 +0100
X-Gm-Features: Aa3M54rShB4H02IQT5bKsb5LwhQWSNiXBKIND8XyWcJcNDVdqW45a5jAWFQ5DcA
Message-ID: <CAFTWVfy6=V-bZ9gHP12x12bXYZRgvk75GqUGt7V=Y9Jx--z9cQ@mail.gmail.com>
Subject: Re: [BUG] ALSA: hda/ca0132: Sound Blaster AE-7 output goes silent
 mid-stream while PCM keeps running
To: linux-sound@vger.kernel.org
Cc: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>, 
	=?UTF-8?Q?Bj=C3=B6rn_Lieske?= <tangshode@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

a follow-up: this looks like the same issue Bj=C3=B6rn reported on 2026-11-=
02,
which has no replies so far:

  https://lore.kernel.org/linux-sound/CANDRFVyCFpxHnCU6xX4CkP9Dtz+5ZtdNDsSB=
+EV7hBE+hsQ7Ug@mail.gmail.com/

Same card (1102:0010, subsystem 1102:0081), same Tsi381 bridge
(10e3:8111), same symptom: analog output goes silent and comes back after
reconfiguring the output. That makes two independent hosts (Ubuntu 7.3.0
and CachyOS 7.3.8). On my machine it takes minutes rather than his
10-30 seconds.

My data might help narrow down the mechanism, because it complements his:

- My PipeWire node uses the default timer-based scheduling, so no period
  interrupts are needed; the IRQ 16 count did not increase during
  playback. The output still went silent, while LPIB/hw_ptr kept
  advancing at the nominal ~48k frames/s and the PCM stayed RUNNING.
  So, at least in this configuration, lost period-completion interrupts
  don't seem to explain the silence on their own.

- Bj=C3=B6rn's repository notes a regression on 2026-11-03, with his
  experimental MSI4 driver: period-completion interrupts were lost while
  the DMA position kept advancing. That is the same "position runs, no
  sound" pattern from the interrupt side.

- On my side the codec#1 dump and all mixer controls are byte-identical
  between the silent and the working state.

One question I can't answer myself: with the CTHDA preset (non-snoop,
LPIB position), does LPIB advancing actually prove that the codec
receives valid samples? Or could the DMA engine keep counting while the
reads through the PCIe-to-PCI bridge deliver silence or stale data? If
there is a way to check what the CA0132 actually receives, I'm happy to
run it, and to test patches.

Thanks,
Dave (analysis AI-assisted, Claude)

Am So., 13. Dez. 2026 um 04:00 Uhr schrieb David Well <dave.dabbelju@gmail.=
com>:
>
> Hi,
>
> On a Sound Blaster AE-7, analog output stops producing sound after a few
> minutes of continuous playback (often within 5-15 minutes, fastest while
> watching video streams in a browser). The PCM is unaffected: it stays in
> RUNNING, hw_ptr keeps advancing at the nominal rate, there are no XRUNs a=
nd
> nothing appears in the kernel log. Closing and reopening the PCM (e.g.
> switching the sound server's default output away from the card for a few
> seconds and back) restores sound until the next occurrence.
>
> Everything visible through the HDA widgets is identical between the silen=
t and
> the working state, so the problem looks like a hang inside the CA0132 DSP
> that the driver neither detects nor recovers from.
>
>
> Hardware / software
> -------------------
> - Card:      Creative Labs CA0132 Sound Core3D [Sound Blaster AE-7/AE-9]
>              [1102:0010] (rev 01), Subsystem 1102:0081
> - PCI path:  00:1d.0 (Intel 600 Series Root Port #9) -> 06:00.0 Tundra Ts=
i381
>              PCIe-to-PCI bridge [10e3:8111] -> 07:00.0 (conventional PCI
>              endpoint). No ASMedia bridge in the path.
> - Board:     ASUS PRIME Z690-P WIFI D4 (BIOS 4003), 12th Gen Core
> - Kernel:    7.3.8-1-cachyos (CachyOS), PREEMPT_DYNAMIC
> - Firmware:  linux-firmware-other 1:20261019-1 (ctefx.bin, ctspeq.bin),
>              alsa-firmware 1.2.4-4 (ctefx-desktop.bin, ctefx-r3di.bin)
> - Userspace: PipeWire 1.6.12, WirePlumber 0.5.21
> - snd_hda_intel defaults (no module options set): power_save=3D0,
>   position_fix=3D-1. Driver log: "Disabling MSI", "Force to non-snoop mod=
e"
>   (CTHDA preset); card uses legacy IRQ 16. PCI runtime PM: control=3Don,
>   runtime_status=3Dactive.
>
> Probe log:
>   snd_hda_codec_ca0132 hdaudioC2D1: CA0132: picked fixup  for PCI SSID 11=
02:0081
>   snd_hda_codec_ca0132 hdaudioC2D1: autoconfig for Sound Blaster AE-7:
> line_outs=3D3 (0xb/0xf/0x10/0x0/0x0) type:line
>   snd_hda_codec_ca0132 hdaudioC2D1: ca0132 DSP downloaded and running
>
>
> Observations while silent
> -------------------------
> hw_params: MMAP_INTERLEAVED, S32_LE, 2 ch, 48000 Hz, period 1024, buffer =
32768
>
> /proc/asound/card2/pcm0p/sub0/status sampled once per second (excerpt, so=
und
> was already gone; the PCM had been opened at 03:26:17 and was never
> re-prepared in between):
>
>   time      state     hw_ptr      d_hw   appl_ptr    d_appl avail delay
>   03:41:08  RUNNING   42720766   48590   42722304    48128  31230  3602
>   03:41:09  RUNNING   42769283   48517   42770432    48128  31619  3213
>   03:41:10  RUNNING   42818126   48843   42819584    49152  31310  3522
>   03:41:11  RUNNING   42866994   48868   42868736    49152  31026  3806
>   03:41:12  RUNNING   42915673   48679   42916864    48128  31577  3255
>
> (d_hw =3D hw_ptr delta per ~1 s; ~48.5k frames/s throughout, no stalls, n=
o
> state changes over the whole 15-minute run.)
>
> - A capture from the sink monitor during the silence shows real program
>   material (RMS 471, peak 2993 on s16), so non-silent data is being writt=
en
>   into the PCM.
> - Mixer: Master 82 % [on], PCM 100 %, Front 91 % [on]; nothing muted.
> - /proc/asound/card2/codec#1 and "amixer -c2 contents", dumped while sile=
nt
>   and again after sound was restored by reopening the PCM: no differences
>   at all (diff is empty).
> - No kernel messages around the event.
>
>
> Recovery
> --------
> Reopening the PCM restores sound immediately. With PipeWire: switch the
> default sink to another device, wait until the AE-7 PCM goes
> SETUP -> closed (~5 s suspend timeout), switch back. Opening a new playba=
ck
> stream after the PCM had been closed also brings sound back.
>
>
> Steps to reproduce
> ------------------
> 1. Play audio continuously to the AE-7 analog line out (e.g. a video stre=
am
>    in Chrome through PipeWire).
> 2. After some minutes the output becomes silent while playback continues.
>
>
> alsa-info
> ---------
> https://alsa-project.org/db/?f=3D2f602fdd3d1838e0e3e3d4824b399f6320188250
> (taken in the working state; the codec and mixer sections match the
> attached silent-state dumps)
>
>
> Attachments
> -----------
> - ae7-codec1-silent.txt   -- /proc/asound/card2/codec#1 while silent
> - ae7-amixer-silent.txt   -- amixer -c2 contents while silent
> - ae7-hwptr-excerpt.log   -- per-second PCM status: stream start, silence=
,
>                              PCM reopen and recovery, plus a summary of t=
he
>                              full 16-minute run
>
> The same dumps taken after recovery are byte-identical and therefore not
> attached; the full per-second log is available on request.
>
> I'm happy to test patches or enable dynamic debug for snd_hda_codec_ca013=
2
> if that helps narrowing down what state the DSP ends up in.
>
> Thanks,
> Dave (bugreport was made by AI (claude))
