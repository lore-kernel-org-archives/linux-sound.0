Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796083264;
	b=eXH5wZ+2kg1lI3fiVm/cHtTdKPL6GrIYiSBcPjSExMYLPSiH2g/aTKdc4o9cAh/V3HcX
	 YJjmKGN6Lz1d1zbqZ9FBaKzplohqsnC/xsGlJDX2Z7zlYzIjOExe5TNVuqL94qj7VN/iz
	 G23wqyztxPZkrtza1jQ7jZZblFTCXWakWA/CphUplTFeClAANIGmznrRbVLmMVj/XQA15
	 Ptg6e3spxdiTP0Hd1KGZPtFGli4XlLrZoc+EjfYUBC9hzzletZc8+m0R8nyZV6+CrelMT
	 mJjqj0bfwplw2WtHmoJUqzq6EKwcMCy2/AvJSgEE7TFRvEyOSKvbSy9xB68dPp0NIhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796083264;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer;
	bh=xPbuPKw6y3r0+lojgflh79KvfyST/AO1GMgp+DEVD1U=;
	b=AJihXS9Ki0iTWq961rIqKorq8mUK0goe97Hp62dNWzRXRHz430EmZpOEWXr711IFKVyh
	 zp/uJ1nPKR5QKjgjSDPygz8C7tpIePLK2uh62HESEWEBBv4Ea/4I0VVnc2sFW+qflLy+n
	 1B4CfjqICYp+Q/zcV7/jYSrhGhlSeMiBywWeZX95g2hZmoCRTrJ1SiFxjprvCykVwUW8E
	 Goyi7VTxCVS0DXKHbWQktHAzYR0+ZJJppkTUYA2EZTKnH4cWnx+WpQUMWu4IadoM3adg6
	 qW+BZqjdHr5PVX2Iz1zD/uJ5QiXVOWvoM/RFXePqaoMx7byNvEsuSdoznTlqZSvxWGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBB82606A320
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 00:01:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBB82606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b4f4095a7aso98754247b3.0
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 16:01:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796083263; x=1796688063;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xPbuPKw6y3r0+lojgflh79KvfyST/AO1GMgp+DEVD1U=;
        b=g1RQD13ctmjpJXIG1JMl5p90eqkqAFOfs8NeMFnBPbfwwPP0Lywxvy7HimqT8sfTKF
         cXUpKCmHwK9Ns4iIs5XhIgZ2K/wLfbdaXcJ0Gg74Vr/o47HaiyjUpdog+/o20okxNJLg
         kkxhaIJ5KKT2x8Ks3ybW1vLeHOfu679gl81/CqXCR+EpouXN2BnSMnSEyhuMBw512pGQ
         t8fztYRH1LNMWMWKgCRYmJpKXKsB94kJyfvZb/tjiLZyJW/bd8JlAm1J+krQwA3scK4J
         Vp/PmjDh8XO57v+l+jb2it54KPfhskORDHUWr1bhlrGCILFdV8nWvnv2fxDxkm+7NDOt
         42bg==
X-Gm-Message-State: APuU4Z+iBmme5B94Xdiy5ipAbn5rbWE64NX8PD4F06ygSTBXkP47Eq6A
	97V6AtheJM9Ez8NQ29NdUJ2RKZdG9t+IOqJZ7pTwJWt/7u7+R8LLkvIW7i9RwJDJous=
X-Gm-Gg: AZFdTZdIUSmdSDew0BoDWHqKz4GUTWM84bbUuBh2CdpwzhIbw1OHobPyl/mOfe8vKk/
	bQRPpziCOnaOnyhtwf81iV8LdRvW/AwM8cnsfm9G7sqOQD9EaJlICHd7QIVCvzTkSxJiPF9ulZM
	wG/cwINZh5UFyPkrY1JkjaGDDZ9VrBMQQ1PgyizmOekOIHprCQTrCicw0asxAqBxjJeE7Mdu4Lj
	BwKzcKjUQPlCkfGnpOLjNgcBr3oRIgPDJAv0wkAtPgnzK0tEBvcKJ6c9UhtdTaxKLKot9y9GB/2
	5pPbTGi5f9LqSa2nuwq3GdABsuQgNsOcLJrdCWhZiG+2uiM6+ML2/cNwwkJ2sejVH/gkiUrO8ch
	NnxIBjKa89Dqoq95lKpaR9Wx7G0osTXALrd/9MNTOo9+8xjB3JeZcrakEa1Z+sZh4/xYjEzqM7s
	MbQV3uuHnFgQP16JgL/qK9V33Q9ihpInXhIdhRdj0ZkLwnXdg60grc76X8jpYT9nrsaHr8SW51L
	jcw/kRLBW0QCJUtDYBNGrDKYjC6OrkZCgyxz4Jql2Yu7/ufnlKHTlfvZcii52gS9aIvBOtX25Ro
	2vYXz1127dwVzdkeGYwGVT/fLtKTxRk9dT6BZibbOMt4PGTu/OXuSqHRIzb1Wg1HkodofAXNqEk
	tOyr+CyBm1sRJcARALZbMvt7uqT4Ze741YADIFNRj4WhLLTjJ3k2bHKDXuXxdx/+aTGm1nr4FxZ
	N8o4WfB+uXxnwXdsk8FiowXnQ=
X-Received: by 2002:a05:690c:6e8e:b0:8b1:7054:a5b6 with SMTP id 00721157ae682-8b5204b5c16mr214585317b3.27.1796083262537;
        Mon, 30 Nov 2026 16:01:02 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202bef08sm137743917b3.20.2026.11.30.16.01.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 16:01:02 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Subject: [PATCH v3 0/2] ASoC: ti: omap-mcbsp: TDM slots for generic cards
Date: Mon, 30 Nov 2026 19:00:58 -0500
Message-Id: <20261130-omap-mcbsp-tdm-slot-v3-0-f2ab4752fb03@telaak.dev>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/22Nyw6CMBBFf4V0bQ2d0iKu/A/jYiiDVHmF1kZD+
 HcBY6IJy5Pce87IHA2WHDtGIxsoWGe7dga5i5ipsL0St8XMDGLQQgjFuwZ73pjc9dwXDXd153l
 KpIVMDgA6Z/OzH6i0z9V6vnzYPfIbGb+olkVlne+G15oNYtl9C3qzEASPuTZZmSImCiE7eaoR7
 /uCAlsSAX4kILclMEskSUQCoTIFf5Jpmt5sOFgLDgEAAA==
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

 sound/soc/ti/omap-mcbsp-priv.h |  12 +-
 sound/soc/ti/omap-mcbsp.c      | 348 ++++++++++++++++++++++++++++++++++++++++-
 2 files changed, 355 insertions(+), 5 deletions(-)
---
base-commit: 8cb402ec2c746f32b17e1aab14e900e7e45cb025
change-id: 20261115-omap-mcbsp-tdm-slot-7ee61348226b

Best regards,
--  
Joseph Telaak <joseph@telaak.dev>

