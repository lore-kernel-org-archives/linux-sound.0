Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798590617;
	b=AwPSA3MadQMdKHgrKEbRGYKJMXdwGFVoidYG8baS2LAAmplwEsptj1GxYZ0ChG3JNU3m
	 bvGRRBkkfadFkV4TevkwRhkGPpxTciYo+EeSP26IK2l8vf1WC1JMt9wjCGJ+Lqe+uwFFI
	 daPXH4gVU6yrA5fy2JCQmmg0HwH8FVw5YiBQjewnYeA5zT/yItcy/Btjp/WsvzjCbyCqo
	 1J/SPb+qw6TCmcF/NKoGae0xH0iKCDVaO1ggQ7JTJQwqi3ElRICE7x6PZy61B8+p9lH+G
	 s5tUtyRD1LQ+cMZhstqqpU7j74y6BYEHrOOV5XV9Z9Mv8uE4sD6MbsHcoqSA7WvVomw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798590617;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=d4UOMiJFqfifOmWToSgzzKbQQsyvQQFwZOBl2A96gJY=;
	b=o0SUIb5mxazAD0lPoYNAndndCNHUPuXO7EezzeibhRMNR7TX46nbaTQSVFuvg/yor5bU
	 ZUL7YTm6GZ4RfLZy4GsBvNPmlAPVHaX07pmHVUDiieYUSCuVhgG9/8SrTQM1gCtEhudAW
	 19YpojnIsO1Y3z2ALSCh8nw6+ceLwzrCqKeV+Lv8OlBHR+TQ1K0+3XxFcDyPhBPZyBDi8
	 aKoRV1F2+WFmkrv9NHPE2Bq/UcwdKezzqj7iJBa8xsNP7kcC+/T5FT6zGEuF/sdByP6SE
	 6cV7FKpveESl4QpGnpd/jIHGXtFTFMR4NDGNb33SFyEmb09+EoaCZZcyKInYwlXWYIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CSjmZcC6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6C1E606A31F
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 00:30:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CSjmZcC6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BC631F000DA;
	Wed, 30 Dec 2026 00:30:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798590617;
	bh=d4UOMiJFqfifOmWToSgzzKbQQsyvQQFwZOBl2A96gJY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CSjmZcC6IeplzAQtdikDmSKj6Z2mOe4+KAb+9wXOib8sTYOOocC/kiEb91smPVnGP
	 TEi0xvGmU0WHKCRna8SvmdnbMBT7IdEHb8yrwtOfNUXwOHG8SECLvlGquxBEO39j1l
	 Q+1XdN38XeU9F3owksmf7J7f8KjJ7EI0Bnjcjzs+zk8Grg13rV4afPJXK7O7JIm5ct
	 jwxDC+gcYDmoKiWDKpWgPld/c9T5eo1YU+X5+fbaS6EGpAzpRXANuwEXOLVhzlrpu1
	 wemYnBIxkIXPHv9o6yq9a2tgiTu7w9Y4vTW9PoDYj42nY7iaaETQlIzklyah9ZkbBn
	 FJfpnGffRz6ag==
Message-ID: <sashiko-outbox-292196@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/5] ASoC: codecs: extract common Awinic base library
 from aw88395
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marco Giunta" <marco.giunta@linux.dev>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261230002133.21595-4-marco.giunta@linux.dev>
References: <20261230002133.21595-1-marco.giunta@linux.dev>
 <20261230002133.21595-4-marco.giunta@linux.dev>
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
Date: Wed, 30 Dec 2026 00:30:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: codecs: unused SND_SOC_AW_AMP_LIB select and
  MODULE_IMPORT_NS
--

commit d0f5ded2d52200013b6b4a2fed9800f1605edabc
Author: Marco Giunta <marco.giunta@linux.dev>

ASoC: codecs: extract common Awinic base library from aw88395

This commit extracts the shared Awinic DSP read/write helpers and common
data structures from aw88395 into a new aw-amp-lib module, and updates
the Awinic codec drivers to use the new header, Kconfig symbol, and
symbol namespace.

> diff --git a/sound/soc/codecs/Kconfig b/sound/soc/codecs/Kconfig
> index 9060f4a213af6..76f23b025be33 100644
> --- a/sound/soc/codecs/Kconfig
> +++ b/sound/soc/codecs/Kconfig

[ ... ]

> @@ -680,6 +683,7 @@ config SND_SOC_AW88461
>  	select REGMAP_I2C
>  	select GPIOLIB
>  	select FW_LOADER
> +	select SND_SOC_AW_AMP_LIB
>  	select SND_SOC_AW88395_LIB
>  	help
>  	  Enable playback through the Awinic AW88461 amplifier, using the

[Severity: Low]
Do the non-DSP drivers (aw88461, aw88261, aw88081, aw87390) need to select
SND_SOC_AW_AMP_LIB or import its namespace?

aw-amp-lib.c only exports aw_amp_dsp_read() and aw_amp_dsp_write(), which
are called only by aw88166, aw88395_device, aw88399-lib, and aw88399.
Drivers that only include aw-amp-lib.h for struct and enum definitions do
not need to force-build snd-soc-aw-amp-lib or carry
MODULE_IMPORT_NS("SND_SOC_AW_AMP_LIB").

Similarly, aw88395_lib.c calls no symbols from aw-amp-lib.c, so its
MODULE_IMPORT_NS("SND_SOC_AW_AMP_LIB") duplicates the import_ns entry
already emitted by aw88395_device.c in snd-soc-aw88395-lib.ko.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230002133.2159=
5-1-marco.giunta@linux.dev?part=3D3
