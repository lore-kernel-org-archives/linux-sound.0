Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289879;
	b=y5uiF2/AdAG6/6cBHRvMGRx9H3X1kAy1oMi/c62BzP6a6UF3UikQ/vNvs1swGiZ/WdfX
	 MMHmyhGoC1JsZaPvmbG1ADEdZA6wLhKpju4GyjVmSrKLqOl7oarRD4QOcjga2c6Io1ZSk
	 iZyEaZ7T8rF964iCYsIjaZl+qR4Zcy8jCSlHcC4ho1sTAOCBYdmq1om9xPgCGQTC0VIf2
	 QSmVn3ugLxYIYC1M5/4NdLEbmsiUnfKTplGBMqrDik1el0gtMQvpcRO8G1FfNSPdEEOns
	 a7ql5dP2YEzBn7fBVBVFaHp+GJ5lAm6EqhP062pWtQWsgMIICRTk/JxBISM70E2tkmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=D6WxORlu+CGIdOB2+C2VL4q9pSXBkmiLLiC/rnM+rvM=;
	b=ny5LCkQB0Dkb/9nq3xrjMek3B1Z3YBBdF7QA+QIqjRO2xRbC/XQVPT5VkNs/vYGzungm
	 3UAVVrHsXLKFM9UKuU7ouXDzr3pJtrtTWpKjmiKfFhu7M2G+84YJ1ucbcAjzuhFvz8tL6
	 ltqXi5yoNwHvW+V6Qa14MXSj4oqf0pBrdWpbEk+ZSuH9q+rNFnbsx8og2KZDW5uHSws3G
	 /pbISHtgYHLUEZN8d2W7cCmZcPpqW5DUBTxXv1OpqRGxtn9ZbFEYNX7mdl6XhK/X2yoLJ
	 2MPfzch8uw8IuuPaeB72YL5KOfmEi8bDk6vgUKQU2iQ7afYuaT3SLLyBdeF4vkdEmUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dGkSorXP;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 203EF606A336
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 09:24:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 203EF606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dGkSorXP
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c516a574bffso1277233566b.3
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 01:24:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796289876; x=1796894676; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D6WxORlu+CGIdOB2+C2VL4q9pSXBkmiLLiC/rnM+rvM=;
        b=dGkSorXPDNHzitzd/39xHg2Uhdi21nd4HfPPlFXDk/I4ZyNk6G1z73rugK+WUjQt3D
         ikRc5WzCRoeYfHrYYvmtD0uUh9Mo7kE7WxbowvLWbudeyXS8ivl3yFmAQAaxBDhmvmLt
         XUQk/hxAH2r93o1uQ81FZAkwwX77xxLQ6ilOkyxzNylWWD+CGZygmqarSbvuv5+g5PL1
         I9lvZ3tPyLSwKr9rdkPgVBMGte9sdRKu/6YAMvPivjm/9FaSl4/Nd7RMdGEGPKl/JP3D
         VJXc+PwgpunEjhxG8mM7PPYuKx/6zMAoRJHYD3cIPDDc4gSPHEGlPKd6n72Tsq2xRXIM
         FtKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289876; x=1796894676;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D6WxORlu+CGIdOB2+C2VL4q9pSXBkmiLLiC/rnM+rvM=;
        b=TD5ouPVIWn/vx8tH1UFgZJ/lqx5T8N/LanauAM55QrmQFfpG68e1LlpXBRSzTeItV7
         Ib8yHPspHwHekQFOwXoZc54mt8Ji2JCQMmjYCA72U5vYuVKzVTfJumvf1aN+MztqsNje
         ctuhgeq3IQOyJr0mMaPIpY+xQIWbkKWTo6YM/vQaq0V1JBW6FsGIM6cOZL5xc6xDykLe
         8PMBHHPpPlB8plLYMleFeoYwZgAq/yFQmEByK3CSt2x0p8M9AMlXCyzr/Ch/hAYfmSJA
         brLFAVGTReTNMu2Z6vD0tMNP0no6qUfKrbC/qe4mMBP2G3Q6YxLZHGQwfx88KRAGA+fV
         JGwA==
X-Gm-Message-State: APuU4Z/J6ckt/zZfbglfaWeNiHQmu4OpMRLKUbeZIMh+G1T+Gmcs5zUV
	u/NevlIyJlulHkoxDiRnx3dy6qDJkiQgmCPBi72iiY2ASPQel2Ugc3o8ZVrmdPU8hGI=
X-Gm-Gg: AZFdTZf04FMb0qCHanjWriePAzk4/vjSK8p6dURw1XiZs1ThQmXylAAx3SMfSdj7I3L
	WlDWo5OGtALNdfFkSmbFFtcyFpSkrPT8G+qIUn7W8LDFLfelyFvi0bWgpRdrYgzI2ZSkrhDX6ri
	LBhpxs4g9VNvgG5ykQ5LNz+/s8jN57h2wP8Wpwh2sp5GI23KoK0KWPs+A6/ULClg+PmtMJ4FlvB
	FXQr6UUO0zOZJmS3Px7pq7xnjQMXUjL0XCSL49tGWBEIhdLTjx0p6qswd0hZ4vy3lBshKDcfdfD
	LXPrdTYHzy9yhlLi5nn2T5ZGmk0EGn1BssE7u3FCQUxRMfGi7JIsii0s9osYCEwVJceT2RMj05e
	t6OrFm/TMMjnrh44vi0N41+JzHCQ6f7Qmw2Q45KtWm98vLMjBCPZwtt1FT8biXLiC/HipCWqNYi
	JUPufIW53bhdViV7rbVQEwP4HSDINBu3eaIRUx1qdO7XEr47pglKhr+/IF543J+1vIFFoh72+aA
	KYm+CK5x6pbF/W/gbhDIhJwpXBSUwGeZWKU9ktBGzpYPa2C2vHs2EeYO++dGr2o/w9GgTOaMV1j
	VGsUlP4eVkl27T/mtEkJfHxghg5RkoWLmHnlELwpsdmYcoQl
X-Received: by 2002:a17:907:d8f:b0:c52:4f3a:bb15 with SMTP id a640c23a62f3a-c524f3abf8emr60257366b.19.1796289876676;
        Thu, 03 Dec 2026 01:24:36 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5248eebe17sm53033666b.74.2026.12.03.01.24.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:24:36 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Stephen Boyd <sboyd@kernel.org>, Jiebing Chen <jiebing.chen@amlogic.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
 jian.xu@amlogic.com, shuai.li@amlogic.com, zhe.wang@amlogic.com, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
In-Reply-To: <20261201-audio_drvier-v9-0-cab2614f3807@amlogic.com>
References: <20261201-audio_drvier-v9-0-cab2614f3807@amlogic.com>
Subject: Re: [PATCH v9 0/2] Add Amlogic S4 audio clock controller support.
Message-Id: <179628987325.3767986.4052177753363299532.b4-ty@b4>
Date: Thu, 03 Dec 2026 10:24:33 +0100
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
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=303; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=AKNfx16hXc5eXnomkHvLi7OtoqRNCeu7/aeXLmGLoLQ=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmCpsGZVaqTLnDvffFgvT2ralUhB8PCu0+vOZnE3t/WO
 S3/j9H9jlIWBjEuBlkxRZYa7mrxd5JaX2ZN17kNM4eVCWQIAxenAEwk243hf4lHdfFdU38Nk9yn
 1zoKNws93sIhWKpucyo0Ja34X0WNNCPD5t9/T3AZfHzClbf1nrAZ97kDV3yqxYyvL9F3exAlXXG
 SHQA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

Applied to clk/linux.git (clk-amlogic), thanks!

[1/2] clk: meson: axg_audio: add S4 support
      https://git.kernel.org/clk/linux/c/3b9e50f9b381
[2/2] dt-bindings: clock: meson: Add audio power domain for S4 soc
      https://git.kernel.org/clk/linux/c/1012408f2833

Best regards,
--
Jerome

