Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318879;
	b=5fTOXmHVv+tFdy9NDIexr/rp2y5K56UZ9JojUw2EGheq8YsSGur0X26vz/2OAUAfyRkc
	 mdq2NEJUxlJAQHMVatBhhkPOFIOi+eT2+jzmqHs2FdbjNOnkpBrVavzkI/K9mVUyJCgop
	 +SDrKSPmUrWIc8t0aPre66iqbu31VcrA7X6gUFuS+CnuSeS5tp1EkWZfFzaG3/BZ1PEz5
	 /TeSQ/E0QsXqKmhBOW0bwDpo25pNUrCXZN/ILGlwY27elvHS7fhovYXhqIiZeig3E8bY3
	 NtrMV7VhFfKx6TULCcKgeTqRg0DFQq72Eit3OjpRHedG0P/qUhtE/M3TpyfmKxOm45A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318879;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iBI3cPANOabwokZ1gAhQVlwNlNh6ahJzUldp7qAy8hk=;
	b=gwPlK8Aail04yPTBq0bZcw3w2tFZ/yqO8xnUMmY1tSmAYSQY1wRTNGPUJ8I2RyCY2rQs
	 vZfTj2uy10ZjZfzYOFWcZCSbqzIhgm5B4tVRhWmbEPCjFKmVMsGWIIATelTpwNINVswcX
	 GGPS53hMA5nO9ZmLPA1rKHlOBw8FKK6buOF4c2XmkcxS6bcPTDrn8+nMDbFRZRTIozFSs
	 bnnNI47aGpKw+bgqD4XEAecuhe2BFi7ugXBlWZU4Y7FEZ5oP9t0CSqdWsS0KxeaJVoVuq
	 wn/17zKMdmGkfuT0wUCV2nq0HQ4ws4tyu915CJVijYHOoN72gpJ/CpbYUaGu8eLcaAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dNj8vYDz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25A28606A31F
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 07:14:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dNj8vYDz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D02171F00936;
	Tue, 15 Dec 2026 07:14:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797318878;
	bh=iBI3cPANOabwokZ1gAhQVlwNlNh6ahJzUldp7qAy8hk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dNj8vYDzrb8dmDo5OARKZ7pdFGBKJ/ZgTM4fjqSd0ff4IQUEdwyQ8jsdCyH9odNQv
	 XFTFcyWPqicuuk7aw+cfCUobMt+bXYbY2pbnXYOALOTF1uwGdtd6BQl3r1OCD3qexM
	 x3RVODeDSVKjGfK8dwMsDrUStYQ14vyik7M2m7a5ND8Kp6fW6G/18Jp2HSzHDXgr/U
	 S1TQxcDrOQdLlVomrYh5xGv+TxXe9XMYqTixu16zlOcrLCM9FcPQYILeYgWCIQdHCb
	 KoIi94kbgXpBjjVgbWC9D28xI8SGBCmcUWdeQeF4mjDtToKPTJxCzrj5o7xUTdQb1j
	 JEq1cCsH5yHFQ==
Message-ID: <sashiko-outbox-270116@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: amd: acp63: add RT721 SoundWire machine
Reply-To: sashiko-reviews@lists.linux.dev
To: sravisar@amd.com
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261215070644.2292841-1-sravisar@amd.com>
References: <20261215070644.2292841-1-sravisar@amd.com>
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
Date: Tue, 15 Dec 2026 07:14:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: amd: acp: SND_SOC_AMD_LEGACY_SDW_MACH omits
  SND_SOC_RT721_SDCA_SDW
--

commit 9641631e7dd36a645d52087cf7ccbfcbf29682af
Author: Siva Subramanian Ravi Saravanan <sravisar@amd.com>

ASoC: amd: acp63: add RT721 SoundWire machine

This commit adds an ACPI match entry for ACP6.3 platforms with a single
RT721 SDCA codec on SoundWire link 0, using the amd_sdw machine driver.

> diff --git a/sound/soc/amd/acp/amd-acp63-acpi-match.c b/sound/soc/amd/acp=
/amd-acp63-acpi-match.c
> index 4f448c711c2cb..5dd257fbe54d3 100644
> --- a/sound/soc/amd/acp/amd-acp63-acpi-match.c
> +++ b/sound/soc/amd/acp/amd-acp63-acpi-match.c

[ ... ]

> @@ -533,6 +572,11 @@ struct snd_soc_acpi_mach snd_soc_acpi_amd_acp63_sdw_=
machines[] =3D {
>  		.links =3D acp63_rt722_only,
>  		.drv_name =3D "amd_sdw",
>  	},
> +	{
> +		.link_mask =3D BIT(0),
> +		.links =3D acp63_rt721_only,
> +		.drv_name =3D "amd_sdw",
> +	},
>  	{
>  		.link_mask =3D BIT(0) | BIT(1),
>  		.links =3D acp63_4_in_1_sdca,

[Severity: Low]
Should SND_SOC_AMD_LEGACY_SDW_MACH in sound/soc/amd/acp/Kconfig also
select SND_SOC_RT721_SDCA_SDW if SND_SOC_SDCA?

On AMD-only builds with SND_SOC_AMD_LEGACY_SDW_MACH and SND_SOC_SDCA
enabled (and without Intel SoundWire or SND_SOC_ALL_CODECS), the RT721
codec module is not built and amd_sdw defers card registration
indefinitely with -EPROBE_DEFER.

SND_SOC_AMD_LEGACY_SDW_MACH already selects the other codecs used by
amd_sdw, including SDCA-dependent ones like SND_SOC_ES9356 if
SND_SOC_SDCA.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215070644.2292=
841-1-sravisar@amd.com?part=3D1
