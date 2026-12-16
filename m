Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457099;
	b=POZV2nDE+MUPnpgx4UL5bvKMLaYO4D3m7Qnby7VhWhousmCscPeJS2MVL2Nva2kqhyP0
	 /AE4mvRJRVIyxa7efcFNzvwTno8A+tY8Mb46jaULqcz0k60zRaFd3h2YKBwXMc15dELaH
	 yfCOAAys9Z0pA0ea/gPyRlboZ9UueMCVGXnAn/dmzF/4+faU4m9jr4QiVqOuqUGt6mLj+
	 fjOU5deajp0P6zlC3J9YPEnV9tfq38sqoI8ONevXSsSXJbW+nuGW+QWU8So92s0JNqIFI
	 KbGgbI/FykHS3HqtGAtGIGrg1Mz3yqkguxdZS7icPmuv56c4I9lDcKRffaj0xWw2eIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457099;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CEFWPUDlyts0F5wyEfQx2ZNRl+qlivgWndrHc2znJMM=;
	b=ZyFO5M5FM1A0JT4rX3KMO8P/9S9V47Q2U/WBEtbUBW1rd+lZEOzbIlbY5glB0qToevFL
	 h7QqRPwMKjBFKbVgiWW3FoYD+m0xXTmZ/OPQG/7GvGYX2XRB4xEVYw39QD3cThnZIXqdr
	 D8Po9rM1uQIijPESMX7IutumAYnTkMv6xqLxJcjZ+/Ow4uS7qZO06AbdIIhjF4G1c7Uj+
	 kVFRFBx8ODCk2lh5ACKn0CvISrH7p3Rtr7228PWMokWjqMUrP7DjaZRfpOrxzW1Pwkog8
	 /3NllUduBm6HkIBnqSiLCWiPNsm4K/t+TUGrdipiBFQkT/F5ZCEUcGBmCbhU+Y9iScA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WhYauWT8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 416C7606A320;
	Wed, 16 Dec 2026 21:38:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WhYauWT8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDD681F00936;
	Wed, 16 Dec 2026 21:38:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797457099;
	bh=CEFWPUDlyts0F5wyEfQx2ZNRl+qlivgWndrHc2znJMM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WhYauWT8Ydi2j1cMZwaccmg6T+9UTX+XO/Ok+3uKqA7BggcXMZH2yZKuBXrDl+4S/
	 JQkhnZq+u+fk8tqItNYFn5HRtiENd6BA4ZaLDS32h+G7J7x4uXnQrrvTj8SWBVFQgD
	 jfljQqNVM51RzEHLXsFO+hSI/2fXipyR15wt8nL0K6EJYynRkLmT8HVQ8twejfuO1O
	 wMpubQZxTFZXzGwvXGqaUKE7hQG4qJTxu95FkvFnIsTXss5I6ClCUuCU4Sua8qrUxC
	 ejhGIPVcS+fX1z7aWsFhtIMDWWsFQyOFwTMYxkKLHIcziNzVgjVElMBWxqMOM8ZGVp
	 PXA6vRFW8/TlA==
Message-ID: <sashiko-outbox-273968@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 10/16] ASoC: mediatek: mt8192: Allow a private regmap
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-aries-audio-v3-10-d756b6ec56c3@yahoo.com>
References: <20261217-aries-audio-v3-0-d756b6ec56c3@yahoo.com>
 <20261217-aries-audio-v3-10-d756b6ec56c3@yahoo.com>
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
Date: Wed, 16 Dec 2026 21:38:18 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: mediatek: mt8192: own_regmap leaves MT8192 clock gates
  broken
- [Medium] ASoC: mt8192: devres teardown frees regmap before
  pm_runtime_disable()
--

commit fcde00273838d5587e4ecc686082ec37783f5cb0
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

ASoC: mediatek: mt8192: Allow a private regmap

This commit adds an own_regmap flag to struct mt8192_afe_data so the AFE
can map its registers and create a private MMIO regmap instead of
attaching its register cache to the parent audsys syscon regmap, while
keeping AUDIO_TOP_CON3 updates on the shared audsys regmap.

> diff --git a/sound/soc/mediatek/mt8192/mt8192-afe-common.h b/sound/soc/me=
diatek/mt8192/mt8192-afe-common.h
> index 8c08ac6a6cabe..6ccb739d7f289 100644
> --- a/sound/soc/mediatek/mt8192/mt8192-afe-common.h
> +++ b/sound/soc/mediatek/mt8192/mt8192-afe-common.h
> @@ -133,12 +133,14 @@ struct clk;
>   * @max_register: highest AFE register
>   * @has_audiosys_reset: the AFE has an "audiosys" reset
>   * @has_infra_dcm: the bus DCM of the AFE is controlled in infracfg
> + * @own_regmap: the AFE has its own MMIO regmap, not the one of its pare=
nt
>   */
>  struct mt8192_afe_data {
>  	unsigned int memif_enable_reg;
>  	unsigned int max_register;
>  	bool has_audiosys_reset;
>  	bool has_infra_dcm;
> +	bool own_regmap;
>  };

[Severity: Medium]
Does this need to be gated behind own_regmap instead of creating a private
MMIO regmap unconditionally?

On MT8192, drivers/clk/mediatek/clk-mt8192-aud.c registers CLK_AUD_AFE and
the other audsys clock gates in AUDIO_TOP_CON0..2 on the same parent
syscon regmap.  In mt8192_afe_runtime_resume(), mt8192_afe_enable_clock()
runs before regcache_cache_only(afe->regmap, false), and
mt8192_afe_runtime_suspend() sets cache_only before
mt8192_afe_disable_clock().

Because AUDIO_TOP_CON0 is marked volatile, _regmap_read() returns -EBUSY
while cache_only is set, and mtk_cg_clr_bit_no_setclr() /
mtk_cg_set_bit_no_setclr() ignore that error, silently dropping the
clock-gate writes on every MT8192 runtime suspend/resume cycle.  Leaving
MT8192 on the shared regmap also leaves the parent syscon regmap stuck in
cache-only mode with map->dev pointing to the unbound AFE device after
unbind.

Since syscon_node_to_regmap() already requires the parent's first reg
resource and AUDIO_TOP_CON0/3 already use afe_priv->audsys, creating the
private MMIO regmap unconditionally would drop the dual paths and fix
MT8192 as well.

> diff --git a/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c b/sound/soc/media=
tek/mt8192/mt8192-afe-pcm.c
> index 40656725cdcc9..46afaf29c5e25 100644
> --- a/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c
> +++ b/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c
> @@ -2277,10 +2277,27 @@ static int mt8192_afe_pcm_dev_probe(struct platfo=
rm_device *pdev)
[ ... ]
> +		/* Shared with the syscon, so not requested */
> +		afe->base_addr =3D devm_ioremap(dev, res.start, resource_size(&res));
> +		if (!afe->base_addr)
> +			return dev_err_probe(dev, -ENOMEM, "could not map registers\n");
[ ... ]
> @@ -2290,12 +2307,20 @@ static int mt8192_afe_pcm_dev_probe(struct platfo=
rm_device *pdev)
[ ... ]
> +	if (afe_priv->data->own_regmap) {
> +		afe->regmap =3D devm_regmap_init_mmio(dev, afe->base_addr,
> +						    &regmap_config);
> +		ret =3D PTR_ERR_OR_ZERO(afe->regmap);
> +		if (ret)
> +			afe->regmap =3D NULL;
> +	} else {
> +		ret =3D regmap_reinit_cache(afe->regmap, &regmap_config);
> +	}

[Severity: Medium]
Can device unbind hit a use-after-free on afe->regmap and unmapped MMIO
access on afe->base_addr when own_regmap is set?

devm_pm_runtime_enable() is called earlier in mt8192_afe_pcm_dev_probe()
than devm_ioremap() and devm_regmap_init_mmio(), and
mt8192_afe_pcm_dev_remove() neither disables runtime PM nor clears
afe->regmap.  Because devres runs in LIFO order, afe->regmap is freed and
afe->base_addr is unmapped while runtime PM is still enabled:

CPU0 (unbind)                     CPU1 (pm_wq)
devres_release_all()
  devm_component_release()
    ... -> pm_runtime_put()
  devm_regmap_release()
    regmap_exit(afe->regmap)
  devm_ioremap_release()
    iounmap(afe->base_addr)
                                  pm_runtime_work()
                                    mt8192_afe_runtime_suspend()
                                      regmap_update_bits(afe->regmap, ...)
                                        <-- use-after-free / unmapped MMIO
  pm_runtime_disable_action()

The same use-after-free can also happen synchronously on CPU0 if
RPM_REQ_RESUME is pending when pm_runtime_disable_action() calls
__pm_runtime_disable(dev, true) -> rpm_resume() ->
mt8192_afe_runtime_resume().  In both cases afe->regmap is still non-NULL,
so the callback locks the freed regmap's spinlock and touches unmapped
MMIO.

Disabling runtime PM before devres teardown (or registering the disable
action after devm_regmap_init_mmio()) would prevent runtime PM callbacks
from running after afe->regmap is freed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-aries-audi=
o-v3-0-d756b6ec56c3@yahoo.com?part=3D10
