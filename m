Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798079686;
	b=CbRjWxX4Cz4tRRHEqJs4D3j8u9ZXyuh8gkvs3o5zidL6HLTpuVBZwQ5yhvhGJAdc9QMk
	 F3PmC5/25nJV1Hfe7fkxcrz0r2RSh0omSYMYYyqfOtlPoVZHjgveFHB91HdNmZ7Ev2sEI
	 mZndRcIzZLayF9hHF7C8BYA/QMDhlivRr68KTEacKEuSDMX8GgqmOZBNqkEsKpuJScDsY
	 faIgysibroGPO4x5gGU/UEaTK/KCzf1UgFNYCaAsfHGT5ekjxCQFByCrK6sObuWNErhvR
	 KNbzqO3QF+IRRJmdaNY4Cehn1nxlsGReVihol5FeLLyTrmNNRFcDlCWR5opRWs+YWvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798079686;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ue3JwOpaEES4u9pLxSgeG4xPRDgbjiUdLC6DIMJMgYw=;
	b=PZDDxQ1TgmG73FAYB+dGoamWcbM9QvPC/uvTyqvuADfhWHSNkiaaGdjoYKIWjfVMPo74
	 s5n4rDlc5L9ZRA7STEt5wVwc5C/6XdnvFbIvQUP9iSpfRy/8PBrgF9CAFCUGa/Iy+/vFH
	 vC/UvrMMxAoR3X0hHe/RfhoQCJT6hyzcBE8U1ZzMM0Yo56PAUovcY7ppLPOSPrYv4FMeL
	 XxZwJ7nvjp2yUfde5tSA4KSHd6CVHC7YVrjkFatMZ0IN4hvSR6W3Cv4kTHpPyeHV0ajuz
	 7IDIxgQE3NBrSjtn+F0FNNCZQeO9kCUH5Ay37VE/V8dIzLOx/Ak7TeWuTbjDJno73gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KEYjrKqV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78E80606A31F
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 02:34:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KEYjrKqV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42E811F000DB;
	Thu, 24 Dec 2026 02:34:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798079686;
	bh=Ue3JwOpaEES4u9pLxSgeG4xPRDgbjiUdLC6DIMJMgYw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=KEYjrKqVq+lTiw4LI3G2y8Bi3gRJX6HvSwotxupcb1QMxat3TDGEGbn65ivYi5sNN
	 Ub+IQS9mW4PICknjdfnK+6ejAXMqsau6oxq2kYuzh6zR92xTIOt9EsCyx5N/e2Vrb7
	 kVD6pX5n0bW55VttNQIrUkRD6GqIbo2/6JDhAJFS0sNGxE2DFxIYyZzBYveULtH2Uz
	 6YiQp2fuxagjSzvZ8s6hz0bgh7UXuj3+oSqvJ3U5RlT/s7f1bGCWrIppgylAwsqVAD
	 roxyeKcKUDxsIbBrVVtt2qn7YozkVpBBggXdKCpFvMwnzmFvTI7Ia3PrAY8eC2L6Yj
	 n5mUIUBx1AM6A==
Message-ID: <sashiko-outbox-286767@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/6] ASoC: rt5677: Provide a bias path for headset
 buttons
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
In-Reply-To: <20261224022004.1746487-5-mauriziocasciano7@gmail.com>
References: <20261224022004.1746487-1-mauriziocasciano7@gmail.com>
 <20261224022004.1746487-5-mauriziocasciano7@gmail.com>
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
Date: Thu, 24 Dec 2026 02:34:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: rt5677: bias_ready exposed in private struct without
  locking docs
--

commit 470ff4c905d6bef846b52af8447e139f4ad38590
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: rt5677: Provide a bias path for headset buttons

This commit adds an optional DAPM bias path and bias verification helper
so machine drivers can keep MICBIAS1 powered for headset buttons when
capture is idle.  It also serializes DSP mode transitions with bias
checks and adds a bias_ready notifier when the DSP is turned off.

> diff --git a/sound/soc/codecs/rt5677.h b/sound/soc/codecs/rt5677.h
> index e6e915453f2ef..6ce236db9b393 100644
> --- a/sound/soc/codecs/rt5677.h
> +++ b/sound/soc/codecs/rt5677.h

[ ... ]

> @@ -1802,8 +1803,14 @@ struct rt5677_priv {
>  	bool suspend_irq_disabled;
> =20
>  	int (*set_dsp_vad)(struct snd_soc_component *component, bool on);
> +	struct blocking_notifier_head bias_ready;
> +	struct mutex dsp_mode_lock; /* Serialize DSP transitions and bias check=
s */
>  };
> =20
> +#define RT5677_HEADSET_BUTTONS "Headset Buttons"
> +
> +int rt5677_check_headset_bias(struct snd_soc_component *component, bool =
repair);
> +int rt5677_add_headset_bias(struct snd_soc_component *component);
>  int rt5677_sel_asrc_clk_src(struct snd_soc_component *component,
>  		unsigned int filter_mask, unsigned int clk_src);

[Severity: Low]
Should bias_ready be exposed through a component-based registration
helper with its locking constraints documented, rather than as a raw
field in struct rt5677_priv?

All other exported rt5677 helpers take a struct snd_soc_component *, so
exposing bias_ready only in struct rt5677_priv forces machine drivers to
reach into codec-private data via snd_soc_component_get_drvdata().

In addition, rt5677_dsp_work() invokes bias_ready while
rt5677_set_bias_level() synchronously flushes dsp_work on
SND_SOC_BIAS_OFF under card->dapm_mutex.  Without documenting this
constraint, a subscriber calling rt5677_check_headset_bias() or taking
the DAPM mutex from its callback would deadlock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224022004.1746=
487-1-mauriziocasciano7@gmail.com?part=3D4
