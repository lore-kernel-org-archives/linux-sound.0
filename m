Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797777889;
	b=11DcOZ0omlh8g0ki59hm7micmO0FcVYI5nIP1dWviMv/FgI32CJ76PTrLxRPWRlMzxHF
	 q1TTFa4MeiBkeg3cN06HIeeyi/Mnm/djK9iYmQlTS2MzaWidNA7arYnXC06MnryyfJwrX
	 X804qqmGsv7AdMwgo/xyu2GDGKJFDBE7B8t1R7hRN/fixR1ZHvb2O8OHukRp3Ld1ueUX+
	 6WaUiz34BvgdShiAcW4bFwtkZbGAwpeDE2qvxwEWoOfZ/E2ZKXuc9lvKif4IcJBo1cMaC
	 vVBrLwymCV+gIfgFqVDG6+QrtJ5uepW4guffvjaJ4t4njnPcAB+Jzc5H7V2CnHUuyqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797777889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=QiVhCGoJwJqHHU9//L7EJxy0PkvL/+hjL6qWdn2kHcA=;
	b=Mk5eWpIJGEvmLyv+GqTBx65Z1p1ZyMXUjwbBajS+3W+SNbLWle0YHlK1EbRDvJJ1ilM8
	 l+9jdQZd8kl3m7BF7nkvGWawe8nOGr0TIDSzarcJGk8b7SSspTSNur5S2jfBBBCdgXfXy
	 Ic0Y+RlwN9swdLXJdwSDRYCDSVzPgRwjViZ1iM7DRHCjOnwKZXVHCICQcEX+yg35YLJzR
	 3vhF3+5F/QrN4wbgGRRhPNKEosl7LlbCG5BGXEqf/n2OrHFlfbeODty0RuuzVhehVMNVm
	 58UEZYAOAuLTl+JYXdEYYwbn92lnCCIdXt1g4qUSRXnNlYowNHqblFCK2t/ZuMh8GLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=igEVNZlt;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 621B5606A31A
	for <linux-sound@vger.kernel.org>; Sun, 20 Dec 2026 14:44:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 621B5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=igEVNZlt
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ec860521d9so2860003f8f.3
        for <linux-sound@vger.kernel.org>; Sun, 20 Dec 2026 06:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797777886; x=1798382686; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QiVhCGoJwJqHHU9//L7EJxy0PkvL/+hjL6qWdn2kHcA=;
        b=igEVNZltRZHwEt7yZmQAnQU4K2Qxu0nY6nxnV7exRC+9AJROoFqFfMeLQQlC3LNX/K
         SKhYRafqBZoQQRR5FiZubiGKN+BRu2tHozYFMzMl1TKph7WS4bAWpHZtCgwyh1GLVSeW
         xKtaONrc2epl4bV4JbmUde9kw3++b8xS1196aSH8MX7BXxI6w2OZbL93VWz6tDEY/wpO
         D1SiYisTMbtBALyGHmMqtI1IJv50nwnxe8t9qXMOnebnV7+8/D1+a0vIPDM/VCA43FTe
         qpyQeNkhhPjPBStNZDy6wn9HoPsShbwrsd+9K6HlMs26GZ9w/EH9KwQkkloQkYK/4+JP
         sN5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797777886; x=1798382686;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QiVhCGoJwJqHHU9//L7EJxy0PkvL/+hjL6qWdn2kHcA=;
        b=DNAE1UYMHv1Z5gyqfYihGh+J9/G5ucQIuYMOvOoP//A0TvKhDPIt2plm13hVcV+PGC
         3ty9cJQRCNuCQBDEM18pUvHMPWI62F2vjPLAX97dj7aaSw8XFSF+nEvHcVBe7BjRpiVr
         aBYRvra1efy3RAb787bY0syMQjvSnor4jbVOBc/HysZc4RkFzkDCCjSku1dVtOduDWKN
         SDNx5LHnHIfkM5Og1RQ16GjFYui05iwoj1tDgrjiNqS46/1ujZYZ5/pYHMnTwqD43Ylb
         4vUimR9tOt1lxxXM7FP0HWUPJTmiCeu6n0qhtUzqhI4HZhJ/rrSGa9BO/3qmW7hXFCTp
         3Brw==
X-Forwarded-Encrypted: i=1; AL+hErH3nc8Y3Dxl67dqG0VY/5ppPTSPX4Dm841h/dMiJZo7tSFWT+wyraukBWzW22pX099at0N34hD/O1pibQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEHw7fT8nkuyvq8eyLKc48XEiqQ7ykRSwSPpMofkJXi3ke7uOGz
	WbINvlVkqFTb5Vk5w656rziKDyKrSaFH2j7M60MWIkDW2CeR9beN1HskbbC9IO+kj4k=
X-Gm-Gg: AZFdTZfMbiy7BkKgJHzugQ+ojzER9uwnpkXZEfrHY4z2GOL/QULWBrZyVqJ17qycsle
	/gLwUuLmp/xtLVb0MMyho/shVlUXjavOno4dd21TokObnLTaX141nHdITAvQSCHeGH3t8m6h+N1
	bWwpn2g+nihcTaFYYl/iMVx3yNCvXQWU0WAQZo7xbDfO3aCYu4L4TXiLJZe+SgRRF0V/TKuPxQz
	CiyKOaypmyI5abX0ziahaeHXhxEnDA6VbDNhDI9xDOJerNUTaPlOcjasxaAVFjDsQm4CHWXvD6f
	i3GCttKGoJtjqbkvIeUomex3vCrz3aO4tDkXYAG+299hsNh6x0OLiyqL2o2TdeRHCS0V3PEXTLF
	sbc/VxRqqOKlXV5TtwHF9ySVzmzc1gyUHb+ywYYJ3PthJlz1ImXQq/d2cK1tkkFOlq1Xvcn4J5L
	P/LhycHOvBzMkeWT4tLUt6W/3d2o0ADe92V8RESPQzHTt1JS7LkdGeO5RDA7HEzo4UufpZAtTzi
	4KiTbw9sz8EU1rog8n4QWKLlgDxhHffwdQOWpff+dfWp/R9v+I96usBfMyj302q/xumHxJfSdWy
	ImTUG+Js36w8C/goZveDvDr8AIGjrg3H+Xe7ck38mos4nTpwtRD3EjeOJkRZoFvxtiXtOw==
X-Received: by 2002:a05:600c:34d6:b0:4bc:30d2:eaba with SMTP id 5b1f17b1804b1-4bdb24f089emr79769485e9.3.1797777886654;
        Sun, 20 Dec 2026 06:44:46 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm117707465e9.14.2026.12.20.06.44.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:44:46 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: Valerio Setti <vsetti@baylibre.com>, Liam Girdwood
 <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai
 <tiwai@suse.com>, Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman
 <khilman@baylibre.com>, Martin Blumenstingl
 <martin.blumenstingl@googlemail.com>
Cc: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 Valerio Setti <vsetti@baylibre.com>
Subject: Re: [PATCH 0/2] ASoC: meson: audin: extend register range to 1KB
In-Reply-To: <20261217-audin-increase-reg-range-v1-0-701446172a8a@baylibre.com>
References: <20261217-audin-increase-reg-range-v1-0-701446172a8a@baylibre.com>
Date: Sun, 20 Dec 2026 15:44:45 +0100
Message-ID: <1jmrq02eqq.fsf@starbuckisacylon.baylibre.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Thu 17 Dec 2026 at 11:53, Valerio Setti <vsetti@baylibre.com> wrote:

> Following an offline discussion with Amlogic engineers, it turned out that
> AUDIN actually takes the full 1KB range, not 0x148 as it was originally
> proposed when AUDIN driver was introduced [1].
>
> This work has been tested on 'broonie/for-7.5' because [1] has already
> been merged there.
>
> A big thanks to Martin for the help in gathering this information from
> the Amlogic team.
>
> [1] https://lore.kernel.org/all/20261018-audin-v5-0-4b8cc13a1b22@baylibre.com/
>
> Signed-off-by: Valerio Setti <vsetti@baylibre.com>

Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>
