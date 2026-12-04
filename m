Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354001;
	b=LdqsotwPu83xinD3BSG5pq0cZ8hThqIOpwvcTPXiourZinQtxOZUCWRoKGqgv8aC79pR
	 rdWhc7NsfhcVTqKgrqXHAUnhZ021sJyqZBiEAOpeZkhJUKY1jqE6KvpMPdHfhn7cx9c+q
	 LgFOKHmhhLBmISjw0InOnfP1yAe0e+7Xh0+5D/fi3fXkyeGyfTlJDGPx2QeeETQRa8vG2
	 mum6c/0ziVKanLhfjyDCxhx/wF9deudPAlXuvRIxbKL2qsCWbsHiPKwTsPjCqoibwKJrl
	 91VN4skh/nTUf2PVkSxL8eFffmYrMJ2IWGbGZlPY8+EESdMF4p7jhrDKO59fVZ6L0IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354001;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer;
	bh=97LY6S9Ky8lmPIzSIuRdJUZW5O58a0h5dPkW68AUrhs=;
	b=2DS+hhfunrZm5PLY/vKaVJEX5b+OSQXN2FrZKbPvfclxGDsJ5VkpCaDDI2JdX8SChaz2
	 EkhWCHPQkuKRidJYgDnynRBRIdZA6sZXppBsJtNEnYRus9PGepvi19nMeoGTGd2tzb0k8
	 8DEzZN+K87xefo//VKlbNf+89xnBiYkjosKNN5gf4RckNcJD+9O+BAI/6KzWxom/NYiH3
	 ZUs+1VMjeZsWM79XR9hgDslSjnMdkqSBrzChkmdi7K4R7zf9Hfz/X2FAYie0/UJYaU0p/
	 hGf/0FR3q1IkxIgt9QJapcsW2O0RdosW2FCPDcUl6lZ2oyN14m3SMrGIjSFlR3yXYMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D6CF606A32D
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 03:13:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D6CF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67db8985419so549952d50.1
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 19:13:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796354000; x=1796958800;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=97LY6S9Ky8lmPIzSIuRdJUZW5O58a0h5dPkW68AUrhs=;
        b=t8xMHyxTp9aIq45S8wBhX+d5xkgKFPCCKf04YAAoOSRc5rHK4N5UMfH1hP5yfq+yvO
         whiV/khrNK+VJcfAqblpIkdJYHDXOVWlEICP0ROhFk0btUkJAwHG71IXwAAUpcNsvAnC
         BLAHKyZ6WgQCTaPsmS4X7Tf8Rz6Pb49vsPswit8ZgQpPuIOAugBMjFLmirhqcjOn1Jkl
         joAL3wrnMiDMu2o2E8MDwKjbNWyum9C9007Sz/3fRwJHyeFZCllpObr6AyuOq3ePdHsc
         1mCqCaMAeuZMh+Uc9A94C6Zg8cndIZDxJ3cCNzcDxi6hVMpNW7RtYJ7RiT6/CsuaFtcJ
         4PYQ==
X-Gm-Message-State: APuU4Z8rplrFc2pwrmwPk3ZMtiMj3fdaP0tvREcSbGOXmHS6qRsKLIe0
	1vuD77SogCuOdJIq6s4XlrFGHrC0/CznD2hxBYFC2yZfOmYQmkRFdW3M
X-Gm-Gg: AZFdTZceL6iypqjHo11gSiRPTNPMrMjrVIPYjiHpmXWqRcjNgSBQGGbE1JdExCKIw0Q
	+Q7Ty4Ddgt/RfGGW26JVPuKAMCg0PfySiCq4zPie0K8b7yO4PZI+gVLHhcIZ+4kLZlP879LemDD
	IOuOoC1gqwk8ehQuwh6PF8R35O6VNH0n4Geq2GQzvw4gM10swv1zx4ZXtqGGTC7cmZrTRYrdjfC
	9m+fLcFJSO4zFBSrHkVzh2LynZnkOERRISEesr7yJIv+7dk3cuqh+INrZPBuEMRD+JST2GeCZKc
	sn9d/8rq6CAhTx5BuqrW9QJnm3DnuD1OyRA5xB77fB+NQtcmTK5FXiRzwU/xMgWIGLZspxJFKk3
	s/iBwdxjfLkAVJpZV8Rhss0QdytfatUAzZzzcBCxMLjU7q090ABGV1nyfc3BLL7wc5oKqab46hh
	m03o8g4mPedZQnvqPr26RXvrstP1Ypb9PxthjBqHy3BlYvlBowMBVJv8e0InRKgksmmRX+oxGZJ
	iGWWPxfJOY2hyH6t9DxRK86XqlxIHsEQd9dOHsn68W7sZo8jc6dCjoEN1mjxVoZ5nd83GSMw5cu
	VKaeVFkvKRPmKL85kjS+4+wDBkEy/vU/2SXFLxrvivpuHNdA45KpSHjPl0xqNVwuoZE/TNBsB5a
	L2j60A0ErdYI8fKFHXlpwASDrdrID8U1pT/bs34r21gVMpnrXDPLoBoTYK3qXWD0yZlZNc9c9zD
	2F7C57OQwuXRlQqlbdgTljbkA=
X-Received: by 2002:a05:690e:118f:b0:67d:a798:40b9 with SMTP id 956f58d0204a3-67f7242ce80mr419794d50.16.1796354000011;
        Thu, 03 Dec 2026 19:13:20 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd1ba08sm502685d50.14.2026.12.03.19.13.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:13:19 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Subject: [PATCH v4 0/2] ASoC: ti: omap-mcbsp: TDM slots for generic cards
Date: Thu, 03 Dec 2026 22:13:15 -0500
Message-Id: <20261203-omap-mcbsp-tdm-slot-v4-0-08985f4284f9@telaak.dev>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/23NTQ6CMBCG4auYrq2hU1rElfcwLqYwaFV+QmujI
 dzdgjHRyPJLZp53YI56S47tVgPrKVhn2yaOdL1ixRmbE3Fbxs0gAS2EULytseN1YVzHfVlzd2s
 9z4i0kOkWQBsWP7ueKvuY1cPxvd3dXKjwEzVdnK3zbf+cs0FMd5+CXiwEwROui7zKEFOFkO893
 RCvm5ICmxIBvhCQywhERJJEJBAqV/CHyC9EJsuIjEgFaNJMQWUS+YOM4/gCqjct+VMBAAA=
X-Change-ID: 20261115-omap-mcbsp-tdm-slot-7ee61348226b
To: Jarkko Nikula <jarkko.nikula@bitmer.com>, Sen Wang <sen@ti.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-omap@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Joseph Telaak <joseph@telaak.dev>
X-Mailer: b4 0.16.0

With simple-audio-card or audio-graph-card, McBSP as clock provider runs
its bit clock at the full SRG input, since only a machine driver can set
its divider. Patch 2 adds set_tdm_slot() so these cards can ask for a
frame of slots x slot_width bit clocks; patch 1 lets the divider use all
8 bits of CLKGDV.

The ADV7513 in the test takes S32_LE only with a companion adv7511
patch:
https://lore.kernel.org/r/20261116-adv7511-s32-v1-1-40ae8228db42@telaak.dev

---
Changes in v4:
- 2/2: the SRG source comes from the clk_id set_dai_sysclk() stored,
  not the register cache (Jarkko). Only OMAP_MCBSP_SYSCLK_CLKS_FCLK is
  checked against the fclk rate, which set_dai_sysclk() already refuses
  on OMAP1, and slots are off with a reference clock on CLKX or CLKR.
- Tested again on the same board, including mclk-fs being refused.
- Link to v3: https://patch.msgid.link/20261130-omap-mcbsp-tdm-slot-v3-0-f2ab4752fb03@telaak.dev

Changes in v3:
- Rebased onto asoc for-next 8cb402ec2c74.
- 2/2: dropped slot_sysclk: with slots, set_dai_sysclk() refuses a new
  frequency while a stream is configured, until its hw_free() (Jarkko).
  Only with slots: McBSP stays configured until the last close, and
  omap3pandora sets 256 x rate in each hw_params(), so a rate change on
  one open would fail.
- 2/2: dropped sysclk_fclk: the SRG source comes from the register
  cache, and from CLKS the sysclk must be the fclk rate (Jarkko). The
  check is in hw_params(), not set_dai_sysclk(): simple-audio-card sets
  the sysclk at init, before the format and the slots.
- 2/2: slots apply only when McBSP drives both bit clock pins from the
  SRG, and the fclk check is skipped on OMAP1, where CLKS is the pin.
- 2/2: the DAI's remove() clears the slots, so they don't outlive the
  card that set them.
- Tested again on the same board, including mclk-fs being refused.
- Link to v2: https://patch.msgid.link/20261123-omap-mcbsp-tdm-slot-v2-0-3e3aae215952@telaak.dev

Changes in v2:
- 2/2: hw_params() checks the stream against the slots and the sysclk
  (Mark).
- 2/2: rates are limited at open only for a sysclk set outside a stream,
  as simple-audio-card does at init; a sysclk a card sets in hw_params()
  is checked there (Mark).
- 2/2: both directions share the SRG, so the second is held to the
  first's rate and sysclk until the first's hw_free().
- 2/2: channels are pinned to the active slots, non-empty TX and RX masks
  need the same weight, and unsupported slots are reported.
- 2/2: a sysclk from the internal fclk must be that clock's rate, so
  simple-card's mclk-fs (rate x fs) is refused instead of misprogrammed.
- 2/2: dropped Jarkko's Acked-by since the patch changed.
- 1/2: commit message wording only; keeps Jarkko's Acked-by.
- Not supported: dai-tdm-slot-width-map switching.
- Not tested on hardware: full duplex and a sysclk set in hw_params();
  the test board has playback only.
- Link to v1: https://patch.msgid.link/20261116-omap-mcbsp-tdm-slot-v1-0-6c9f7aa45a29@telaak.dev

---
Joseph Telaak (2):
      ASoC: ti: omap-mcbsp: Use all 8 bits of CLKGDV
      ASoC: ti: omap-mcbsp: Implement set_tdm_slot

 sound/soc/ti/omap-mcbsp-priv.h |  14 +-
 sound/soc/ti/omap-mcbsp.c      | 351 ++++++++++++++++++++++++++++++++++++++++-
 2 files changed, 360 insertions(+), 5 deletions(-)
---
base-commit: 92c8b08bb15f44e23aa616700a380293a3eb0c35
change-id: 20261115-omap-mcbsp-tdm-slot-7ee61348226b

Best regards,
--  
Joseph Telaak <joseph@telaak.dev>

