Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798828934;
	b=NmNz5djGYmdBTtRxF319cX0VPZ9xgzLcp8WqO1468lqfLSPeEl3B5tIRuwkEQMGhkgxO
	 +ND4bYm3u8rUylTFhEhw7QuSBhqdNzAi7SBfvFX1Xtv7VYNt6khcNO9fPw/9eFdN9ObGg
	 XrQfTAlTeuhGKM5JBb9834Js+XxFDOTl7yq7wMsI28lm+i543rbw4TlofiYQnLX6tFZ6G
	 DUg+6RN96vDQeflPsBBr7sKsD/4eNt7Jtyn7+yp4GI+r2vuyvLc3J2QOb1N9j0N3r/tw4
	 keauVAHw2wFskLigtK9yhkyR3XR7SnFi332hRR1EbTZvm95SYCgFE65b1YqGVOhYdEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798828934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0LBv4UMGD4Tubs9JJeqy2yDRo381bQx3wCDovXZ7haQ=;
	b=4EB/lPmUGkhTLI9xzNPxxCKrDJ2PYZDHWJucm8U/SpGdUh10UiprlzWkIrJSInoL/929
	 +0x/meP7aStw/bsAa4v+5zzCgIwZ1x+DDsGP4PJ6+1tCeUgWu48FqgZ3wtoIVGQWf30S5
	 6DmyGW+JCBlXW1ayB3aZkJa/+TYHPrxNXmaYjRhQza2LOfYsRhl3Hg8OaQpjYbx49kCpF
	 CVfInqyRftt81egPhl+dH/A6Z9lOQHxXPUr9zJq1YNdM1HIPZ73dxH7we48/OJTN5bFJW
	 BgTaAKPFwzfubhOuvuqDsAd9z5qAy3bC6NmMh1AoW2S+fy0t0KjlbWPsn1iIyOS6jiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hxwn/Ubs";
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09FD0606A31F
	for <linux-sound@vger.kernel.org>; Fri,  1 Jan 2027 18:42:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09FD0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hxwn/Ubs
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso57559655e9.1
        for <linux-sound@vger.kernel.org>; Fri, 01 Jan 2027 10:42:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798828932; x=1799433732; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0LBv4UMGD4Tubs9JJeqy2yDRo381bQx3wCDovXZ7haQ=;
        b=hxwn/UbsG7/T+Dhxjb01pyhzdB+nvZCkr+iN/3Z+mWgjgB5i/mYUz+WlEmrhZsNlV4
         IFn4awxPWHje02OA7NVBByZgcaKaf4sDdEhbB4Q8DUtBfOdhSJeJ37bzuOd8MPdYaCda
         EBg2hqwp8ssWZep0ktvGPxoYveG++RdUSM4NBsikNhjgrXg4eRYp1Uy/V19vytO9NC+B
         tYGHR3nL1q5PnVJBc5hmi9MqlxISivQR2oV/80LoBUGoezqrhaX8oGHyJQN79z24hp9W
         qmmtwA80R9JskSup8D6RZKh7AZ+mLrH9eOhqEmV0ANNfReIqXS8ATUR3gxrxtmyfX4cr
         E/mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798828932; x=1799433732;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0LBv4UMGD4Tubs9JJeqy2yDRo381bQx3wCDovXZ7haQ=;
        b=n6FNga0+bK5SfhGp0SVTskl1YQOiE7KatGJgxtgK5jhdITkASymKdgilENskHn216B
         3V+QoytIVx8LXf+G/1nmYg2J+qN2NsFdxTubtMQU2Tuje1dSiG05XyV2s3Px8Q1JO2F1
         g5tJ/rnRx01ASn9n7wrkJRq0J7d1P1Ksd8mw7BBx4DwB7Bz/wI0EgcXlXaVQ/zutuVp7
         Yb0AVd6EqXKhIRVodBeowb77xSkXRj1mOAcd4LCMVC7ssFK0/zlBp3yfR6YTh5nye5Lh
         H/pRKh+7PhrycuORU3WuNqJTK7b25n7avun9TT5fwshoAg9BYvN47ms7dUAdkFG0rjwW
         6NEQ==
X-Forwarded-Encrypted: i=1; AL+hErG/DE3y/JkFoOWXdgxt4KTEwuAWatq/zDPBxeJYWO5kST0XbIvqT9YWBR/VtL8wcirhcz1iznlAugiABg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGwW+ddLS98WFO7tP/55WxEeZOwBVSWZ0Mv9rmNdqDqXvftvGNY
	zeTFxeuOYXQFXQFAsX+YZXdEUmYFYCY1Xxicru/zXCQqAygM5oP5tGk=
X-Gm-Gg: AZFdTZd5rd32jwaZOt2x9aYZDqHvxNlhB7DO6aixte0J0D+VqBgEmLPFVn505tX6WOu
	dJDSGINFYmMDiNVkmUlS0NaDEZDeZjqYcIhLY8m5A6NK76NStUkqeb1j4t2OtfScIF9oZEaktlr
	ZEzGuiBhitBFRWd64bDEdSZ5Ao93tmLFm5L3AsfPGJQ7kuoxJ/qPaAh+8Ir+QuoGe9p4LV3BNtB
	INsBF4kZ9tWiVHr4G7mA49dPCt7dSSKYZcHwtAFC8cCb5wVcuHlMYw9d7256rJtM41qDpnspalI
	ZBEx52AI3KwafCw+LL+Br9vuuA+jk+QTxdNs9KZD+xLTu9pGefPuhm1ex8iJ9HN3nxdNaDiVdou
	xf1vyTMd/l2OQl7k5OSUXUoUSplcmLcrUGfHzlWoPwVlxdmwgj37ei02z+H0qVN5bRXxPozHF1o
	05vkiSe3aD9CO2B79pDQ1rv5Bg6HU6A5EigH2ohRA7W9jWKfvEUqKsaeE7hrbgRfvbYzccUAPtv
	sO/6fFq3namd/G7isgCQA9IB6BHjeCJYYIzLP7BNFxp3zig8W1q+OMkx/FoMcuNnhQrMOVVln5A
	Dh1D0bXh4j+ZvMHHUqIf25M76HUWWDSgRH/WSYaV9KOS1LjgKvgULH8opT3OZc8VusLdndJixyg
	YBsacKVo13HAVXsYbk9a+YyzA6hoqW8jXUNSv0xE=
X-Received: by 2002:a05:600c:e544:b0:4bd:993b:bc0d with SMTP id 5b1f17b1804b1-4bdcf8e87aamr377556405e9.35.1798828932034;
        Fri, 01 Jan 2027 10:42:12 -0800 (PST)
Received: from book4-edge.fritz.box ([185.217.229.208])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm686007265e9.0.2027.01.01.10.42.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:42:11 -0800 (PST)
From: Nicola Nicodemo <nicola084@gmail.com>
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Cc: Mark Brown <broonie@kernel.org>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	alsa-devel@alsa-project.org,
	Nicola Nicodemo <nicola084@gmail.com>
Subject: Re: [PATCH v6 00/25] ASoC: qcom: AudioReach Active speaker protection for WSA88xx
Date: Fri,  1 Jan 2027 19:42:06 +0100
Message-ID: <20270101184206.41473-1-nicola084@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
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

Hi Srinivas, Ravi,

I saw that v6 was tested on WSA8845 platforms (T14s Gen 6/7 and Glymur
CRD), so I wanted to share findings from bringing up live dual-bus V/I
sense capture on four WSA8835 amplifiers on a Samsung Galaxy Book4 Edge
14" (X1E80100: two WSA8835 on lpass_wsamacro/swr0 and two on
lpass_wsa2macro/swr3, raw V/I capture via WSA_CODEC_DMA_TX_0 and
WSA_CODEC_DMA_TX_1 on a 7.3.4-based kernel).

Confirmation of patch 08 (wsa883x: add VI sense capture DAI)
------------------------------------------------------------

Moving VISENSE to source_ports with ch_mask = 0x3 (mainline 9728b328d7ad),
giving it a separate VI capture DAI, and programming
SWRS_SCP_HOST_CLK_DIV2_CTL_BANK(next_bank) = 0x01 in .bus_config matches
what was needed on all four WSA8835 here:

- Without HOST_CLK_DIV2_CTL = 0x01, every VI word was a full-scale
  oscillation, clipped ~50% of the time, and independent of playback.
- With it set to 0x01, simultaneous capture across all four speakers on
  both buses (24 kHz and 48 kHz) delivers zero-clipping, linear V/I
  waveforms (38-49 dB SNR). Stepped-sine impedance sweeps match across
  left and right (woofers within ~1% with a 620 Hz resonance; tweeters
  within 0.1% with capacitive phase from their series DC-blocking cap)
  and capture survives s2idle cleanly.

Three gaps we hit on WSA8835 / X1E80100
---------------------------------------

1) lpass-wsa-macro.c speaker protection path initialisation

v6 does not touch sound/soc/codecs/lpass-wsa-macro.c (neither does
mainline 7.5-rc1 or your glymur WIP branch). On X1E80100
(LPASS_CODEC_VERSION_2_5), wsa_macro_component_probe() leaves
CDC_WSA_TOP_TOP_CFG1 at 0x00 and bit 0 of
CDC_WSA_TX{0..3}_SPKR_PROT_PATH_CFG0 cleared (0x02 default). Qualcomm's
downstream bolero and lpass-cdc WSA macro drivers set TOP_CFG1 bits 1:0
(0x03) and bit 0 of each TXn_SPKR_PROT_PATH_CFG0 (0x01) at probe.

On Galaxy Book4 Edge 14", without those writes the VI feedback DMA only
carries a constant fill pattern (0x80008000) even when the macro VI
paths (WSA_SPKR_VI_{1,2}) and amplifier VISENSE ports are all enabled.
Here is what we applied in wsa_macro_component_probe():

	snd_soc_component_update_bits(comp, CDC_WSA_TOP_TOP_CFG1, 0x03, 0x03);
	snd_soc_component_update_bits(comp, CDC_WSA_TX0_SPKR_PROT_PATH_CFG0, 0x01, 0x01);
	snd_soc_component_update_bits(comp, CDC_WSA_TX1_SPKR_PROT_PATH_CFG0, 0x01, 0x01);
	snd_soc_component_update_bits(comp, CDC_WSA_TX2_SPKR_PROT_PATH_CFG0, 0x01, 0x01);
	snd_soc_component_update_bits(comp, CDC_WSA_TX3_SPKR_PROT_PATH_CFG0, 0x01, 0x01);

Does the ADSP SP_VI module initialise these differently on T14s Gen 6,
or does lpass-wsa-macro.c need this for both raw VI and SP_VI?

2) wsa883x.c reg_init[] VI sense ADC settings

Both mainline and v6 patch 08 leave reg_init[] in
sound/soc/codecs/wsa883x.c untouched. That table originated from
Qualcomm's downstream driver, which applies entries as masked updates
({reg, mask, val}), whereas upstream regmap_multi_reg_write() writes
whole 8-bit registers:

- WSA883X_ADC_6:   reset default is 0x08; downstream sets bit 1 -> 0x0a,
                   while upstream writes raw 0x02 (clearing bit 3).
- WSA883X_ISENSE2: reset default is 0x20; downstream sets bits 7:5 to
                   010 -> 0x40, while upstream leaves it at 0x20.
- WSA883X_ADC_2:   reset default is 0x40; upstream writes 0x00 (clearing
                   bit 6).

On our four WSA8835, writing ISENSE2 = 0x40, ADC_6 = 0x0A, and leaving
ADC_2 at its reset value 0x40 produced clean, unclipped linear V/I
impedance sweeps across all four amplifiers:

  @@ -1001,7 +1001,8 @@ static const struct reg_sequence reg_init[] = {
   	{WSA883X_PA_FSM_BYP, 0x00},
  -	{WSA883X_ADC_6, 0x02},
  +	{WSA883X_ISENSE2, 0x40},
  +	{WSA883X_ADC_6, 0x0A},
   ...
  -	{WSA883X_ADC_2, 0x00},
   	{WSA883X_ADC_7, 0x85},

Could you double-check ADC_2 bit 6 against the WSA883x register docs
alongside ADC_6 and ISENSE2? (Note also that we have not isolated
whether ADC_2 = 0x00 vs 0x40 affects V/I linearity on its own.)

3) wsa883x thermal zone registration (patches 09 and 22)

Patch 09 registers the "wsa-<bus>-<uid>" tripless thermal zone only in
wsa884x.c, not wsa883x.c (which already implements wsa883x_get_temp()
and hwmon). Since patch 22 (x1e80100_register_sp_speakers()) looks up
"wsa-<bus>-<uid>" for every "VI" DAI on WSA_CODEC_DMA_RX_0, WSA883x
boards will log "no thermal zone ...; SP T0 kcontrol will read 0 for
this slot" unless wsa883x.c mirrors patch 09.

Happy to test a v7 or follow-up wsa883x patches on the Book4 Edge 14"
(4x WSA8835).

Thanks,
Nicola Nicodemo

