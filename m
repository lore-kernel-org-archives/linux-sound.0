Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395604;
	b=S3FQ42anlhGb9YdjrCABuHI1DTLz+1pvgztN82hpAHrWYcwWqfVq9JLQ+ndm0nPbPkAL
	 zDG9tF3ZktzNgOLHxmfIjVA/b+iyDAWOlOfj8OF8xBftzhsvmX7erMN859Ytk2wDW1YcU
	 yzpqlpZhuUxqDKycdpt15aZoF7T8zusVR+wdlSjB0AzjUG/1dosYQFtd9xfThdtA9y2Td
	 5LgkKZyfPBlbVyF16l6SDkpp5RPYqsETtb+sz2vadqZN/S6duPbmvUEpVA/s0Ukri/kUM
	 D5SB2fQDhZZXDK8i3rthVMMqPwd1qlm2UsgMIw0VeAsUhxwe4u0tXD1p2UaZoaT7Uvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395604;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Nne/YQrD27L6+UgYxf4+HOOn/QeL7xQjr3Djcf7uyaQ=;
	b=4Z2Rjvmaw3T6+uMal59i68Ev+Y5Tf5yKCyEKYc1rDX/ySQ7m2I5AtdJ4Ye4nYLJAOxUJ
	 j/a267O1LItJQSqza4Jj+GxdAFcj7NcS9JFr1VTAyQPKBmrcW+VRMm7lgEwrcI4YFVnVS
	 3kXJ5xCb2MSIQyv405ZpycVsrgTGPTKjcpEEb62SPID/cPSct/keW31iJtteysWllGO9g
	 bBnxOirHcugD9G/s4nyt1+rgbLS51NQA/zL97UaLKtnjQwuWeokihyF72xfHcGTYm+uzV
	 dzeoUmS0NkgZfQOw+AcjugOOis3LuTBkGRsy5ihQxGIH3FvsRJEFD78K5PZCJAGNZZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RR9XW6Qz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40147606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:33:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RR9XW6Qz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE21F1F01562;
	Wed, 16 Dec 2026 04:33:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797395603;
	bh=Nne/YQrD27L6+UgYxf4+HOOn/QeL7xQjr3Djcf7uyaQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RR9XW6Qz3cZjyksHspdNtSTjHtWbiSHsfBqIovXCx0EsDkC00CtsZKFh1QXF+MvjE
	 GKJbJg2aRaELkmARVwu9KbRBjbXbzwhFEyj7ivn+DZm6Av8paetzLsifENDSS/TitR
	 /CONuVocK+atdgNhEgvbbHFMlUElAQugMoE+0tttUJ0pGhBzqAIGyLi4hfc3+mzSz0
	 9LP6TLv7447VSEKHeZBy/lOHES0fjoDeByYRgC/w2ZsYV8KBnmgVGlS5syKYeipwMW
	 gH3VTQ9hMDysefbichSs9Msltk7CcwysaSFfppO3XUZiEzleZYI3UEnpgXHcBf01Q4
	 n+DwqDJ2vf8bA==
Message-ID: <sashiko-outbox-272077@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 20/26] ASoC: soc-card: add
 snd_soc_card_driver_of_parse_ignore_suspend_widgets()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <8733rxzwfr.wl-kuninori.morimoto.gx@renesas.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
 <8733rxzwfr.wl-kuninori.morimoto.gx@renesas.com>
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
Date: Wed, 16 Dec 2026 04:33:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: snd_soc_card_register() omits copying
  ignore_suspend_widgets
--

commit 569c56412a35e0f06fd5f8da0191d121dc302905
Author: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

ASoC: soc-card: add snd_soc_card_driver_of_parse_ignore_suspend_widgets()

This commit adds snd_soc_card_driver_of_parse_ignore_suspend_widgets() to
parse ignore-suspend widget names from Device Tree into
struct snd_soc_card_driver, and marks the existing
snd_soc_card_of_parse_ignore_suspend_widgets() helper for removal.

> diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
> index a31f5e7934c75..572c86a38fb65 100644
> --- a/sound/soc/soc-card.c
> +++ b/sound/soc/soc-card.c
> @@ -1955,6 +1955,45 @@ int snd_soc_card_of_parse_aux_devs(struct snd_soc_=
card *card, const char *propna
>  }
>  EXPORT_SYMBOL_GPL(snd_soc_card_of_parse_aux_devs);
> =20
> +int snd_soc_card_driver_of_parse_ignore_suspend_widgets(struct device *d=
ev,
> +							struct snd_soc_card_driver *card_driver,
> +							const char *propname)
> +{

[ ... ]

> +	card_driver->num_of_ignore_suspend_widgets	=3D num_widgets;
> +	card_driver->of_ignore_suspend_widgets		=3D widgets;
> +
> +	return 0;
> +}

[Severity: Medium]
Should snd_soc_card_register() also copy driver->ignore_suspend_widgets and
driver->num_ignore_suspend_widgets into card?

Earlier commit "ASoC: soc-card: add snd_soc_card_[un]register()" copies
driver->of_ignore_suspend_widgets and driver->num_of_ignore_suspend_widgets
to card in snd_soc_card_register(), but omits the non-OF
ignore_suspend_widgets and num_ignore_suspend_widgets fields.

During card bind, snd_soc_dapm_ignore_suspend_widgets() reads
card->ignore_suspend_widgets and card->num_ignore_suspend_widgets directly,
so any machine driver populating the non-OF fields on
struct snd_soc_card_driver will have those widgets silently ignored by DAPM.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/87v74tzwjs.wl-kunin=
ori.morimoto.gx@renesas.com?part=3D20
