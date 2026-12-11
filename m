Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962498;
	b=gjb95FRBzajQEkULpfLGPB8Ea7fhd8FDe6856JDjOtca5GB1L2MVL2fDZ84LUkBUDjmZ
	 L9fyupkjcxCz4kQkjUpPgooLD5j/aQlcJsEmcuSLBEFZLJdkOSlg/oIdYyN/ozEK6Lv/8
	 XIZ1lTV8aNggNxohfbsW1WpQq5pldk+L5dp81wpSSwa08FdFHWm5IquqjcIoSyVbLZs4x
	 C8m7HMhfUJW5vBlMQ3F+XuSXny5YqFUxz6siz7zpc97Mtg8K1cDAFAJw+zwb7HEyFmWSa
	 +tqA4aEpE8TyAKGj3OgsV+CmrGUEABi5V7sqe1VS9eb5tLgoGwAJsNEkDUA+iNN0oRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962498;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xg2yJqvUYVAhwb3nvdEQo4PlEMFhWRe7zVvEkPFgyNA=;
	b=uywgdwz4eTftugIXn0gQs1xY1xLtYww+6tWtIMkMKp4SkZwiG8y4AVHwz9KjuC040jGY
	 hqN4l4BHzRulNxgknvNlYQSgp2N1n+QxHQ5CAEHisbyoEfBkkQrnuJaBjD+NYRMUgeA93
	 MxAL5d0h5J3+he+P1vEvLephAA6iCvNTORuEIFglNEP7e5rGsq47Z9MIRXTjbV+eUMO4J
	 m/nOn9wmBPBkdDB0uZKFU9gxOI3a/2hg4ZHbJwDnlFTp2bRjvvt4ZL4nyyciVOvVSLdra
	 XcVr+qlEe4WlgOmR/aHjstalH9F4RD1/2qJRGd2ymhNOi2Gf0H35nMo9gX2kxdcs9NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MbsuXvkW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6E20606A31A;
	Fri, 11 Dec 2026 04:14:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MbsuXvkW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 422031F00A04;
	Fri, 11 Dec 2026 04:14:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796962498;
	bh=xg2yJqvUYVAhwb3nvdEQo4PlEMFhWRe7zVvEkPFgyNA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MbsuXvkWUvbuAcDZhRRUbCO/mnfJNo+TrYJps8JTBqVHx2qMK1dvHv5emZZvuxzA+
	 8Jxz3Qnp2hPDRtOfuZrt7rsKRZiKRWWi5uHceQLRn5kh2C95IkOdUdEP+F/tmyJiB/
	 BILNOSW1glkzRNuVy5YnYKw5k5bWFlYt9R/l5Nd9bdFsm4rQ/bjbCHrquyA4mH5WZE
	 JFfxj2iZQR6IcR1BNia2nfRmsH+dZqR6j+oH+K/YS2BCT4h2xIeQkkcOo5/nTMzVo2
	 LFUg60AjDWHk1JGnyCqAlEbqY3d+Qj0lko4BzXrQj5lz35+HzNJWguAOKnp5LqxM3u
	 Zcs8PhGAbbHlA==
Message-ID: <sashiko-outbox-262561@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 04/10] ASoC: codecs: aw88461: drop the FW_LOADER select
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211035836.2233433-5-xiaqinghuan@mail.ustc.edu.cn>
References: <20261211035836.2233433-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261211035836.2233433-5-xiaqinghuan@mail.ustc.edu.cn>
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
Date: Fri, 11 Dec 2026 04:14:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: aw88461: dropping select FW_LOADER breaks probe via
  stub
--

commit 3a09e4973a3ddda0e1027b237ccaab220684c442
Author: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

ASoC: codecs: aw88461: drop the FW_LOADER select

This commit removes the FW_LOADER Kconfig select from SND_SOC_AW88461.

> diff --git a/sound/soc/codecs/Kconfig b/sound/soc/codecs/Kconfig
> index f4f21560e5a3b..9d8a35405c92d 100644
> --- a/sound/soc/codecs/Kconfig
> +++ b/sound/soc/codecs/Kconfig
> @@ -679,7 +679,6 @@ config SND_SOC_AW88461
>  	depends on I2C
>  	select REGMAP_I2C
>  	select GPIOLIB
> -	select FW_LOADER

[Severity: Medium]
Can dropping select FW_LOADER break aw88461_probe() when CONFIG_FW_LOADER
is built as a module or disabled?

In include/linux/firmware.h, request_firmware() is guarded by
IS_REACHABLE(CONFIG_FW_LOADER) and otherwise compiles to a stub returning
-EINVAL.  With CONFIG_SND_SOC_AW88461=3Dy and CONFIG_FW_LOADER=3Dm (under
CONFIG_EXPERT=3Dy), the driver builds without warning against that stub.

Because aw88461_probe() -> aw88461_load_profile() requires
request_firmware() with no fallback, probe fails with -EINVAL before
registering the ASoC component and leaves the amplifier unusable.  Keeping
select FW_LOADER prevents this, as FW_LOADER has no depends on constraints.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211035836.2233=
433-1-xiaqinghuan@mail.ustc.edu.cn?part=3D4
