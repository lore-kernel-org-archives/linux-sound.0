Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796242518;
	b=J858NkNk3zXr8P/Gj6whOEjkvlGhMwhvD2dLSc2rdw4ZxFp8Yq23A6bJhd4pzuHXNMrQ
	 7Fs6GeInFy8PkwiP5IyClJk6bzuRJBwW5k684Pe7hxjFKeK2JxcmZgdo2o7DuGZ7AZxFD
	 +FalI8YnnQrxK8QRy2Zo5Mm5NKFHOFzgF1BnoVur8pllATPPJEJedj/O+Ge6VDx5uU0ot
	 rSTn+Sr6LwWZma0iKcwdTmEH5ba0ByTlE9MiaJvAcye76gJucyxOXSO1ojHyzZnveIgGg
	 qXkq/JtgFDFeg4AqoOnHiI1Kr00UTdR8ayVeD0fD9EY2m0CON0V9m2L8zN+Et9JcBZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:X-Mailer:
	 MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=W0I7xEYlOdQYuZrNbltRm2xHU4Ue0+Y7du06iacg0TI=;
	b=U46msCTPr3Q3tM0E2Wf+yZ1+syIDGE5TTSIAY3LTwK/pSj1AJnv64JwtggA6jh9VREgP
	 n6c5WfoIs4QkiQD1CBowR5Ko19aUtYslSpZHhegZYNwuCZV86+11jUS1MTranuzWliByc
	 0YOKSST4tHr6YkWeSRyhBp48n7l5w2kIgC8YpMrrJHvBp/s2asCnx1OIdcaw+f6lb05hU
	 8yQkyEidt1N30jM5YXSuw/f+ini7hpv22PjDttRpzYCk7YypiDBEwnU5uUG3As19qzTd7
	 6fhij4KeskWNhUg7TN57jif7dAIoaTRqS7YBpFXcskW4xRQncUc17nZ+KDe9erxuEng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TPJBwUli;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EEBB606A32D
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 20:15:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EEBB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TPJBwUli
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-675617e81f9so15757757d50.3
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 12:15:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796242518; cv=none;
        d=google.com; s=arc-20260327;
        b=bQVkaDHmwu58rIwDcBG2ESS5bKGfHbINXydo07DeqajQANx4WQck6uV02S65yuAAX3
         3lPquu2ffTrpb/Rg29qzXDPaq5JLkkTaO+k0sWGTDH+RJCrCHV9I+cGMZO7ZudU+8Wfl
         bvliP6z8QoCPxJ+viIPC0QbSBu1V8EqnpqEfW0Gt89Sz1QLDZ1HvKJqDw1gbWQDMUOnp
         UyyJCgTpI+FwLe7gbmLXeal8saQl+CVFlhAXjbReoPNDQYgnwqVgiKHDfDgCRtK5KzPV
         sTF9WZrH6Gb4EAB8UA2NsUlgul1zvb9BdIsODaVZM4mfJttP98pUVcmHoVRXBqgAi+9E
         T3ow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=W0I7xEYlOdQYuZrNbltRm2xHU4Ue0+Y7du06iacg0TI=;
        fh=19Akz65t5ptRkyug5BwWDBMK5sSsoxD0Ah3S1gvzmL0=;
        b=Ph90Nmsiue2cjdKEQq0V16wu415cDAS59M/PLRW8fIDX46tIjuKe21X8M+24rTBTRe
         mKjb8ecOYvLby2t+/xbN5BKRb1RKgNc2dEhoA8LvIYc6iS7XQeuLpJlhNniYt8mYWVAk
         2nvl/3SYssf1aoQ0g8ApEMASUXhq9NOzx8UMWsfjguHYxSpNLUUZWYZpAAovejF7xyi2
         Q5FONXEFIZqn3sx6lORR6TJv7yXnfuHgqR8/EsmD5xA6oGuw3g0EUoey6mA46dLdYYxT
         hN5ZiROwVVCnAvqrfusVCSMSZRQ6XDCvX4mwQHfPjAOXoPVlYPlRf3XgAKAXBonAbOaK
         VqeQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796242518; x=1796847318; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W0I7xEYlOdQYuZrNbltRm2xHU4Ue0+Y7du06iacg0TI=;
        b=TPJBwUli7Nc4c+P4pz1nTipJihFbw8wyPDG0ES2tjz2AR91eWr+c2COAcO75TL4F0b
         oo4yHAGH8Ssm+yLsdZH1T8ww+hqPZ0VuQCaQCPga6P2PoZXpdVEk2SefRRMTUEuDRlrC
         dbE/vDesLtV6aq+FoHtmcDWuNNoLxGCTGG5dpKbMUvafPb9ou2jNItYiT1Ptv35D3Xrx
         5dtU+eEI7CSeo34ozUtYoSWeLi0uyddfVTz1PagcuAMMD1JeB6kBOW7jGh0Kzi+8oNOO
         6t5jXlRR+0mSm2fUfOHNFao7xTahX5SiLHTjuwonwq2R/0YeG1Ia9Ekx4GZJeU3tDEuF
         pIFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796242518; x=1796847318;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=W0I7xEYlOdQYuZrNbltRm2xHU4Ue0+Y7du06iacg0TI=;
        b=S+YJkjPh18fEdBiUWiwtWoWv87zJWZjJfb1gLnSB+QPIaKyjGzCLCq4XvnAX9o39MB
         WWVAQzjM21grbaOwZC8DeZRowUBxkFeFqoOsI4f0L5hdpU931yOAGs/DHy03OxsAqfqx
         cepe2IyeUYeuY4J4lX6IStA7yOCzdRl7nyW6/6ITftVt/iifmWj9u2g1bF10hSi7byr0
         EKJsRlSViOPJlPqmmEOsWKy6u5vuqr6PG6FzNEKel1X5yhj9KhSpHB9RqIb+Er3z2ysU
         7jGx4NIm9Vpgzuzbdc0mQkvbzZeKKHIPeMNNQpLBXZvEWQBOF83Ftuv1EhpL4YkhWvHz
         9ojw==
X-Gm-Message-State: APuU4Z8S6Y6+t607nCY5KAsfuzAGfamE3qwtua1TimxnMXi05pE1lKyy
	zCYeqCzkiYqWZMhHR+P+8Bf3fUl8E4timl3KwDwJVKPPtEa1qVzrFgMIdVOvzjIW7bL8pf4EWcT
	imeoWUQl0Ti90lH/hMCDm2j9/IU7EIXM=
X-Gm-Gg: AZFdTZdonAMqyWzLogrTbymVllt4x5U4fd63mM9aO0gTX9hLDWk+Fi6w4NHFfcA7cbj
	wEdLgVvkmUuhbgxyZPMKHJYfPs5JxcHjfbZouu35eHuWzWwusrJWk6cW4r9O42flIuEuXyIvsoU
	5Ci0+ql7+7gZEAQkDndFD+mdHahARHZ8naHBF992LG9HQNs6IPzfgGYOSgbX+iJV+gG6HtOPLEl
	qPGMT8XcfXoZnPEX+WAswMmYBlLJ0ht14zk9uN4dPOx8kn5F5E7z8Wg9U575xRNtpipl8Cv6el4
	2xDO7uoIp7+Gy41DA8EyDfDoBvKasPgHeAUs6J9ZhvlNFuXdf+Ru7ygRi/jkkEwEZJhzV8STRr2
	d8TV+DfrEldlvAPZykbClv8vs/e3O7l2azNPK
X-Received: by 2002:a05:690c:dc6:b0:8b4:c1ef:9666 with SMTP id
 00721157ae682-8b520515e74mr192187997b3.56.1796242517501; Wed, 02 Dec 2026
 12:15:17 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 14:15:17 -0600
From: =?UTF-8?B?6Zmz44OB44Kn44Oz?= <a18165943161@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 2 Dec 2026 14:15:17 -0600
X-Gm-Features: Aa3M54oZPdkcaxO1KQACl-gwH44cTKZe4TuL_2hegi4vdWit1NWCcRMX9Wq7h-U
Message-ID: <CA+gYdc1s0cfwMe2an5T9-LFHe99v+uGhQw=+ELYk95NvXA2+rQ@mail.gmail.com>
Subject: [PATCH v2 0/5] ASoC: amd: yc: do not bind the ACP when no DMIC is wired
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Mario Limonciello <superm1@kernel.org>, MuXian Chen <a18165943161@gmail.com>
Content-Type: text/plain; charset="UTF-8"

The ACP6x function is present on every Yellow Carp platform, including
boards where nothing is wired behind it: no DMIC array, no I2S codec and
no SoundWire peripheral.  Firmware does not say so.  The ACPI node
carries no consumer description, and the _WOV method on some boards is a
template that unconditionally returns 1, so the driver cannot tell
"present" from "used".

Binding the function on such a board has no upside and a real cost: the
probe path runs acp6x_init() and the runtime suspend path then gates the
audio clock (ACP_CLKMUX_SEL = 0) in acp6x_deinit().  The block shares
that clock domain with the HDA controller on the same PCI segment, and
HDA can end up with

  snd_hda_intel 0000:06:00.6: CORB reset timeout#2, CORBRP = 65535

sometimes without recovering.  This is the regression analysed in
https://gitlab.freedesktop.org/drm/amd/-/work_items/5529, which contains
the amd-s2idle reports for df4148a5a3cf with and without the commit on
this exact platform.

This series makes the existing board list -- already maintained for the
machine driver -- the signal for "a consumer is wired", and declines the
device when neither the list nor the AcpDmicConnected property says so.
Nothing is enabled, mapped or initialized and no register in the shared
clock domain is written; the PCI core suspends the function after the
failed probe.  Boards in the list behave exactly as before.

Patch 1 is an independent use-after-free fix in the teardown path and
can be applied on its own.

Patches 2 and 3 are refactoring only.  Patch 4 makes the probe decline
unlisted boards.  Patch 5 adds a read-only module parameter for boards
the list gets wrong; it can be dropped if it is not wanted.

Tested on a MECHREVO JIAOLONG (rev 0x62), which has no DMIC consumer:
two s2idle cycles, no CORB errors, onboard HDA and playback unaffected.

Changes in v2:
 - reposted with proper threading: v1 reached the list as six separate
   messages because the submission path assigned a new Message-ID to the
   cover letter, so the patches could not reference it
 - patch 4: restored a blank line before the teardown comment


MuXian Chen (5):
  ASoC: amd: yc: stop the shared IRQ before tearing down platform
    devices
  ASoC: amd: yc: share the ACP6x DMIC board list
  ASoC: amd: yc: ask the firmware once about the ACP DMIC path
  ASoC: amd: yc: refuse the ACP function when no DMIC is wired
  ASoC: amd: yc: allow forcing the ACP DMIC decision

 sound/soc/amd/yc/Makefile       |   2 +-
 sound/soc/amd/yc/acp6x-mach.c   | 958 +-------------------------------
 sound/soc/amd/yc/acp6x-quirks.c | 842 ++++++++++++++++++++++++++++
 sound/soc/amd/yc/acp6x.h        |   1 +
 sound/soc/amd/yc/pci-acp6x.c    |  29 +
 5 files changed, 883 insertions(+), 949 deletions(-)
 create mode 100644 sound/soc/amd/yc/acp6x-quirks.c

-- 
2.56.1
