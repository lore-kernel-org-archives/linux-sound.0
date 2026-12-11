Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995263;
	b=vUmVDgaKRjBLy3aRkRLcI8ASooiOz/csxNHPqJx/bSM0zpC1Z2L75nlJoByK9chHjTLm
	 pBHGK43t7wJbQ+wa9p4mQG8uvfX5Rg+kGWxCGA71lVJPuTQ5zIEemOgSZISM+LHljZnIM
	 eQC2xiotf/EIue7VIM7CtnrcIiGyuyrMe+6Yw67wMqVOWlOnblHezEPIcPdjcFu5+OIMg
	 u4HOM8T9ZBcyVM4aXqL0i/no7eNu5kN3F7G/y5/gnui36ZSjdZBmgky3tTvLADGXAwi2p
	 8AR0sIfadSJrJI6qk4QOEXTH50mAIgOYJptwEOqS9xi/fQ85ycxQzOQ32T6gSZv6IjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995263;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RnyvvpMC0HPgjDAkVI5PIlHWROVuY5nM+hdnbYy9zvA=;
	b=mhdJx8+wXUSAvAMz+JJe5/R8y7gRGxlAFoFxBRkjuB7YN+RtOZ+jlHEuhQHPKfM/nnNU
	 jmrmIqcXKVotDbvWeyTd/BU8RKsrcqmNYZjUEWdOD2IHclIYjDLZmZnGSdfxieReR5Aev
	 O6AmeNJZ+r78sCKd/ghuIRphp+cd8xSbYHbNA7x80Ac1WYRRAByyirPYQWO1rNXoDZ7TF
	 nWoG0JBHQ2ApdIEz6DgOtdBDzTb6S3R9ly4vnK6YKJmtzU1IkB4clR6xIkOKMcnRcnmz0
	 W/SCyAOH/RLmphyuNF8Jzt71Qk23cRO9Xod8tRXhKxpmVU0ZM4zNi4hawuhPJeHBiHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QknY1kJu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C279606A31D
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 13:21:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QknY1kJu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 019C31F0092B;
	Fri, 11 Dec 2026 13:21:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796995263;
	bh=RnyvvpMC0HPgjDAkVI5PIlHWROVuY5nM+hdnbYy9zvA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QknY1kJuAm+A4B80gfs7PbKqdFnIeyLdWtykPdxv1SwbwHl4ynPJZYDxFs8k8XRc6
	 iTDBKbjUy5yGt69XW+F/DgEeMKpVEAv2kCbuFmimauJuNQYO+T81gzBMwkkmo9FrNj
	 8T5Xq0Aj3oUHttQHTIANXJJLTAQaQK2sn4fGIXSks/Fxwm4BPoDSbr1+a05j3jctsi
	 pi7aqnlz//2FR5darMuecv55oXMXL/rXloo+TKcu35vR7lQ1aI7Qer6GkoIwW9GjaG
	 tqvxuR3RMBQ53Lynm9QqKnpORludLU262zFfAyeVVFYrQOHnHpuoU9qqZdb16GHPUl
	 xpWH47pHDr9Mg==
Message-ID: <sashiko-outbox-263491@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 15/15] ASoC: mediatek: mt8901: add Kconfig and Makefile
Reply-To: sashiko-reviews@lists.linux.dev
To: "Trevor Wu" <trevor.wu@mediatek.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261211100320.55882-16-trevor.wu@mediatek.com>
References: <20261211100320.55882-1-trevor.wu@mediatek.com>
 <20261211100320.55882-16-trevor.wu@mediatek.com>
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
Date: Fri, 11 Dec 2026 13:21:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ASoC: mediatek: mt8901: undefined SOUNDWIRE_MTK Kconfig
  dependency
--

commit bc485c68a03315791c77a8cbcfef4b0e94fc8a51
Author: Trevor Wu <trevor.wu@mediatek.com>

ASoC: mediatek: mt8901: add Kconfig and Makefile

This commit adds Kconfig entries and Makefile rules to build the MediaTek
MT8901 AFE platform driver and its legacy SoundWire machine driver.

> diff --git a/sound/soc/mediatek/Kconfig b/sound/soc/mediatek/Kconfig
> index ff2869641a35f..b294f85487373 100644
> --- a/sound/soc/mediatek/Kconfig
> +++ b/sound/soc/mediatek/Kconfig
> @@ -418,4 +418,32 @@ config SND_SOC_MT8196_NAU8825

[ ... ]

> +config SND_SOC_MT8901_LEGACY_SDW_MACH
> +	tristate "ASoC Audio driver for MT8901 SoundWire machine"
> +	depends on SND_SOC_MT8901 && ACPI
> +	depends on SOUNDWIRE_MTK
> +	select SND_SOC_SDW_UTILS
> +	select SND_SOC_RT712_SDCA_SDW
> +	select SND_SOC_RT712_SDCA_DMIC_SDW
> +	select SND_SOC_RT1320_SDW
> +	select SND_SOC_CS35L56_SDW
> +	select MFD_CS42L43_SDW
> +	select SND_SOC_CS42L43
> +	select SND_SOC_CS42L43_SDW

[Severity: High]
Should this depend on SOUNDWIRE instead of SOUNDWIRE_MTK?

SOUNDWIRE_MTK is not defined anywhere in the tree, so
SND_SOC_MT8901_LEGACY_SDW_MACH can never be enabled and
mt8901-sdw-legacy-mach.c cannot be built.  The machine driver binds purely
by platform device name and has no compile-time dependency on it.

The selected SoundWire codec and MFD symbols also directly depend on
SOUNDWIRE, so depending on SOUNDWIRE (like SND_SOC_AMD_LEGACY_SDW_MACH)
makes the driver buildable while keeping their dependencies met.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211100320.5588=
2-1-trevor.wu@mediatek.com?part=3D15
