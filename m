Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796250535;
	b=QHCZ0mKBjzYVr91kKi/dFh88Zry7ICYf3r6DrRghOC+9CJop2L5Y6ICMPW8exMJGnzWI
	 Hmb7VhN1MaTiiKHwcmR7hGJyymhGEXpnVp42CU1oX3y8uLm1YesZ2kKKnXUHGDKKwBt3q
	 cSklau8RmNT7Ug+KqL0QZbr8G/pec0DWQ2db/4H7BIrFbYCa9guf1dQGrkzZI8Y4OWunp
	 zLsx+rF6akwQfmnedpB4LnVSqYnnZQFxdUqmsq2wArHyhMNG0navICLqbUix7JK0T3ylj
	 T+27CPj86/7kfoPB8ehyuFGnWHqbBwxZWscG8NCIXTL2AVYCCAUJpZJ1NL9tYp5i5ag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796250535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=6B5l8KlrLEaAcck3ZBkHkevqnCth0I8YZmNcG4yHHJ8=;
	b=2VFSr3FDmqgSV7ikw9PWSHScjaK14C4n2/NeRhgLU2tGeyGxUdcywBO/ZRGx8uV1tyUb
	 UzuQ+dDssfv3gIUBrBIIhl1e9orRS3xz60uDUpACrFumYwjqLVifTF3g71xfiFYbNWA1j
	 QBfYaeaiCJiaB/P0S//ayBjaJ5CLSgnjq8dzTzNSnfYzR2JeZjDqCndc6KTEG6HPZv9s7
	 v361+jCX2uVEK8Q/9UMjlsfJpBpXM1puvbfYc0xFqcaqXEja/m43zULaGBhu8wWAXiqB6
	 Gekxo7JduugdaKdrIjfqCOmf+3vAPbOxB7FujZiwEc3L5stOQI/hy01wzx/O8vwCRhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=ksj.org.uk;
	spf=none smtp.mailfrom=ksj.org.uk;
	dkim=pass header.d=ksj-org-uk.20260707.gappssmtp.com header.i=@ksj-org-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=VMN6mknO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB91E606A322
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 22:28:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB91E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ksj.org.uk
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=ksj.org.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ksj-org-uk.20260707.gappssmtp.com header.i=@ksj-org-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=VMN6mknO
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-4adf4431ca0so3766806fac.2
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 14:28:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796250533; cv=none;
        d=google.com; s=arc-20260327;
        b=e8nCsEknm7XHkzIMpH/Zkhy9PazGzOdDTM4YeS6JTrt5GIknhHOX0nts7jFPU9rpGL
         t9t5appcrgMrsDOTcxCjRQRuFX0o5rHrf/1CNv06I1ss5tGPuY5fWGImrgr1EB2DqWJM
         mJBgcqMzwxAWm4051BbRrcAYYJpInbc0uGo8K4xAdsUAJrnu3ibGwKNQ7srLwp+dIhf1
         3p8dU44+Z2Buz08jX2lQdmdH9A+6VkdXIJBoqhR+USovF8ZEmEXliWTpQqiT7DgCiGix
         /YIFNpL7pF1Xf7OVHNfmYoH29K3t98psJQVJixfHoTc0xWdvoQu7vyASuq5TzIHXxwE0
         9Dbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=6B5l8KlrLEaAcck3ZBkHkevqnCth0I8YZmNcG4yHHJ8=;
        fh=kpr3ikDI9t/iP00V5GxYhsBExhJhFddqJGY75LSRDmw=;
        b=Q6uFFLQx0v1oTxcHalWlsztgGMv/LexF7pLssj04f8VjeVXVXRSo4B0oxv1he4W33D
         OZPCgTHyIira+uxL57rcl5bbMiEFsNrQPSQfFg1Wl3mrqXpF+QulgxcQYPdWYwb0Blu0
         6hcsLEeXYiNCR++oDG1d8BVSdNXZb7PsZmVyNF97TPd7uItWLKhOmvYB8aLqGfMD0edV
         vS/ZsqKqkb9jryQvoxxr3gNlfn0n/rdCFIOfUG4VLN4K2SW4CZ5vT6dsBf0OJoClCZT7
         4OJUecO5qksU98Qvwewt8oVsJBOp9lUL4aHM850HvcV5m6FwBFqFeA86CfKgpH4UNOZ/
         4++Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ksj-org-uk.20260707.gappssmtp.com; s=20260707; t=1796250533; x=1796855333; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6B5l8KlrLEaAcck3ZBkHkevqnCth0I8YZmNcG4yHHJ8=;
        b=VMN6mknObOVIhfpIzuqlEtDgubaEOsu1GYrEo2TVlToaLYFACxDCxrdGOVKub/c5S7
         z4GdlDGpzJ8ta5k42zCVKCJ2AibhSAtbdZ+URzMiX7jySblJ2b0/4I3NwfJatggOKKSz
         1LiHbPIsGAchucHrd1DdQMKKP7OckPy+Hp4lEwixK4jjnJPDYYoaTOpgxOeG+pu2r+Vl
         Xe8RbMFpjMDpoctg1olGSlBmjqFb0BdTUUsVNT0ABym7ArkwAIMrYYJeY+cou28uKySl
         Y8BV8/2NTQSrpBM8Qzb9rSuUaN49n+cCbmPhYe31/IIR/2CK5fczOmg5ulwd4LmldOu4
         Nn4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796250533; x=1796855333;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6B5l8KlrLEaAcck3ZBkHkevqnCth0I8YZmNcG4yHHJ8=;
        b=RDwCh8AMEwSLUui40j9EsP+wuvpOJsaJqnYjYgJlIuPILMSdJXlE8qzsKM+J+3Zrwz
         rTLRCUYxk83SmLWTUm5U2TwZyLta8s6SAd+P1AR7ZbU77GdgAe0iHT/aXy3qHBrRbnJ/
         6epXoSGHhNr69xtYLCky9wwjdBuxJ7bssZmfxhZBhbMTRunvoYbe7s4mEIXjYtvmNplf
         t3h21gtjKuq3TVd5TRGwWFp7t5pE8/OBrPtm6F3YNOsa4m5b4dabwTL0HQoTcJBXO46/
         Rn8DfcVAwmVqco1AWmegGC/LKhqrOHrSntwVtiMWzbRkf8YzNEKdRoXTf8VaT1V9/TDB
         aC+g==
X-Gm-Message-State: APuU4Z/yjv8tySgGvYbbpj4H/Ye3d95it1E9t9LqYCVfDa5AOuWcYwSZ
	bL+mPMqrGqUAHM6ONeLJGs0pJ+TGamEBi3YMaGkf+h04gYKqNs7J8Va4o/6CgiaYp4tfYkK+tIT
	D31hoha6CsID1fPfK0EUwDsnSzYe5vp5AJeJo4Dbge7p4fLDc0ZPJrYvB+WY=
X-Gm-Gg: AZFdTZeQCoJE2wutfQnKoFAj2QkOnkc1fZ0241iLviUd3hwhp5tFyFXdcnNat1PTyab
	fyYZQIMySwu8fHgymE9uut7dOKWCJhpzB9oR0PwzF1Vf6fAF7QvaJKatpDdMRv3H1rHFu07chZ5
	mCBXBCSsJaQNqoXbmDJPtBd05Ay9c87RYf0M+rnTF+vidKyzs8jfQFaRfIIPA/vxLWsGvW5gDcJ
	jBDunpTbA/jNlcg1LjfizoMsrckCRhAV9QmP9mAIfiCzINex3zLOYMXbu3WH/C8HmwUNq5THa9E
	sMmBhIMLv9JwoG+GutzfA0i3HE1QjstK/iaDJt7XwLCWyj0/24K4uP5StEGNs9blEyxGuSTEuJG
	pwPvNzcmgsFSAkFCPKdEGQVKC9T9lKGQVvzg=
X-Received: by 2002:a05:6870:730c:b0:494:93de:9849 with SMTP id
 586e51a60fabf-4bc84f1dabcmr37198229fac.52.1796250533434; Wed, 02 Dec 2026
 14:28:53 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: John Brady <john@ksj.org.uk>
Date: Wed, 2 Dec 2026 22:28:41 +0000
X-Gm-Features: Aa3M54oGhHftxxynS4gUzVeRC8uKYAcj-_Uyo35jOpnePzDcukNKMTRUWgUardw
Message-ID: <CAJ_x3QQwqeXiAd+px3e8RvKOuPH--FO+v-ZE7tuQP-3eGxQ=Bg@mail.gmail.com>
Subject: [REGRESSION] ALSA: hda: crackle and "stream 7 dma error: 0x28" on
 Sunrise Point-LP (ThinkPa d X1 Yoga 3rd), 7.2 onwards
To: linux-sound@vger.kernel.org
Content-Type: multipart/mixed; boundary="000000000000f942cc0661ae2ace"

--000000000000f942cc0661ae2ace
Content-Type: text/plain; charset="UTF-8"

Hi,

Since the 7.2 series, speaker output on my ThinkPad X1 Yoga 3rd gen
crackles. On most affected kernels the log also floods with:

  snd_hda_intel 0000:00:1f.3: stream 7 dma error: 0x28
  snd_hdac_bus_handle_stream_irq: 434 callbacks suppressed

Hardware
  Machine:  LENOVO 20LES5P900, ThinkPad X1 Yoga 3rd
  BIOS:     N25ET72W (1.58), 10/07/2025 (also seen on 1.57)
  CPU:      Intel Core i7-8650U
  Audio:    Intel Sunrise Point-LP HD Audio [8086:9d71] (rev 21),
            subsystem [17aa:2259]
  Codec:    Realtek ALC285, vendor 0x10ec0285, subsystem 0x17aa2265
  Driver:   snd_hda_intel ("ALC285: picked fixup (pin match)")

Kernels tested
  Bad:
    7.3.6-arch1-2 (Arch "linux"), not tainted: crackle + dma errors
    7.3.6 and 7.2.x (Omarchy distro builds): dma errors; crackle
    7.2.3 (Arch "linux"): crackle, but no dma errors logged
  Good (no crackle):
    7.1.6 (CachyOS live USB, a distro build)
    6.18.49 (Arch "linux-lts")

I have not tested 7.2.0 or any vanilla build, and I have not bisected.

Reproducing
  Play any audio through the internal speakers. On 7.3.6, playing a few
  seconds of digital silence with pw-play is enough to log the errors.
  It also happens with aplay direct to ALSA, so it does not appear to be
  specific to PipeWire.

Tried on 7.2, no improvement
  - snd_hda_intel power_save=0
  - disabling runtime PM
  - snd_hda_intel position_fix=1
  - snd_hda_intel snoop=0
  - different sample formats and mixer levels

I can provide alsa-info output and a full dmesg, test patches, or try a
bisect if that would help.

#regzbot introduced: v7.1..v7.2

Thanks,
John

--000000000000f942cc0661ae2ace
Content-Type: application/gzip; name="alsa-info.txt.gz"
Content-Disposition: attachment; filename="alsa-info.txt.gz"
Content-Transfer-Encoding: base64
Content-ID: <f_mx6p5qpr0>
X-Attachment-Id: f_mx6p5qpr0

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
--000000000000f942cc0661ae2ace--
