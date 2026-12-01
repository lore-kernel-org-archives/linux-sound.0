Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136523;
	b=XPLKpElCHVgmQXYWd4ZI4+c8U/pmE3U2V+jV72L+ofm8dibSSH9TvOPMprjL9AOOJUWo
	 3gQpHd9bjjplcNFhW5kBt8+3+Epq68g7IwEOhtfXMomE/qCBa+Ag1zB78Tmr2cttk/ydV
	 COOIQueoLTtoZvo6eURnmqn9Nhb3xkNaD66uqcuBSLKWe3vKf92E2hyvAT57WOzdUiAjp
	 CD7CRUIIuqM3kkyyhkCVa30jWXHEY3Lz0falLiAfKKMmG+iIlLV2PpK70QJomQU0QXGGZ
	 gH4kl5aNxm5vjryOHOulWN2xymvtOMK2alg1wtm0WQLE5BoXFBhQPRrM+W1FeNb2JBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136523;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=XkywORmNV+JDYKC3nAAkd8qb6g96Mejko3Xh2fLYuBg=;
	b=alpjrR7rcTiZWJMSzWL3ubZvSzkBFikCgAhhz6Jc0JS+dxvmTPBFGZp4E7aHZpMgOaCl
	 M/u6CX1QTezmqBfBtjQ1aZUrpVqTeSf6geORK/sWhXgGjwUrL6JSLlYdg7YTurdqYG7pd
	 xNpfK6zWlJsRL5LKl5jWPVbqI/2OTh2lPYKrElO43O0FPQwlKBFtHB50O9Kw1Wu3W1Pc3
	 sSQSM2Qo/PYj9RpchuwERpIKdGYwDyJDSBPjI4JlxHitMznd/og4hCE6eszX08g4Ka+0Y
	 XJ84V8gBfiWMedXhIHbZq9k1vl7ctmWfJi4o5KEbfSqiyNWEgF/szwL8xnRxhbYfiHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TqWeR6L0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2262606A686
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 14:48:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TqWeR6L0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5B6E1F00919;
	Tue,  1 Dec 2026 14:48:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796136523;
	bh=XkywORmNV+JDYKC3nAAkd8qb6g96Mejko3Xh2fLYuBg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TqWeR6L0y++RPyDw5uTtCmIpL74coNz6zqNrrVXHb2o4JlCJQ+CVjYHYkaGIBGrSx
	 D0De5JQnOSfSJSsC265taqH3GF5suuzl84yXgmHMfHE3eWCaNP50oSovX1CHrfHl/y
	 d1WSxJ5HzfxhzC8rZn3wWTCTAMBPkMbW8aTDcRLIj7nHacjzDsAnPq0kYloY5pOY9d
	 efbAhidMLBOmRF/zuoXzcjZ+no01XVKZOndqJY8peef01KiVtRY3Nfnfys9iIik+Xi
	 r+vC+/EdloI/MfEycS73+H9BzzYEgnSFc+pcTFnjROXeEjVY+KijvLU9XIn4m02qY+
	 tYj5giKslsmYw==
Message-ID: <sashiko-outbox-243525@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: fsl_easrc: Set firmware_loaded only after a
 successful resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "HyeongJun An" <sammiee5311@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261201143357.2034973-1-sammiee5311@gmail.com>
References: <20261201143357.2034973-1-sammiee5311@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 14:48:42 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found no new issues
in this patch, but noticed 1 related pre-existing issue it does not
introduce:
- [High] ASoC: fsl_easrc: firmware memory leak in
  fsl_easrc_get_firmware() [1]
--

commit 87f601aeb8732163a051c010051d750b2c2a81db
Author: HyeongJun An <sammiee5311@gmail.com>

ASoC: fsl_easrc: Set firmware_loaded only after a successful resume

This commit defers setting easrc_priv->firmware_loaded in
fsl_easrc_runtime_resume() until after the firmware has been fetched and
the coefficients have been configured.

> diff --git a/sound/soc/fsl/fsl_easrc.c b/sound/soc/fsl/fsl_easrc.c
> index b7a429170794f..1765e46ba5a47 100644
> --- a/sound/soc/fsl/fsl_easrc.c
> +++ b/sound/soc/fsl/fsl_easrc.c
> @@ -2386,7 +2386,6 @@ static int fsl_easrc_runtime_resume(struct device *=
dev)
>  	scoped_guard(spinlock_irqsave, &easrc->lock) {
>  		if (easrc_priv->firmware_loaded)
>  			return 0;
> -		easrc_priv->firmware_loaded =3D 1;
>  	}
> =20
>  	ret =3D fsl_easrc_get_firmware(easrc);

[Severity: High]
This problem wasn't introduced by this patch, but does
fsl_easrc_get_firmware() leak easrc_priv->fw [1]?

fsl_easrc_get_firmware() calls request_firmware(&easrc_priv->fw, ...),
and the driver never calls release_firmware().  Because
fsl_easrc_runtime_suspend() clears easrc_priv->firmware_loaded, every
subsequent runtime resume calls fsl_easrc_get_firmware() again and
overwrites easrc_priv->fw, leaking the previous firmware allocation on
each suspend/resume cycle as well as on driver removal.

[1] https://sashiko.dev/#/bug/linux-55cff098-2f82-47eb-bc04-f484dfe8d953

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201143357.2034=
973-1-sammiee5311@gmail.com?part=3D1
