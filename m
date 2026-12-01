Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796145243;
	b=ljSWNwpZuCS9MSYG2gewViw9xsDAbsUbBudzFl4DlP3Zn9x3FRQRbjjIyZWqHzs2fhzc
	 RmKWFi9MZwfa6KBYLUi19Fsomzql/ms+mkl0TkVL2gO4aytaHXhkF4bYnReK/EOJY/Vn4
	 z1MYjCthkEdlOwZNXaftN7r1Qf71BJvOnP46PokqiaT7aNqy3RtMLrFHmBcGI31ha3w0W
	 0Z+darjyfhdBDuidtZKU3W3ZjsyEU/H9OIRHts8VWTXfjheed9dz66CxY18Q4lJoB5ZuQ
	 u19MeF7ui1VWYzUAIRXcdYpSoPNWyKGzc+1ZUI2FgztGkkqVDhyB5Y8Ree4Ld2/VWAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=gxIFnQk0fQUru0xksA6H6QhbLRGyKL6JRa3cTK8LXEs=;
	b=WuFDLXiRww8D66abbxBz6N/h+sNWPCC6f8Tf2e6s1eQEL0TB/taSOGq9BM/21fRF1rpF
	 bRzpnf78Ca2DSuri54cgF2B4RjwojNRwZhaTgqDaofzzwGb0UwW/vbAmYpkGSyKnskYwN
	 lBv6EpA4fnDBQ706C/3UHlzLdYTMk000Eu9dJ+cltsvrExp9UseqG208klErviHdYIZFm
	 iHK1ggct7VMVQi+1lAq5LvrdNf2lFnO8V5IUOipIT3iZrqJvRdrJtWiO5yM0aKzQpzWnw
	 mHArLFn9lTDGOB56rENC742rZ8wQ13y69xT0VljTDoqxWC/qdP+pH6SX97gqiZtbEcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OmS2Efy9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E70A1606A31A
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 17:14:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E70A1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OmS2Efy9
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f0426a65e0so68086915ad.3
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 09:14:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796145242; cv=none;
        d=google.com; s=arc-20260327;
        b=S4UVcadPACAchJ8pVj1gSp/MEEZ3geGlhF7LnTgQV6WZ6sqZHiXW3bhXbOFGEjrVCj
         cFehj4nukEINiI5YSactlir0K0M28sDwrcsFTHr96mohnEGshMzL8QzXJHoqL/8zbe4p
         Mri03qBeGNXB9FMVYHICw9e3hxYDHSkolZDP0/42aYFfR78kCGYrGO9lCrc6DtQSAOtA
         yUDHNkTAtMR1me+J4rRYBuwI6MlILTiiyIiJ4lwTGzzgEnWQifWhO4DzRgwUqkr0YPS9
         dmRWWtvHGb+VfWUKAjOPEgLpGxjOXClK3eZH2LuwaV2V8rME5PUNKhB9Gck8OCK0IXFo
         Kdvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=gxIFnQk0fQUru0xksA6H6QhbLRGyKL6JRa3cTK8LXEs=;
        fh=Xf+V9ooaoOuVBv0WMyZPlyb60/+oo9q/Kna38vhmShs=;
        b=QKQsR80vd5GMtMrmccNs2Gxt1DvlwL+fFWo4RiR+8F5DESbeEnV5fZA4L0MZFeAFvU
         xQKHof0Am6PkeL5w7th5g4gQPLr5fiRzWJpXuKEc8ZoJgYmYHh+0dBuYK+3thpR1PsvT
         2hdf86/20w4opPbXFiEM+pC49k5lCcIf+6EACt3tp2GQQ6dSqFCWB22NffezATfvgQmb
         GfmwOSX0PFZfKdkB0R/zJjmi0VFoed9/5F4XQ7v6CiE02uKBwFafibVeFjZ9oSHs4p6o
         aH3MtMsv/OfcD/tIkcP9OlnXMrjt5428Q9oIAIB5K70DHnxe4GDQFVUPAcRpAVwXs5Hn
         QKhg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796145242; x=1796750042; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gxIFnQk0fQUru0xksA6H6QhbLRGyKL6JRa3cTK8LXEs=;
        b=OmS2Efy9k/PNTnNTY8Lq55KFPng+SAw6+BIzL4k3v4CE2BgvzIPlSkK22w558VzeKC
         PsuRUZ6u2gSk6BNhmyK78xKANnEOnAnBIc+hTdif9PbUZ5fcv0TC+0rRoFt0qUxAzinH
         8CYh723/Wh5XIt5X3gQsg+kvipRNquMyTMhDxE1IGyUyn2+tL11FnExklQKWLuznMLNZ
         lFFGc+uQurSnOHsYQXKePYVHTmnQDqdN9QTDV94BOhH17su3BgSW/SaA3ddZ9el8nUny
         o81/Oxn9DBPQi4QaeGx7jbLlyhrrUCKTfkDJWW3EaFs7k+MKOSMEyF7LHVQYZLSSjyN6
         4e9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145242; x=1796750042;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gxIFnQk0fQUru0xksA6H6QhbLRGyKL6JRa3cTK8LXEs=;
        b=MfzeUsZd0GXMRt9rogLxQT0Z3/lQdW0nHe7tXzF7QWXYkvk8XVl5oI/tfjuPiDFlIR
         d6VXxU9g97ndiznhxR9Mqrigbv/Etb2/14iF54qEsIUBHPY9Lk3R5UKtZJHyjCmy1MV5
         9zzWzBbcZr8phmckbOw2424MwXE5Y5XTPW3R4dHX8Bdojat94oqlh6zazVW19Mwf1tk1
         jE7+9KO6RNdj6gIVuDpZCxcWmkpFggNiq+Wsk/4Mnyb7XQwjZQ73d7TJIrEidyp+t/4a
         6W4EXwMX6tjO88zqcxHrMVYO1E8f9Oeb767TGqsfT64rYqJybfOJzOasLBPZ1fwLPbvd
         B9TA==
X-Forwarded-Encrypted: i=1; AL+hErFT7RFWAtBulFafipHUPeu/nMicKs9imQVhtiAqGDIYoCuUKUqp0toF48nt/pPSW4EmHk8jPCcyi48PyA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9Gzr0D9w0A2z/UGp4z7LQsrtV+G20k42Kmx1P1c7VVcFnYhM0N
	1P85Lc1qWGN90/+jvXcnJkSWbAdcvortLs2vLj8liQvxovsQua//iIVYZW80rOUIjVd0BKIWqR+
	06Lubvk1gxGKP8IUyNlqVIjQJ18kerZMtzCcF
X-Gm-Gg: AZFdTZfj8/sbI3zKPcHDpjSQLzQO2tWeUZfE6umpQL0kq7mMInj6pVb4L5KdwVDN1K5
	iH18KtNRVInm41+3Cl381zxONeXF1EYxSK+klY/DQOcLnG95smS9IhmucVeuYkJoOTNLfWoNn/l
	EajadwsdyB0Zlgj8dYMQn44dlGAmOdoLL5kATE3z0r0sZy/ntF5O8eSbxdXPTefSr/u0Gp8rEDQ
	ZMZCNHQMtpnCsO5+ya/Gb+C64oHXmy77oWzfek/flggTgQFDKGP2ImFvVoIijOXyXX72rNU2d/b
	uNR/1EyQ/f/WpVctjtLrvLIkaBtnMEiFZwrRUFW0PIX6nCO6YIS5ti1r7hwCKwU5DR1bi9WEhNX
	zPk+1crpREZh36RUSv4EaXBqRCEFS/np99j1SxYilWwoZBjvbI54coEx3eXCurfwETrRP8hel1M
	BB5Zmj//JAHU6d
X-Received: by 2002:a17:903:26cd:b0:2f1:5c05:f967 with SMTP id
 d9443c01a7336-2f15c05fb7fmr41781115ad.54.1796145241968; Tue, 01 Dec 2026
 09:14:01 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CACKiatc1Bj2et4kcXDJiYx28XXxoo6iHPc9nYt3GhTCxUmdnsA@mail.gmail.com>
 <20261125203211.76029bf0.michal.pecio@gmail.com> <CACKiateKEggvx60zugZt_C1ejcLv55OiL6Hyv=DkF72370FU1Q@mail.gmail.com>
 <20261128064331.7324a947.michal.pecio@gmail.com> <CACKiatfenfh_7hOHjuAaY0DptHG2JMjQ0r8Zo6E0bfawFpXXxw@mail.gmail.com>
 <87mrqpz4bu.wl-tiwai@suse.de> <20261201133002.3ca8e13a.michal.pecio@gmail.com>
 <87fqwhyx2x.wl-tiwai@suse.de>
In-Reply-To: <87fqwhyx2x.wl-tiwai@suse.de>
From: Flavio Giacchetti <flv.giacchetti@gmail.com>
Date: Tue, 1 Dec 2026 18:13:50 +0100
X-Gm-Features: Aa3M54qUuHLWfecpv19PkmTvfbei_ZQUhkJwv_1UT0_1MTjvrMcMSlrc4Ka83T8
Message-ID: <CACKiatd54XMRgCC0aXZag4XAZUHHvZhFLfbdEob5DyAk-+=JHw@mail.gmail.com>
Subject: Re: [REGRESSION] Creative Sound Blaster X3 (041e:3264) fails USB
 audio probe on Fedora 7.3.4
To: tiwai@suse.de
Cc: michal.pecio@gmail.com, linux-usb@vger.kernel.org, 
	linux-sound@vger.kernel.org, regressions@lists.linux.dev, 
	regressions@leemhuis.info, oneukum@suse.com, perex@perex.cz
Content-Type: text/plain; charset="UTF-8"

Hi Takashi, Michal, Thorsten,

I ran the upstream tests I promised, using the physical X3 in QEMU USB
passthrough on the same Intel xHCI host. I tested 7.3.3, 7.3.4 and
7.4-rc5 in the guest. The host was still running Fedora 7.3.6.

The X3 kept the same USB ID (041e:3264) and enumerated at 480 Mb/s,
but presented configuration descriptors with two different total
lengths. With the 1245-byte descriptor, all three guest kernels
registered the card without quirks. With the 893-byte descriptor,
enumeration alone succeeded, but stock 7.3.3 and 7.4-rc5 both failed
during the ALSA probe. I did not capture a descriptor-matched 893-byte
run on 7.3.4 in this tracing series.

In both failed probes, SET_CUR for the sample frequency on clock
source 0x21 succeeded, and the following GET_CUR returned -EPROTO in
the guest. On 7.4-rc5 I saw -EPROTO on that same transfer in the
physical host's usbmon trace. The host's "Event dma ... not part of TD"
warning appeared later, when the device disconnected again under a
new USB address.

I then tested the 893-byte configuration on 7.4-rc5 with
skip_iface_setup alone and with skip_clock_selector added. Both
allowed ALSA to register the card. Starting stereo S32_LE playback
at 48 kHz still disconnected it in both runs. The physical bus
completed SET_INTERFACE for interface 4, altsetting 3, then the
next control request completed with -ESHUTDOWN. I still haven't
tested the 16-bit altsetting in this state.

So I don't have a good/bad pair for bisection. The VM reproduces the
failure with both 7.3.3 and 7.4-rc5, and the quirks only get past the
probe in the failing configuration. I would hold off on submitting
them as a regression fix. I also don't know yet what causes the X3
to switch between the two descriptor sets.

I have sanitized guest and host traces for both failure points. I can
send the relevant excerpts or collect a targeted trace if there is
something specific you'd like me to check.

Thanks,
Flavio



On Tue, 01 Dec 2026 14:00:54 +0100, Takashi Iwai <tiwai@suse.de> wrote:
> On Tue, 01 Dec 2026 13:30:02 +0100,
> Michal Pecio wrote:
> >
> > On Tue, 01 Dec 2026 11:24:21 +0100, Takashi Iwai wrote:
> > > On Sat, 28 Nov 2026 13:37:17 +0100,
> > > Flavio Giacchetti wrote:
> > > >
> > > > Hi Michal,
> > > >
> > > > I checked the historical kernel logs for both questions. The same X3
> > > > (041e:3264, bcdDevice 10.90) came up at 480 Mb/s with cdc_acm bound to
> > > > interface 1 on these Fedora kernels:
> > > >
> > > >   7.2.15-200.fc44: 4 boots
> > > >   7.3.3-200.fc44: 10 boots
> > > >   7.3.3-300.fc45: 6 boots
> > > >
> > > > I found no disconnect or re-enumeration of the X3 in those boot logs,
> > > > and no sample-rate or mixer timeouts of the kind seen on 7.3.4. There
> > > > was one later 7.3.3-300.fc45 boot at 12 Mb/s, which I excluded from the
> > > > high-speed comparison. I have not yet reproduced the failure on an
> > > > upstream build or identified the first bad commit.
> > > >
> > > > In the meantime, would you and the ALSA maintainers consider a quirk in
> > > > snd-usb-audio limited to 041e:3264? The setting I have been using is:
> > > >
> > > >   options snd_usb_audio
> > > > quirk_flags=041e:3264:skip_clock_selector|skip_iface_setup;
> > >
> > > If that improves the situation, then why not.
> >
> > Because it was apparently never necessary, until an unknown and most
> > likely unrelated change caused some problems nobody understands.
> > Unless 22247f502468 is somehow responsible, this bug is practically
> > guranteed not to be a your problem:
> >
> > git log --oneline v7.3.3..v7.3.4 sound/usb/
> > 2a66353afb99 ALSA: ua101: Bound packet copies by the PCM buffer size
> > 22247f502468 ALSA: usb-audio: Bound packet copies by the PCM buffer size
> > 43baee8a998b ALSA: line6: Handle period elapsed calls outside the locks
> > b732d57875d8 ALSA: usb-audio: Skip sample-rate read-back on PreSonus AudioBox USB
> > 60a352da1064 ALSA: usb-audio: Fix missing sample-rate control for PreSonus AudioBox USB
> > 658109ba3930 ALSA: usb-audio: Add mic resolution quirk for Logitech Webcam C200
>
> Aha, I thought Flavio's suggestion was something that isn't directly
> related with the regression but an improvement in general for that
> device, but if it's about the recent regression, it's a different
> story, of course.
>
>
> Takashi
