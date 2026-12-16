Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455719;
	b=pSbnknWHigaGYAq7blDIddSPRuDyLROb5dXtiu4yRNsCHWiFmlFjzqeNUnCd6zGte0WE
	 bB3MjnmKKDHl8AtxyU1Qk046XPkkdRklGD60LDGGaN3T8PiW7yZq3VWitZLbQ7iQpSAqk
	 N+Gg7YI76fYm/G64BChNKDJCNllfBdBqX8e3TBfdsywyDGt/3fqYPPZOSgyY/TP6MxupE
	 nFMDaf4Q7x52xSFqLHTedHrGPk/SDgsWGycS20UiS31ArYuGmd1BHJIIk+UNNYuPw6c+i
	 DngubH3b0QLMA9crPCzGFxaIrRF2KfcQYK/haQIu08dWZnOQtvNIzf/91bUO6AExugA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455719;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=c6XeTGVAp1kGChgOgJ1JGTTMdd+JJGFsNOBMmvaAXpE=;
	b=CCxzhUde0Re7e8PeKKxF6vZB4uJ6LCUBCL83+5/nIj5Lmk7zqGQ1DMkheqMF/9+VAyZ2
	 Oz+KTY3JHNUTCkonL5ELbn3ILEf3DATbnH36enUfj7qwQeEcaYrsr6fCffBOA98Ov4mKb
	 J5ju8WL8Gcy5VLiLJpAnFMo7gY0g+ZHaEX8X+vSWYRCqOGoTnPrNvy4+TX8GUzvXsGnMH
	 L3zb9s3HNSrZORMQGCeS6iMJYsuAYl5AhG427W0wwsPCBeJ3buODWLCgAanyiLQzmbToB
	 Niq7uG8padU6dkUmmXO6n13i4kC3jg0OZDqiNt/qDsSMyLkCTyEkCt5DlQw4ewGsVkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f8NT9gLD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A863606A327;
	Wed, 16 Dec 2026 21:15:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f8NT9gLD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F11A91F01567;
	Wed, 16 Dec 2026 21:15:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797455719;
	bh=c6XeTGVAp1kGChgOgJ1JGTTMdd+JJGFsNOBMmvaAXpE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f8NT9gLDEB1+1/Ncy6y7cjvHCo3nR92YilfuKY18f9wWzVo2hvB7WvXWGkFPQkR4T
	 1lJAS+9xtr5lkEtmTVaaXGL2aESq9JK8Alby2cOXOuB2cxcdpQtISiGmvuI26PN5Fm
	 cOnnSk0SAeFpeZexca+yHm/Y3IrLg2j1f5PiPI1QLPGDg4z2LrMeZDnI0dZmlBlJcq
	 QU3qtID9OR6OIWkBCKTmWYOamq9YUM1eewRW9c7vtn/OH95sr/93HX9zWmUzYnDn6U
	 bm5FJlDYahyWSKTMHspNQ2GKHGiwmILN/2zcnDh/w0lGJoIsCSOao/ASE9k7fKPHQk
	 1p9d3PRC3eqPg==
Message-ID: <sashiko-outbox-273915@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 02/16] ASoC: mediatek: mt8192: Fix the AFE unbind and
 rebind
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-aries-audio-v3-2-d756b6ec56c3@yahoo.com>
References: <20261217-aries-audio-v3-0-d756b6ec56c3@yahoo.com>
 <20261217-aries-audio-v3-2-d756b6ec56c3@yahoo.com>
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
Date: Wed, 16 Dec 2026 21:15:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: mediatek: mt8192: double suspend and RPM race in
  remove()
--

commit 98844db869c7c681d96656cf247fc56d14d291c2
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

ASoC: mediatek: mt8192: Fix the AFE unbind and rebind

This commit removes the pm_runtime_disable() and
mt8192_afe_disable_clock() calls from mt8192_afe_pcm_dev_remove(), leaving
only a conditional mt8192_afe_runtime_suspend() call when the device is
not runtime suspended.

> diff --git a/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c b/sound/soc/media=
tek/mt8192/mt8192-afe-pcm.c
> index d8d75b0b8bdcf..c3ff1567bcb6c 100644
> --- a/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c
> +++ b/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c
> @@ -2306,14 +2306,8 @@ static int mt8192_afe_pcm_dev_probe(struct platfor=
m_device *pdev)
> =20
>  static void mt8192_afe_pcm_dev_remove(struct platform_device *pdev)
>  {
> -	struct mtk_base_afe *afe =3D platform_get_drvdata(pdev);
> -
> -	pm_runtime_disable(&pdev->dev);
>  	if (!pm_runtime_status_suspended(&pdev->dev))
>  		mt8192_afe_runtime_suspend(&pdev->dev);
> -
> -	/* disable afe clock */
> -	mt8192_afe_disable_clock(afe);
>  }

[Severity: Medium]
Can removing pm_runtime_disable() here cause mt8192_afe_runtime_suspend()
to run twice and double-disable the AFE clocks?

In mt8192_afe_pcm_dev_probe(), devm_pm_runtime_enable() is registered
before devm_snd_soc_register_component(), so during unbind
__device_release_driver() runs mt8192_afe_pcm_dev_remove() first, then
devm_component_release(), and only after that pm_runtime_disable_action().

If a PCM stream is open during unbind, mt8192_afe_pcm_dev_remove() sees
RPM_ACTIVE and calls mt8192_afe_runtime_suspend() directly, gating the AFE
clocks and setting regmap to cache-only while runtime PM stays enabled and
runtime_status remains RPM_ACTIVE.

devm_component_release() then waits in snd_card_disconnect_sync() for the
stream to close and runs snd_soc_dapm_shutdown() against the cache-only,
clock-gated regmap.  When the stream closes, soc_pcm_close() drops its PM
reference and triggers a second mt8192_afe_runtime_suspend() call.

Calling pm_runtime_status_suspended() while runtime PM is still enabled
also races with concurrent runtime PM transitions, which can run
mt8192_afe_runtime_suspend() concurrently or leave the clocks enabled on
unbind.

Registering a devm_add_action_or_reset() callback before
devm_pm_runtime_enable() would ensure the fallback suspend runs after
component unregistration and pm_runtime_disable_action().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-aries-audi=
o-v3-0-d756b6ec56c3@yahoo.com?part=3D2
