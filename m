Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289993;
	b=LDTBQVCXy/ByIzEjFkjho1KK4DpmLh6XVORLmoiDBOHv+ksrpFn4doBwmGq/lB88RNZO
	 osvwfwjFerByUHaTZrBaP7qx4OzYGcKiilBUveMpQNApAf1PztaQ3vGtYVGHarD67VHmg
	 9XPpQ5Z76Q7ObElNQImlxn9BJWdg4G9F6Qu0AempodoATH/GfyyngCEcQUEWUWayIvpMU
	 9CQiQdyID7cld+sSO9P2LH2q1mpHama6d/Tml7WWHY4TR7QYWp7pYFT92KAvJ19+3h7/R
	 bojkifqM3jsN50iSeFlifs+oaGN7VK1+Qmq2xf3r4LxO5LrbmGzNvg36TvWSbDwh+vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=50e5Z0V1MDOwFelPuD9wgXHYbgZG+8AHATGS9t3jUYs=;
	b=O9Y4dFj/+OYWz7zt9gX8dvoQPxgAy208f0uWlmyg2NN3uYzjgawv/VSvCzUVWd0PbqKd
	 fFaTcuIM8o0ytRreKGOYLdJSJaRHxbYsG6x974rbbtsH30up3P1a9E47QF2RDuA+d2XrM
	 jsL6pWSaomqEm22uwNtHQRw6cSDv3qPrfTXPGEb+mq0L13ks2ThzWol127pIqonM8n2LB
	 /bqnU2UhsztEm33uWZgRbLy5fwOV1oUb0WhF2ddbcbTLY8fiaui4cnNekfTbQYgK1CVmk
	 CdzU39IewkOq8dIRnRnPMiVhdRgf+WwH6NLYAZAB6gYAPyNCzjIgd0Ybbkxxq5uGGxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZzSvjVSo;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 842CA606A68E
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 09:26:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 842CA606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZzSvjVSo
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5188e17487so1302189366b.2
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 01:26:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796289988; x=1796894788; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=50e5Z0V1MDOwFelPuD9wgXHYbgZG+8AHATGS9t3jUYs=;
        b=ZzSvjVSobGkFx4xRPvb/3IDV7SzyqrBufWueVTuOjCSzwjPBcBt1KSpUTEpJ57dlfB
         ukSe/XURvHJQLgXK2O5DnOR6FkGd3wyxYgAlU/YGa1un443UcuKRl3GwPLLh/yvKlBnA
         YSnYb0x4yWtLl/JJDS5/0MAZz9VP4JCSnOFsJuTiHOvFb5Qg+AdzSoIB7HHtT8ubl5vl
         O4VLGHUP3K+T7xIuQYq1pvy0dlIcgbY5Dfpp7ZwTMLzOuhqF2Hd9mwP6xYEFc2oeCjUz
         RceNI+4ozHCWasJWjS+Kytgd9cd7sHCQtfT82BtBsFn8JHy3DCh1Tomr/j0aRgGP7pjM
         ypEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289988; x=1796894788;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=50e5Z0V1MDOwFelPuD9wgXHYbgZG+8AHATGS9t3jUYs=;
        b=yjCFR8mjWhM+yVsZRZ5AaEqKfwKU60mLfRAoCmu7w8wmmlVOU5bwwvjzhw+dDfFHPm
         6P94fWY+uQjAeqYlg1XMj4xCukxPSPg7hYa14ycl/HR8ny6+bawjBL/VxT95hYlwlIFp
         YXP74pnkR4+19CbRVZ3nptBczYPf4wdzTLokqu8sjxeKnFWz+Jo+FkviCL86AnJ4KGgo
         N6gAMGxnzmpdIG2YZu9PM+ACo8yKQNvVayw37aq1DckcS7o1dzieEOnZL5X5TCKJLIFH
         2I3WZrsdefTCodzDvSvyalgn1xXgBwcGZmU+czW0EMEtuAkW30rOBwY5WMmkhJgGDEfF
         Db9Q==
X-Forwarded-Encrypted: i=1; AL+hErG2Qvlzs5Biu6ZUg7Hf+bpkR3MpJjxr+ca8nqHQnwow2L6rOK0jCI2v0X7fI28HXkOFjVDGKbFU2LrgoQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/GecCxW3nA0jYux02sGY4HZW4AVa8BU3+KpQSXY9Wwji8MHUZ8
	VY8X71Cf1yVMyM4fDv71P/VmFlHqlaKLtKGC1n8/aklaBFnHCcHdcQfH/MNpIOxWcug=
X-Gm-Gg: AZFdTZeRbYBsQx5KoA//k9J0IxVeOZRMFtcNh8Z7aY6y4ArxEmi9SAfRsxk/ZwdGVFu
	xyki6aLftpnfbFLFO2eQYhbjH6YrrpR9iWhAft5JpdZMhLfCw0sOu2fayvG2EzVArTGaqepHD0M
	705efuDihlLUyfhifkga/7hox/8m1rqEw3vnBLQbVvLWKEG3+dnieGwKq4kIdR4i7XGu1EFgmyG
	rZMs6ZwYqTlEdaZX6x+UDSushHDfp81u+h0R9nDBNjpmT0uXhhmr4Uguwim2+51y6NAF39qAGdf
	GUkjEwkiG/nB3+jKlfjqkubuMdSNKiwDg9tJ/7f1hoeNJbGPDZOfZlcvGqE6JKfau0SU3IeXEpS
	PUKSwTChGzzjusPdL83XlwIWdm1TlS99AgLYkHMhzmKCF7BvADliUKa/wG2htTPm8DyUsPWtnQj
	Wfs0pFkjxYe8afNyXcR5MIVftZxFxFxTLnlMHvFUlM4Sq9c9+6sggjZtUkB7mXMQWJ4nOcy0Row
	l1KVEsKaJV63jkq6nC9i3faQ14Kz6UaDmL3m1D54IqO3AVdwqox3P5bOBvm8h7sZ+84ztF07lG4
	ZTn7Dp8W5cAgFsYZ0OXRtvA9TxfbSbS0x5DPYdZRHazBpa4V
X-Received: by 2002:a17:907:7f91:b0:c50:c04d:cbb4 with SMTP id a640c23a62f3a-c513ac9f641mr3675407066b.43.1796289987841;
        Thu, 03 Dec 2026 01:26:27 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae68788sm1447984366b.29.2026.12.03.01.26.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:26:27 -0800 (PST)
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
Subject: Re: [PATCH v9 0/2] Add Amlogic S4 audio clock controller support.
From: Jerome Brunet <jbrunet@baylibre.com>
To: Jiebing Chen <jiebing.chen@amlogic.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Stephen Boyd <sboyd@kernel.org>, linux-sound@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-clk@vger.kernel.org, jian.xu@amlogic.com, shuai.li@amlogic.com, 
 zhe.wang@amlogic.com, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
In-Reply-To: <20261201-audio_drvier-v9-0-cab2614f3807@amlogic.com>
References: <20261201-audio_drvier-v9-0-cab2614f3807@amlogic.com>
Date: Thu, 03 Dec 2026 10:26:26 +0100
Message-Id: <179628998637.3767986.5122953518460303253.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=5608; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=9UStglag9yUrT2BXwndw0tuf3fJlIZh5IMiGjH0gsXQ=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmCpof0819rd7npHFnXG6MyZ/HJo01s5rUWyaJMb9oZD
 m948+9iRykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACZSwMfI8Dl4UaqfplnRk/Xp
 RWIGKXMOrTPkryxKnxXGcEwj69kibkaGXk/Pvhdb/6RFZmeG/VPxNed/PvmL82cntc+cpgU3Liz
 kAQA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-01 11:14 +0800, Jiebing Chen wrote:
> S4 uses the existing AXG audio clock driver and reuses the SM1 and
> G12A clock hardware. Pad clock and data selection is done by pinmux,
> so those pad clocks are not registered. The controller has an internal
> reset line, like G12A and SM1, and an audio power domain that must be
> enabled before use. The new compatible is amlogic,s4-audio-clkc;
> power-domains is required for S4 and forbidden for the other
> compatibles. 
> 
> Signed-off-by: jiebing chen <jiebing.chen@amlogic.com>
> ---
> Changes in v9:
> - Separate out the clk-related patches for independent submission. .
> - Link to v8: https://patch.msgid.link/20261110-audio_drvier-v8-0-1489241e4c83@amlogic.com
> 
> Changes in v8: 
> - The S4 clock-enable macros now have an _S4 suffix, and S4 uses its own source mux at the correct bit instead of the SM1 one.
> - Align the new CTRL0_BCLK_ENABLE_SHIFT and CTRL0_MCLK_ENABLE_SHIFT macros with the existing style: two spaces after #define, 
>   and the values lined up with the other CTRL0_* macros.
> - Rename the DAPM supplies from I2S BCLK Gate and I2S MCLK Gate to I2S BCLK EN and I2S MCLK EN.
> - Connect both clock supplies directly to OUT EN. They are no longer chained, so the audio path does not pass through them. 
>   OUT EN enables BCLK and MCLK when it is powered on. The audio path remains IN -> SRC -> OUT EN -> OUT Capture.
> - 5 V regulator. Drop regulator-boot-on and regulator-always-on from vcc5v_reg. It stays the amplifier VCC-supply and is enabled only when the amplifier is in use.
> - Unused codec. Remove the dmics node. Nothing referenced it.
> - Amplifier name. Change sound-name-prefix from 10U2 to Analog_PA, and update the audio-routing entries to Analog_PA INL, 
>   Analog_PA INR, Analog_PA OUTL, and Analog_PA OUTR.
> - 64 kHz clocks. Keep CLKID_HIFI_PLL at 1179648000 for the 48 kHz family and CLKID_MPLL0 at 270950400 for the 44.1 kHz family. Add CLKID_MPLL1 at 393216000 for the 64 kHz family.
> - Coaxial SPDIF output. Add spdif_out_h_pins in meson-s4.dtsi. GPIOH_4 is muxed as spdif_out_h / spdif_out, with a 3 mA drive and the bias disabled. 
>   &spdifout_a uses that pinctrl so the coaxial output can be enabled.
> - Disabled by default. Mark the audio controllers, the audio clock controller, and the audio arbiter as status = "disabled" in meson-s4.dtsi. AQ222 enables only the instances it uses.
> - Codec supply. Move AVDD-supply = <&vddio_ao1v8> out of the SoC dtsi and onto the board-level &acodec node.
> - Add the missing blank lines after the new power-domains property and after the new allOf conditional block.
> - Link to v7: https://patch.msgid.link/20261021-audio_drvier-v7-0-2b9aeae9cb8a@amlogic.com
> 
> Changes in v7:
> - Use the supply widget to manage the tocodec clock enable signal.
> - Remove redundant MPLL frequencies.
> - Fixed dt_binding warning
> - Link to v6: https://lore.kernel.org/r/20260126-audio_drvier-v6-0-99e350855bc2@amlogic.com
> 
> Changes in v6:
> - Fix the problem of string for Documentation/devicetree/bindings/clock/amlogic,axg-audio-clkc.yaml
> - Remove clock pad register, and it will be submitted as an independent patch.
> - Redescribe sound/soc/meson/g12a-toacodec.c
> - Link to v5: https://lore.kernel.org/r/20250710-audio_drvier-v5-0-d4155f1e7464@amlogic.com
> 
> Changes in v5:
> - Fix warning Documentation/devicetree/bindings/clock/amlogic,axg-audio-clkc.yam when make dt_binding_check
> - The audio reg is mounted below the APB bus in dts file.
> - Deal with pad clock in a distinct controller.
> - Fix warning for sound/soc/meson/g12a-toacodec.c
> - Link to v4: https://lore.kernel.org/r/20250319-audio_drvier-v4-0-686867fad719@amlogic.com
> 
> Changes in v4:
> - fix dtb check warning 
> - add maxItems of power domain for dt-bindings
> - fixed audio clock pads regmap base and reg offset 
> - use dapm widget to control tocodec bclk and mclk enable
> - Link to v3: https://lore.kernel.org/r/20250228-audio_drvier-v3-0-dbfd30507e4c@amlogic.com
> 
> Changes in v3:
> - remove g12a tocodec switch event
> - Modify the incorrect title for dt-bindings
> - Link to v2: https://lore.kernel.org/r/20250214-audio_drvier-v2-0-37881fa37c9e@amlogic.com
> 
> Changes in v2:
> - remove tdm pad control and change tocodec base on g12a
> - change hifipll rate to support 24bit
> - add s4 audio clock
> - Link to v1: https://lore.kernel.org/r/20250113-audio_drvier-v1-0-8c14770f38a0@amlogic.com
> 
> To: Neil Armstrong <neil.armstrong@linaro.org>
> To: Jerome Brunet <jbrunet@baylibre.com>
> To: Michael Turquette <mturquette@baylibre.com>
> To: Stephen Boyd <sboyd@kernel.org>
> To: Rob Herring <robh@kernel.org>
> To: Krzysztof Kozlowski <krzk+dt@kernel.org>
> To: Conor Dooley <conor+dt@kernel.org>
> To: Liam Girdwood <lgirdwood@gmail.com>
> To: Mark Brown <broonie@kernel.org>
> To: Jaroslav Kysela <perex@perex.cz>
> To: Takashi Iwai <tiwai@suse.com>
> To: Kevin Hilman <khilman@baylibre.com>
> To: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
> Cc: linux-amlogic@lists.infradead.org
> Cc: linux-clk@vger.kernel.org
> Cc: devicetree@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org
> Cc: linux-sound@vger.kernel.org
> Cc: linux-arm-kernel@lists.infradead.org
> 
> ---
> Jiebing Chen (2):
>       clk: meson: axg_audio: add S4 support
>       dt-bindings: clock: meson: Add audio power domain for S4 soc

Please check Documentation/devicetree/bindings/submitting-patches.rst,
bindings comes first. I've re-ordered while applying.

-- 
Jerome

