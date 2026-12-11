Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796988618;
	b=z5RpO0QqQ5mR0ZU/0AvNvY1fbawBsk+qD3rrCiSORt9T3RXnTz5v3LPoJ26RNbiu782Y
	 bjG0lgsok9qV67i8yOScbA+jNemWZTfd9CILHggdWQXDh5ulmWZVesO/97X69/GyMNE+N
	 6fQPtdvIzOqcpFv0op/1qZMEGUt/lAP3pfiFlS8RsvWxNNxH1XfNFebN4aHVcwIL2MJV7
	 8P31XU7vOa99ehAF9uzdazBM8ZM0Ighyhy7HNx7Lz5CN/Oee1SWaBvm50nSWwz3ipj43Z
	 bbw65B3nM9TSvSuZe+PASPzfHfCZwYtTo4yjZ2+edpiBwz5wwno7c/akiLdH1HtNSNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988618;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kKMa2nJG2tGT263E8hF43iMoHBU1iEh1U8NmSFifgBc=;
	b=gkEe70I2/QPzJSpVLZ+ri2E1xFI4wX0afjmsljfjxr7GRNV0LRMdmyczpPIn2vDPGD0/
	 jLXCcBcFqX4usOHqact0lCwDI+yZuBqLOtZ2Y0kTNma3qy2OJV56O1qCZRoGf2eRtd0gV
	 hWJmIrEtJlhEQQqcZiWgKGXYfNE3svHhthRONI5IO2Lw8MDtaoPDUolg4wm5Ix2PLOJN5
	 rJEr5TnXFv7t3ZHTKW6MzLKDS4XY0q0YVpm6lkAfrjp18jq2uojnqQtd3tUEPVAdAiVk4
	 5QzBHFch1QsxVvBNBo6AzN6f1FzgKEKLMMcxnFBG0xTfXGh7zl3s/J6N5s5oE+hM7hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kvvkaA7m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2556606A325
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 11:30:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kvvkaA7m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47A6D1F00A04;
	Fri, 11 Dec 2026 11:30:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796988618;
	bh=kKMa2nJG2tGT263E8hF43iMoHBU1iEh1U8NmSFifgBc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kvvkaA7mh3SRmeMT9tQ/PLpvprNC9CXsQi8L3zvTenpGoFZkJsbEyMzGmZcoWpT/+
	 hUSR4BwVZ6zXZWAfoKTOk3PP6xZQqJqsR08yQqzHLbL1l65bRBqGHe/3pUYkCkK8wE
	 OivpgriDj5Ki1OaYTkjgBfPWugLPpTknxPt1XxpMIbRUiJzsy6gLWCkhqDzm0wCbHP
	 twdxn8RYAIZyuzOQFJQKvt1yV1kAJS9gAdICwLwtvTQDcD1F1Ck/xjCke0nZSFwtdR
	 Zic11lX7Xmg0rx2YJ+Gh0cmz8APmO8OlThVWr4xqmvzKX4tnC8A06sM5IUzsARkAVf
	 uwUCS8qzPYE6A==
Message-ID: <sashiko-outbox-263273@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 07/15] ASoC: mediatek: mt8901: add memif and IRQ helpers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Trevor Wu" <trevor.wu@mediatek.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261211100320.55882-8-trevor.wu@mediatek.com>
References: <20261211100320.55882-1-trevor.wu@mediatek.com>
 <20261211100320.55882-8-trevor.wu@mediatek.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 11:30:17 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ASoC: mediatek: truncating division in
  mt8901_get_prefetch_delay()
- [Low] ASoC: mediatek: mt8901: duplicate USEC_PER_SEC and burst-length
  lookup code
- [Low] ASoC: mediatek: unused id parameter in
  mt8901_get_prefetch_delay()
--

commit 960c544b5ddb93cde625e172c5b1f80ac70f25cb
Author: Trevor Wu <trevor.wu@mediatek.com>

ASoC: mediatek: mt8901: add memif and IRQ helpers

This commit adds memif burst-length and clock-domain helpers, IRQ
enable/disable/clear/configure helpers, and a prefetch delay calculation
helper for the MT8901 AFE driver.

> diff --git a/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c b/sound/soc/media=
tek/mt8901/mt8901-afe-pcm.c
> index f82fa6ba233a2..3b20c02e58f37 100644
> --- a/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c
> +++ b/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c
> @@ -10,9 +10,16 @@
>  #include "mt8901-afe-common.h"
>  #include "mt8901-reg.h"
> =20
> +#define MICROSECONDS_PER_SECOND (1000000UL)
>  #define CLK_RATE_26M		26000000
>  #define CM_UPDATE_CNT_OFFSET	10

[ ... ]

> @@ -259,3 +266,178 @@ static int mt8901_afe_enable_cm(struct mtk_base_afe=
 *afe,
> =20
>  	return 0;
>  }
> +
> +struct mt8901_afe_memif_minlen {
> +	unsigned int len;
> +	unsigned int reg_value;
> +};

[ ... ]

> +struct mt8901_afe_memif_maxlen {
> +	unsigned int len;
> +	unsigned int reg_value;
> +};

[Severity: Low]
Can this reuse USEC_PER_SEC instead of defining MICROSECONDS_PER_SECOND,
and share one struct and helper for minlen and maxlen?

USEC_PER_SEC is already provided by linux/time64.h and used in sibling
MediaTek AFE drivers.  Similarly, struct mt8901_afe_memif_minlen and
struct mt8901_afe_memif_maxlen are identical, and mt8901_memif_set_minlen()
and mt8901_memif_set_maxlen() repeat the same table lookup and
regmap_update_bits() sequence.

[ ... ]

> +static unsigned long mt8901_get_prefetch_delay(struct mtk_base_afe *afe,
> +					       int id, unsigned int minlen,
> +					       unsigned int rate,
> +					       unsigned int channel,
> +					       unsigned int bitwidth)
> +{
> +	unsigned long delay_us =3D 0;
> +	unsigned long pbuf_delay;

[ ... ]

> +	delay_us =3D IO_INTF_DELAY_IN_SAMPLES +
> +		   SERIAL_TO_PARALLEL_DELAY_IN_SAMPLES +
> +		   CHANNEL_MERGE_DELAY_IN_SAMPLES +
> +		   INTERCONN_DELAY_IN_SAMPLES;

[Severity: Low]
Should mt8901_get_prefetch_delay() use id to gate
CHANNEL_MERGE_DELAY_IN_SAMPLES, or drop the unused id parameter?

As written, id is never referenced in the function body, and
CHANNEL_MERGE_DELAY_IN_SAMPLES is added for every capture memif even
though only VUL_CM0, VUL_CM1, and VUL_CM2 have a channel merge block.
Non-channel-merge memifs (UL0 through UL5) therefore wait an extra sample
in their atomic trigger udelay() (125 us at 8 kHz).

> +
> +	pbuf_delay =3D minlen * BITS_PER_BYTE / (channel * bitwidth);
> +	delay_us +=3D pbuf_delay;
> +	delay_us =3D delay_us * MICROSECONDS_PER_SECOND / rate;

[Severity: Medium]
Should both divisions here round up with DIV_ROUND_UP() instead of
truncating toward zero?

With a 64-byte (512-bit) minlen, any frame width that does not evenly
divide 512 underestimates pbuf_delay; for example, 6-channel 32-bit yields
2 samples (48 bytes) instead of 3, and 18-to-32-channel 32-bit truncates
pbuf_delay to 0.  The microsecond conversion similarly drops sub-microsecond
remainders.

Because the trigger path waits udelay() for this duration before enabling
the capture IRQ, underestimating it enables the IRQ before the initial AXI
burst completes and risks stale samples at period boundaries.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211100320.5588=
2-1-trevor.wu@mediatek.com?part=3D7
