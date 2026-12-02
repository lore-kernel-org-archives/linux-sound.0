Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796242240;
	b=pBDcR2m16Ig9jOHA70RLYeAgvyy2jWopgEWqVoxa/tiQkwZVYoUy3idRj0QfFE7qMd8s
	 t9/e2SKjYZCCTPA3AcWVCPS7RPiXpQlfjDlyln3ptHlI4reSk595iBKSwdyHU5q5aH1mr
	 /9LQrdIIKvQ/P7ik8go0OmaO0l/SrUORyjWRJjcEx964Zg6fdI921UfYzswMKVYHNutfA
	 CXN9lc6M6PMSmaS3m/zh7rw/CyDXff6Wh7Vm4Yoj4HXtoFgsdK0Pao/PnoqBiZO2f5Zir
	 Op0cPt8AERE0fV9q5bxvt35WjWp6xIV620HdyGm9V4jeI6qLu6/PvaZKmzBETjGZmLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:X-Mailer:
	 MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=fGe65b/XPxinD+J4NVh4AGBNSeEHhJB7hAX+F1uvM78=;
	b=utyWiCOc1I2O3VYcAWmA+EXkgqjuPtYQecMd+VbdnoJcSUpfJR+YbeKEtSgnc1LDsnxE
	 pj51/gEpfxxZTMCxt8wDGOBHLa8HbAf/vObU++tOzKFno48sygJnUd/rKE2X+GVG8g/ns
	 D7Fbur236jNXbFbN8OnI3GpG+QXn4IkiYyO8xXMImgVmmbPunapyfQFlwPs1OIK0rVNXd
	 EH5PutQJmbg+bvLCvmVnMAzetG4pqP+PYyuNdx5Cxcy1g8Agiozwi1rpXwPlQA5Ft1gtN
	 sttE3uupGxGjyAkFaJ6HtUAEpQ5SqfUjP8MHlYkxgqGbdbHUIFVeZj9AxhimG1QKsdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N4+P8wSk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C42606A68A
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 20:10:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58C42606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N4+P8wSk
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b335eeb340so117770217b3.0
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 12:10:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796242238; cv=none;
        d=google.com; s=arc-20260327;
        b=SoymZt3yM/AWWx9iigOocyjifygFDAVA9v4UVBeLbWyydXUsVzZKxOrx8nJy8mEkOU
         VSC/FbXwkZ0avRZwPDAhcoCe7XqdzW4SQ9jOH5mSfWT32Y8LhRm+rh4GnYxp49Drr9j0
         9Pu1ycMAYShdk9HqQZ6FNc9pfVk+EHKHegjl/6OdpqFuxUu2p8bpc4ukDcHQn00u+vWI
         KPszzHRYvrz6yCl3+pYtB4JcwTWit1XbRn6sE39yjNVliMGXe7hYPKT6hy65aVUGQGuh
         srOD4s9+NeAmbemTPhQqSINUUI8+IV4RkrbxH0iG62ioGS3hFTyVi03MwF3ZkgHvC1gm
         6yrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=fGe65b/XPxinD+J4NVh4AGBNSeEHhJB7hAX+F1uvM78=;
        fh=19Akz65t5ptRkyug5BwWDBMK5sSsoxD0Ah3S1gvzmL0=;
        b=fzeAwzkr3P5E2+eeWa0HdI0uDRRNs5MOC9Ym8b+O76bH/VTzDyg7Fv92pEBlrQ5Bjj
         EKWlvrP45e0VKiLtuvTym6lgLdpN3d5IteBtO1jXOV5L8ff2ZIJYwFPczm5+T4uqFIIB
         f+n1pWeDeLOOhYaGAgUTuE+QG217vYe1eEQTfdb2I2vFCBuPSPb6hRPxThnGhQtTDv7j
         mmswWPpLGyominBPQmSg0PlkrVqXCZ0A83otS2dowkSTat8dPtDF5lFCSOGNaxWJ+hiJ
         hdv4dnxvmiRACdX+UbGML6fDxgUTA9FSdqZS32q6+Io+7vilCKsYzJrEsoSymXCEM8NN
         3SdA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796242238; x=1796847038; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fGe65b/XPxinD+J4NVh4AGBNSeEHhJB7hAX+F1uvM78=;
        b=N4+P8wSkW3J9Tibw4YKDHsn5pYF+hZAaO4exgLbt31DxIjBr3yecXMvzov5WX7P9OD
         YnowWNzVxmjPQLZEO5U9iWUJ14Dc9hWkVr+clKKtfW1Eqd6w6i7ua1+ceNlx3Bz0lBXt
         0RYIu7sDp2QGaT9ETQum8hnZBJOspuAQqshjM+28wIwjVvxhy2EZVSH3/JrevAMp8JVW
         sfLsDRxzwmL4544vl7U8pzqm+tg8dMF4kVzaPYZB7FURORyKqCd3gMz5o4BYTbJVQCi6
         /urjhKGCR5RWgm2vTGYPmwhbEgWs+qrNHGjD9LlPWNgiaqj/SbqRtrYG5whX2QZE2ECa
         JmHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796242238; x=1796847038;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fGe65b/XPxinD+J4NVh4AGBNSeEHhJB7hAX+F1uvM78=;
        b=JxBLW+OWnawNg6gp1j7n6pw2ZOz69Tu2FZFw8CbgDmzIcMKJEtHKk3xFuA3B5Nzulj
         LNWQmL5bqm8FOgAFb217S2G8PpYAm6oDKM4Ydx01thKrWH8aOgwdFtqChQNRy3BOchFO
         ynDsQCa+9BLXQ8ZrWsncoF6lZrnzzTc0EbIR10T4Vd7QImf93EHUc8l2LwwjFm97/L52
         HgIT/e2//q1GHlB7+CZnox/EQYc8w861jLfxyl7Z9eZZsmOjFZMTlYRxZDFJwHVW0ggu
         Ebs/jJDTiw5gmbuGi6HeJgV0/7/jY+Bumhq1tN3PowSO6TxarXMYMgQ1H/jkkc1Qju5e
         3A2g==
X-Gm-Message-State: APuU4Z/394+4cVixaL/wUQAgjIrH0I6feEZMxQqlCeZFsHZzrkZTfUui
	ku2bpedjcmzXUr2cWvkuwt3IwjqlcBC/AkfLxqweiDMuGhusVrfehIZoILesrrDah7jN5jT79pR
	NxvB91MkFKHkATEACoBSym0vZjT4y4vE=
X-Gm-Gg: AZFdTZdARf9rQB+VXNkPscozozO5Jz46D/fEm47r6lfXWadBmHUCsHjPNAo8Vf++U07
	Nh8I+mqH0XsS0eQ1qkR1AMsvT6U0X/EKSyeGmjyd+y2FG4ecvPJdWaOYJ5UGLNj0UFKXfdpU5EN
	Dsc+qnbrp055Nffv3mkt58+kH/q2gyPWgfIGgc1PUpQuz1j+an4iKVBBGk8QDjofOQoHHr5T14j
	V+cS1zXnd+mHI+Q9LuSv6gU7b+m4zw4D10QmeybvsVF18bov/1FCx0C+KYf1zpGIod3hTpa7hGm
	f7369on00F39oXHijvAFe+TZHb8OrNoLxK+jG8hCUAaqj92XSYl7l9CqRL9mko2Fci5JlPOe7PV
	880xcbgbWWs28nXQASTuSFMidNjzCNIdGJR4X
X-Received: by 2002:a05:690c:29a:b0:8b3:5b88:a20a with SMTP id
 00721157ae682-8b5204a9987mr164073057b3.61.1796242238472; Wed, 02 Dec 2026
 12:10:38 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 14:10:37 -0600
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
Date: Wed, 2 Dec 2026 14:10:37 -0600
X-Gm-Features: Aa3M54rB4rhkeAUMojvMdDo5flJY5AqQO59BCdn-CRCo7wqTXXXp7qQY2KFwptU
Message-ID: <CA+gYdc2MNSZT+W7X-_2X027U-vNP6B_xj6ShvJ4b6dup+MHUpQ@mail.gmail.com>
Subject: [PATCH 0/5] ASoC: amd: yc: do not bind the ACP when no DMIC is wired
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Mario Limonciello <superm1@kernel.org>, MuXian Chen <a18165943161@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Link: https://gitlab.freedesktop.org/drm/amd/-/work_items/5529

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

sometimes without recovering.  This is the regression analysed in the
work item linked above, which contains the amd-s2idle reports for
df4148a5a3cf with and without the commit on this exact platform.

This series makes the existing board list -- already maintained for the
machine driver -- the signal for "a consumer is wired", and declines the
device when neither the list nor the AcpDmicConnected property says so.
Nothing is enabled, mapped or initialized and no register in the shared
clock domain is written; the PCI core suspends the function after the
failed probe.  Boards in the list behave exactly as before.

Patch 1 is an independent use-after-free fix in the teardown path and
can be applied on its own.

Patches 2 and 3 are refactoring only: the board list moves next to the
driver that owns the device, and the decision is evaluated once and
handed to the machine driver through platform data.

Patch 4 makes the probe decline unlisted boards.  Patch 5 adds a
read-only module parameter for boards the list gets wrong; it can be
dropped if it is not wanted.

Tested on a MECHREVO JIAOLONG (rev 0x62), which has no DMIC consumer:
two s2idle cycles, no CORB errors, onboard HDA and playback unaffected.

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
 sound/soc/amd/yc/pci-acp6x.c    |  28 +
 5 files changed, 882 insertions(+), 949 deletions(-)
 create mode 100644 sound/soc/amd/yc/acp6x-quirks.c

-- 
2.56.1
