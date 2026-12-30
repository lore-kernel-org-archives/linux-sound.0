Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798590845;
	b=xgVDNOsBic8dhKxc6ixL25+K8unLW72IrAMtFBdcuQgtWtlzN3W5JAyTBlosW9YnGM8V
	 MGDgOk2kUmIW5rVIgpZ7IhUBTqg9UlG8lmKgypQkZ8Sk5c5mBNHuVJFuRcDnNHa2fECk1
	 igTgE/OilW6q5Wqn21KL8kdt9QUnPS5PIG5shB1apdRRNYTlU+RVUJ7Bo5ooxqUhOV1Vj
	 dHqDmo4ZiyOTXZndlRDeAek3OL51qLFeJEqPQHziVAElRyLDvxc61hm5JcEl91JQbNdyx
	 O2CbzDdJvVCHOXTROVEWVbAcXlOjmaRiuw/sn7THBR6Agt/M+frHYC1RJP16SCthCRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798590845;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TRBzcP1ogzXNLJTeHAWjp5yPUDH6LD93RI++b6Q4V+0=;
	b=EWwaYJV3pG+RdTDH9tHcB+imbCqGmnsaqz9FGLlPvXbsuxlw6nYqdkEsreKaiaSgwpSw
	 eofYSCE5MX1Ri/4FJFE7XcT8H+4/nPS2q+eNeRKM7j8VwY9nsx2Ov8+6RVgW/dcoqpPXx
	 oKqiG0GZ24zO4H3te8pT2sATEqJaD7NlaYCnLHdsBpKPxPep5wWW1HuRCDrMKHtoVRsYe
	 aUQdfwYpH7IPa9ALkP/ZQ+1wfVKaXyhqj+VGioitnN039yfwJGpNeroZSWLDprFvE8vpa
	 VubeH8ekcFPUp2hyoq7dAq9HUW9NcACXNU0ZPY5dDeaW/ZNcdafcOA9Ol5gGK6844tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="g55/6uxy";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9E5B606A31F
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 00:34:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g55/6uxy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B71F1F000D9;
	Wed, 30 Dec 2026 00:34:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798590844;
	bh=TRBzcP1ogzXNLJTeHAWjp5yPUDH6LD93RI++b6Q4V+0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g55/6uxyg72VuTqccolHacyfyV/d0tlld+WJAWsPZMXcCOCVD2mENqSRIl8aJEjZv
	 UNDZkdqJHvoMHdTwH08L+SsuF44mrgsRcXS32wDaRPG76SQLl6pItsk6AzMY07Ug8B
	 Vx6TMEX5qAkZ0lsf7gwuXbJMp8yaW1YiVjRGR1OKLDX0FJEH3kIASiBoKMeqm02StG
	 PnQ8KvYt+gYUPt8ET0qaYugVVhoVDe1UYvrABBvDn84cVaD8vrdcnYF2zad/yHc6WI
	 YGeeOxaYRZLLq9cmXzsG/kxRtlcTqvt6mmLhYtEbBeJEHw7yvxMSuvHjxiwFsyJOcj
	 UZC3XquBIJvwA==
Message-ID: <sashiko-outbox-292198@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/5] ASoC: codecs: extract common Awinic firmware
 library from aw88395
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marco Giunta" <marco.giunta@linux.dev>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261230002133.21595-5-marco.giunta@linux.dev>
References: <20261230002133.21595-1-marco.giunta@linux.dev>
 <20261230002133.21595-5-marco.giunta@linux.dev>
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
Date: Wed, 30 Dec 2026 00:34:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: aw-fw-lib: drop unused SND_SOC_AW_AMP_LIB select and
  namespace import
--

commit 8601c7df72cc5cbb4b34d172c9c6965a4e6f4be0
Author: Marco Giunta <marco.giunta@linux.dev>

ASoC: codecs: extract common Awinic firmware library from aw88395

This commit extracts the shared Awinic ACF firmware validation and parsing
code from aw88395 into a standalone aw-fw-lib module and switches the
Awinic codec drivers over to the new SND_SOC_AW_FW_LIB Kconfig symbol and
aw_fw_validate()/aw_fw_parse() helpers.

> diff --git a/sound/soc/codecs/Kconfig b/sound/soc/codecs/Kconfig
> index 76f23b025be33..9b108ce5fcb78 100644
> --- a/sound/soc/codecs/Kconfig
> +++ b/sound/soc/codecs/Kconfig
> @@ -668,6 +668,11 @@ config SND_SOC_AUDIO_IIO_AUX
>  config SND_SOC_AW_AMP_LIB
>  	tristate
> =20
> +config SND_SOC_AW_FW_LIB
> +	tristate
> +	select CRC8
> +	select SND_SOC_AW_AMP_LIB
> +

[Severity: Low]
Does SND_SOC_AW_FW_LIB still need to select SND_SOC_AW_AMP_LIB?

aw-amp-lib.c only exports aw_amp_dsp_write() and aw_amp_dsp_read() in
SND_SOC_AW_AMP_LIB, and aw-fw-lib.c includes aw-amp-lib.h only for type
definitions without calling either symbol.

Keeping the select forces snd-soc-aw-amp-lib to be built whenever
SND_SOC_AW_FW_LIB is enabled.  The matching
MODULE_IMPORT_NS("SND_SOC_AW_AMP_LIB") in sound/soc/codecs/aw-fw-lib.c
also emits an unused namespace import in snd-soc-aw-fw-lib.ko.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230002133.2159=
5-1-marco.giunta@linux.dev?part=3D4
