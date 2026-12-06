Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584388;
	b=I+5KayAC003cGq9wouIUtKuunxWPfZD+b3YmMdNYdDWsTW/FOiq/gGAEsq4tcib/FWaG
	 4Dks9zJwqoLkFPWEYa8KWtQ5VYfty/mv7kqUyUlgWsLCyYW1YVZ9QjAvdO2wQUa8aVKL+
	 x3uk8NnknP8ZvtQtA3txa8bfFgVeKyg+mmnOAkxM1nQh+DszHrV9/4mq5xvY4eNHl51cE
	 OIyhHd2piO6j7AhGLxjSmtcZChic8VzP9Qbmg3zQftno8unfwnG7KbDjc7wWggDVGc96o
	 X3rrEhSKlohq5XBH+uVIHtYn76W03YWOD3A8bf0CxqNqwEIqrMevDj0Q9df/nDmrIYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FOK9R4vUE5dHS/oxpuZ8Z0XKzWF+5330TiM7E8ETy04=;
	b=N/LBdqmfdKluALcwFyssxfhY4MhWeMk8MrvSxN7ef33zyaUO4nhkvT1OTCQ9oN9CM5nB
	 qaXe2xDVpMhYoEIK16O7QVlcdQXrY4BOnLW71sJT7hjQoWIDI7z3Y20frYwwsTtIocIXI
	 k5h1nqluD4PEO/5KdBl/XE9fEHDX5ZVPz1vQBXkUI9P38Mfb/o35MXOyTlvQJKlzB8AEb
	 aVZ4d9hcZIDtYBVYmrPfLDAiLmpjBVXeO8hf+gDw7FauTJWfsMZJgoWf7bnzayuJCEe/A
	 zaqXZ39+H+YUO7bHiSG6QXWzMitR5QVNhXZzgnRa5t4c/+NcpgkuaqqDuz/i8pyJioA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NrcYQfZa;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61F78606A321
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 19:13:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61F78606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NrcYQfZa
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-85ac281604dso1526381a34.0
        for <linux-sound@vger.kernel.org>; Sun, 06 Dec 2026 11:13:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796584387; x=1797189187; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FOK9R4vUE5dHS/oxpuZ8Z0XKzWF+5330TiM7E8ETy04=;
        b=NrcYQfZalIzi2+zWz3dFkd6/KNzSCq5nVkgbXmdWLV2Xt8RjsfaA9RhWciVTzTekjY
         06rfAfQhjPb7Os8t9hzJSs7wHV1SjVRpyIMYARri1sWapiP9tCDjVbR0GXzubUmEggab
         U4mzICuLx2DGtIiWuL+6vDZaVpQCKNPTFDtNpk5nRh/wnSxUrViPc3fzDw41wJ0e+Ftt
         8iEhb+15gRGS1Chz5HK7N6P1R0mrhA7a9xSOy3laSgSQC0Y39WcRuQWA47vli93oiUZO
         TIvDE7TMIsLi8kzONhkrEQ0BPdhufSZSu6wMwS4cz89cJTXpZXwirLuYfPIb6eS10yiT
         0n2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796584387; x=1797189187;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FOK9R4vUE5dHS/oxpuZ8Z0XKzWF+5330TiM7E8ETy04=;
        b=2cUJasaojcBmhQwef0lB6H6VXwDRAL/JAqI3qXtQ6iTm7nNQpjZDZ8HA2c5z8qNFn8
         H9is3ZIrqKusiJyLKOz86YstbRlOLy79Qb3I8qEc4bU3Vk5Q/ufVap1EiA6JUeW3zJvM
         WkxPdpYrUAWQ686TzYPOB0Bn/nqMJ+YfODC7o6oz7xHtILRaR6/NgHakFL7YaxCEtLob
         bVWh4KvYadz0YOrNxAfJIna11rExXJC/nrEY4O4+EVl7LEq1yL2+7iO5VMrDoWuB/HMc
         hcdr6pvD4bXX2yZJLU2olJ38SQD9QIT2PsKi/bzVYuhyVglZjG7xBVKdWPSWV2zVgD72
         LI6A==
X-Forwarded-Encrypted: i=1; AL+hErE7Tm3p7f4or4hUp2SEVmwtBy22DjiITqRtEiNqNoKo0vNi82TrVDkQsd6WpUKGXqMlCohKUcOiapMgHA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8Dw1mb69qzcZzipDZFnUe7NHFRyE+fhI6KYOjGr7tydzrPV+9g
	muoXn8s5u0XHDYMkb/rJy8blVP9mBNUNDX9+yr1mWA6MpFVqiICjPTop
X-Gm-Gg: AZFdTZe/McDD9hBWVdHbdGxU7k0x5D/p87TuhBdtnYtYytPdS9vlivf4UcNoWcqg32u
	Bf+OueOIVbn6BRS8Eo6D1j3jCxzsX5+LZoKMTXczGe05uQs31ahby/HxBoHjRRW/RZqF5r7MlpC
	OMUygoQNexLKLXXwaR0dashkDuByHmzxaHmRmGacoMDA52wRthUPii8ZQvkzWQgLsk808plQK4p
	gQS1XXK+M+xgcvlQ6xSR0/hYbLOsfOf1XLZ0wWxn/A/oPZ3RHJoGe+qjqIh7s2XZpk6xyVBubNc
	WG40DGjhz0dT9nYkoSyLVLYhBjWMIWrNu/BsUvOMFvEtvPAmIPipyJ7TDbEw/mPuDzFt8clitfU
	N+ONW2XLLUTF2SjVcDnHhkZ1QbJrvjTMoYEh1Ydfzr32esWckict3D3lFYYGtoNjJFa8pZMWOJO
	htl/yhBNGm2Pm8lEFIcoX3aOCkUDLz+EDEL5TUO4P/+CAElNWkd2d819LGwP+g77sGh/0ffleMf
	sXb/s/jghK7rfIFVMGkVjWdmAFcLcXqCiP0vlb1u9yNEP4GtpHlSNZB2SntwHj5LP92Lf36yeor
	TxwY5hmLRJLzid/HreNKeOrsvUYzD01oluXg7+h4QtWUHw==
X-Received: by 2002:a05:6830:640c:b0:824:e29:e00e with SMTP id 46e09a7af769-863f89bfa34mr8545591a34.20.1796584387180;
        Sun, 06 Dec 2026 11:13:07 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8312cdbsm8638151a34.15.2026.12.06.11.13.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 11:13:05 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Christian Ruppert <arc@gmx.li>
Cc: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: Re: [PATCH v3 00/21] ALSA: usb-audio: Audient driver and iD14 MkI support
Date: Sun,  6 Dec 2026 13:12:48 -0600
Message-ID: <20261206191248.3615867-1-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206164605.3509988-1-mrwillporter@gmail.com>
References: <20261206164605.3509988-1-mrwillporter@gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Christian,

sashiko-bot reviewed 11 of the v3 patches. About half of its points
are about commit messages and Fixes tags; five share one missing
resume callback. Below is what I'd change for a v4, and some
questions for you.

My patches:

1. Patch 16: the comment on res says "0 = 1", but with 0 the control
   shows the raw device value, and with 1 it counts from 0. I'd change
   the comment to "0 = raw value".

2. Patch 19: the commit message says that the driver reads each
   crosspoint at probe, and names a force-set flag. Both are left over
   from before the cache rework. I'd correct them.

3. Resume (patches 12, 14, 15, 19 and 21): the driver sets no resume
   callback. After a reset-resume that keeps the card, the write-only
   controls are not written again, and a put of the cached value on a
   mixer crosspoint sends nothing. Patch 21 also drops the restore
   that the generic FU 12 control did on resume.

   On my iD14 MkI this does not show: on bus power a suspend
   re-enumerates it, and on mains power it keeps its state across a
   reset-resume. But a host can also reset-resume a device that lost
   power. I'd add a patch 22, a resume callback for cached controls:
   - readable channels (the mixer): clear the cache, so that the next
     get reads the device and the next put compares against it;
   - FU 12 on the iD14 MkI: send the cached value again, as the
     generic control did, so its behaviour on resume stays as before;
   - other write-only channels: unchanged; their puts always transfer,
     so a restore from user space repairs them.
   It takes a lock of its own, shared with our get and put, because a
   generic put holds mixer->lock while it resumes the device. A
   transfer error does not fail the resume.

   Apart from FU 12, this follows the vendor: in USB captures of a
   resume, its Windows driver writes no mixer or control state, and
   its application writes that state when it starts. On the EVO4 only
   the mixer is cached, so there the callback only clears the cache and
   sends nothing.

   The cost: after a reset-resume in which the device lost power, the
   mixer shows the device's power-on values, and the other write-only
   controls show the last values sent but are not written again. Only
   user space can write the user's values back, and the usual udev
   rules run alsactl restore only when a card is added. An
   alternative for the mixer is to read each cached channel on resume
   and write it only where the device differs from the cache. Would you
   prefer that, or the simpler version?

   I tested it on the iD14 MkI across a system suspend on mains power
   (card kept): the driver sent the four FU 12 channels again without
   an error, and the mixer reads went to the device. An earlier version
   that sent every write-only channel also passed on bus power, on a
   port where the host does a reset-resume (USB reset, card kept). The
   device kept its state across that reset, so I could not test a
   resume after a real power loss, and I could not test a runtime
   resume.

Your patches:

4. Patch 10: the boolean get now returns 0 for the channels that the
   device does not have. On the EVO4 this changes Mic Playback Switch
   channels 2 and 3 from on (unmuted) to off (muted). Is that what you
   want? If not, I'd read those channels as a device value of 0,
   which gives the old result.

5. Patch 14: the bot sees a race between the get, which sets a cache
   bit, and the UAC2 status interrupt, which clears it without
   mixer->lock. The iD14 MkI control interface has no interrupt
   endpoint. Does the EVO4 send status interrupts? If not, I'd leave
   it as it is.

6. Fixes tags: it suggests one on patch 3 (the access flags move out
   of the info callback, which also fixes a snd_BUG_ON) and on patch 8
   (the length check). I'd add

	Fixes: 025877a3833d ("Add Audient EVO4 mixer quirks")

   to both. Patch 8 comes after the rename, so a backport would need
   adapting. It also asks for more detail in the messages of patches
   3, 4, 5 and 14. Would you like to change any of those?

I'll wait a few days for other comments before I send v4.

Thanks,
Will
