Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796094404;
	b=lwWZfUXbn0DWIoxhboCyfkMJ4U4sp90UxHwXiFCbHUhwKnd980g9LnNW2PAPyUr5MqZZ
	 5T83YgmXbVH3QgmeMmtiGZq6v/FY7X++ttAj+8lMS0JnUYwT3POXdajEdruZxqEbZdcM9
	 Ht0nmxErP/YRoNKanhVT2MhnThoCWAdHu6q0HXKcNMn6UDxnYkCfo82PsKoXo5GFYafbr
	 3wNPZULLE/qrWqQF6aNLPhnX1xZcllKO7EonKtXhlRpNJnq25sdhlhqAD3aiu6k1xI24C
	 pcRBF4rzywocuuRzBzFTAuaukFT84eAOm34Hwnss/fIGlC03Ahzf/DgCZWqgMbtd1Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094404;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=VimpiMkmuViVO2zjKuh8FdwZ7SXbkKMLhm0UFlREXhY=;
	b=0JUkqrWgmvcnwA/9z+M5NqSXj1zbpKeihvYITSmeXXNrlqZ6hKZzDBS1aV+3bd6vl6vK
	 QvqJdzGqOGTMi9QjsBlEstKD7xc64c3+sO6t/EcG3oUOPbyomrybM1LvjiqdkJrs4A8r7
	 hhkw7R2Lv5PTU1MAzlbOpBMhaxBvfefykVGE1h5QF6+FuQCtFJDVjhOj6v76AgxvWULlc
	 HllNaQgSvbIF+wtzNOrrQO3TuPXiSAL+CoBA+GBeyADRuu+qBClbwYkjzHofRJ8VT0iNz
	 miJk+6r2ocIrz85AIWkmtZYTb8ahy1BOZVIpvYlK4aDpxiZPkPqP+x6w0aYX3bIXKsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=drlCOTT2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22B69606A31A
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 03:06:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=drlCOTT2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D88B21F00893;
	Tue,  1 Dec 2026 03:06:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796094404;
	bh=VimpiMkmuViVO2zjKuh8FdwZ7SXbkKMLhm0UFlREXhY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=drlCOTT2Ixyv2ZcdccyjwtTPOJSahbX4WWz2SranSTslmWgewhhQ6ShDFhmcHpgI8
	 OIKCZaiajGCF9d8e84YFYeXcw+8r3KybkvilPMlH1wh0oQxhUQRk2SvyZ9M1z275O4
	 tSPmYv2qkb01grZlOVUgf/nG+aSP1BYGxZ2OmtdejpVTscqSYRHlIuaR9KVn9+Oh6I
	 9baRlkuHjGPFcuuR+l7pPpfTX5YCQ7LQIAWxtD5ocY3cLXErrMXHQJGxfUbor3nFr8
	 UdqqyVYt6n/8SsNuSbkRXFwiFWFZ4cCROVHuY71TDquUgyfhZu8m7SFJO+H7lvX/Pr
	 e+GZMtMEp2T8w==
Message-ID: <sashiko-outbox-242401@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] ASoC: Intel: soc-acpi: add SN622x PTL/NVL
 SoundWire machines
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qianghua Wang" <qianghua.wang@senarytech.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261201025636.60506-4-qianghua.wang@senarytech.com>
References: <20261201025636.60506-1-qianghua.wang@senarytech.com>
 <20261201025636.60506-4-qianghua.wang@senarytech.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 03:06:43 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: Intel: SND_SOC_INTEL_SOUNDWIRE_SOF_MACH omits
  SND_SOC_SN622X_SDCA_SDW
--

commit 99f0bc9c69539964512c4e7f7d2e4ca6d4cc3a7a
Author: Qianghua Wang <qianghua.wang@senarytech.com>

ASoC: Intel: soc-acpi: add SN622x PTL/NVL SoundWire machines

This commit adds ACPI SoundWire match entries for Senary SN622x codecs on
Panther Lake and Nova Lake platforms using the sof_sdw machine driver.

> diff --git a/sound/soc/intel/common/soc-acpi-intel-nvl-match.c b/sound/so=
c/intel/common/soc-acpi-intel-nvl-match.c
> index 4a67f6b72fa58..4f0b4aa5d90cf 100644
> --- a/sound/soc/intel/common/soc-acpi-intel-nvl-match.c
> +++ b/sound/soc/intel/common/soc-acpi-intel-nvl-match.c

[ ... ]

> @@ -87,6 +138,34 @@ struct snd_soc_acpi_mach snd_soc_acpi_intel_nvl_sdw_m=
achines[] =3D {
>  		.drv_name =3D "sof_sdw",
>  		.sof_tplg_filename =3D "sof-nvl-rt715-rt711-rt1308-mono.tplg",
>  	},
> +	{
> +		.link_mask =3D BIT(0),
> +		.links =3D nvl_link_sn6220_184c,
> +		.drv_name =3D "sof_sdw",
> +		.sof_tplg_filename =3D "sof-nvl-dummy.tplg",
> +		.get_function_tplg_files =3D sof_sdw_get_tplg_files,
> +	},

[Severity: Medium]
Should SND_SOC_INTEL_SOUNDWIRE_SOF_MACH in sound/soc/intel/boards/Kconfig
also select SND_SOC_SN622X_SDCA_SDW?

These new PTL and NVL entries bind SN622x devices to the sof_sdw machine
driver (controlled by SND_SOC_INTEL_SOUNDWIRE_SOF_MACH), which explicitly
selects the codec drivers it supports, including SND_SOC_SN624X_SDCA_SDW
added in 32f9c551a91a ("ASoC: Intel: soc-acpi: add SN624x entries for
ARL/LNL/MTL/PTL").  Without selecting SND_SOC_SN622X_SDCA_SDW, enabling
SND_SOC_INTEL_SOUNDWIRE_SOF_MACH will not build the snd-soc-sn622x-sdca
codec driver unless SND_SOC_SN622X_SDCA_SDW or SND_SOC_ALL_CODECS is
enabled separately, leaving sof_sdw unable to bind the codec on matched
systems.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201025636.6050=
6-1-qianghua.wang@senarytech.com?part=3D3
