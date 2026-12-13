Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797154717;
	b=2ubCLAxP7bmgzVW1SPhYNQ19DGn3MGrCw+3a65uyDg4TKtGEik6+0N+SfZb/RTTofW9f
	 lMm1s4c1wcnABfseE0AH+kYk3lzigvKW7U5kUDi4XLhtjJR4Mtfqd0ikAYaSifnUu1Lfk
	 2WRUG0ts9e6Uw03AGEbJ1ee5GO2lVU7j6pzjAQ0QeLelDxODkMZ7ePBPj8/JxOD8XnQRh
	 0Nd7OmBg7G2/Dj/RPRocRdSlHSmVC2+iF2lEbFLmqnc/7HzyboDEoaz4cutCHQFIEpvFV
	 jPLc315qJkuEIzgvWRJp2ICA/LOA9VX/TtIaPNz8yy/guNFWiqxgXX7wTdKb2I3+dHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154717;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3MTni9el8MTIV0hrwSpPXHtPXAdghebqH8Tvcj3C9N0=;
	b=3BHhX4hmN6U0ScUCSQftyORX5sElfqqWM3HnWFrn7jJ6ml+si83/X5Hw8dD3u3Z+TThN
	 TryUs3+sfInrr1PDgSXmp6h7PriI+1/eigD7e+SV2qo5nA5ANyyCuv8WGr6CoqihTJwHI
	 iIEF0a+/BFbjk0TMSX6n4U6tzMha811JhcBPjAck7tLWBRHDSz+RW3LQCp1mW+cN5QqB3
	 XA0QjypBub/LPOGv5qVg3Drv9X5NSsFF5TRtWKV9stIw4aCKwveVHUWnihhnH1hcoYdb4
	 F/x30RqrmvNEu/3+JKkldk3j+dbnO729h3ASa/4yrc5zNPFy/NlcBur2azVPVPPYU2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZmAotq/d";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79902606A31D;
	Sun, 13 Dec 2026 09:38:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZmAotq/d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B5641F00936;
	Sun, 13 Dec 2026 09:38:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797154717;
	bh=3MTni9el8MTIV0hrwSpPXHtPXAdghebqH8Tvcj3C9N0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZmAotq/dAVesw4sQ7cNKqxmXPZbVeUhJuqvK0Dj2bLACIaHdiQP9fu7MjoANklO1J
	 vBNdH6wgjxSSZQIL8IA0goJLQdMXQuPAvjk709CDnwedTtlTarVIR3h1eqteiouhDb
	 nQVclbJKS5gwMsZwwwyoHpMIGpvAbC4OXBSaVU8dTOTvfkxPe+snjcdRXwWn/4FMYt
	 H5x2WE18RI4N/6T7ECJqW8ALpTJHJEVdgh6v4e3mZCMdddMtNzMH9Y1nQ2NOE4G3Mp
	 gc7m0VZhAH2xHj7WbE3Tgp0XDaR/1DvM0J3yYxHImTsBW00JxAuurZ3Wczmko0c1e4
	 c2cp/BrLtV7zA==
Message-ID: <sashiko-outbox-266575@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 06/11] ASoC: mediatek: mt8192: Allow a private regmap
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-aries-audio-v1-6-686258d9d0d8@yahoo.com>
References: <20261213-aries-audio-v1-0-686258d9d0d8@yahoo.com>
 <20261213-aries-audio-v1-6-686258d9d0d8@yahoo.com>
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
Date: Sun, 13 Dec 2026 09:38:36 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ASoC: mediatek: mt8192: unclocked MMIO reads in
  devm_regmap_init_mmio()
- [Medium] ASoC: mediatek: mt8192: unsynchronized RMW race on shared
  AUDIO_TOP_CON0
- [Low] ASoC: mediatek: sparse __iomem mismatch in mt8192_afe_iounmap()
--

commit a6106f0b0316ca1f75d2a8ff7556a5afd747b83f
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

ASoC: mediatek: mt8192: Allow a private regmap

This commit adds an own_regmap flag to struct mt8192_afe_data so the AFE
driver can map its parent's register space and create a private MMIO
regmap instead of sharing the parent's syscon regmap.

> diff --git a/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c b/sound/soc/media=
tek/mt8192/mt8192-afe-pcm.c
> index ca955a02005bd..0424999293229 100644
> --- a/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c
> +++ b/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c
> @@ -2168,6 +2168,11 @@ static const struct mt8192_afe_data mt8192_afe_dat=
a =3D {
>  	.has_infra_dcm =3D true,
>  };
> =20
> +static void mt8192_afe_iounmap(void *base)
> +{
> +	iounmap(base);
> +}

[Severity: Low]
Does passing afe->base_addr through devm_add_action_or_reset() and
mt8192_afe_iounmap() trigger sparse __iomem address-space warnings?

afe->base_addr is void __iomem *, while devm_add_action_or_reset() takes
void * and iounmap() expects volatile void __iomem *.  Using
of_address_to_resource() with devm_ioremap() avoids both the custom
helper and the address-space mismatches.

> @@ -2227,14 +2232,37 @@ static int mt8192_afe_pcm_dev_probe(struct platfo=
rm_device *pdev)
>  	regmap_config.max_register =3D afe_priv->data->max_register;
>  	regmap_config.num_reg_defaults_raw =3D afe_priv->data->max_register;
> =20
> -	afe->regmap =3D syscon_node_to_regmap(dev->parent->of_node);
> -	if (IS_ERR(afe->regmap))
> -		return dev_err_probe(dev, PTR_ERR(afe->regmap),
> -				     "could not get regmap from parent");
> +	if (afe_priv->data->own_regmap) {
> +		/*
> +		 * The audsys clock gates live in this register space and are
> +		 * written through the syscon regmap of the parent. Keep our
> +		 * cache out of that regmap: in cache only mode it would
> +		 * swallow the gate writes done while resuming.
> +		 */
> +		afe->base_addr =3D of_iomap(dev->parent->of_node, 0);
> +		if (!afe->base_addr)
> +			return dev_err_probe(dev, -ENOMEM, "could not map registers\n");
> +
> +		ret =3D devm_add_action_or_reset(dev, mt8192_afe_iounmap,
> +					       afe->base_addr);
> +		if (ret)
> +			return ret;
> =20
> -	ret =3D regmap_attach_dev(dev, afe->regmap, &regmap_config);
> -	if (ret)
> -		return dev_err_probe(dev, ret, "regmap_attach_dev fail\n");
> +		afe->regmap =3D devm_regmap_init_mmio(dev, afe->base_addr,
> +						    &regmap_config);
> +		if (IS_ERR(afe->regmap))
> +			return dev_err_probe(dev, PTR_ERR(afe->regmap),
> +					     "regmap init fail\n");

[Severity: High]
Does devm_regmap_init_mmio() read AFE MMIO registers while the power
domain and audio clocks are still off?

regmap_config has REGCACHE_FLAT and a non-zero num_reg_defaults_raw
without static defaults, so devm_regmap_init_mmio() -> __regmap_init() ->
regcache_init() -> regcache_hw_init() reads every readable non-volatile
register via readl() before pm_runtime_resume_and_get() enables the
clocks and power domain.  On MediaTek SoCs, unclocked AFE MMIO reads can
cause an external abort or bus hang; even if the block stays powered,
regmap_reinit_cache() immediately tears down and re-reads the entire
cache a second time.

Resuming the device with pm_runtime_bypass_reg_ctl set before calling
devm_regmap_init_mmio() (and skipping regmap_reinit_cache() on the
own_regmap path) avoids both the unclocked reads and the duplicate cache
initialization.

[Severity: Medium]
Can creating a second MMIO regmap over the parent syscon space cause lost
read-modify-write updates on AUDIO_TOP_CON0?

devm_regmap_init_mmio() allocates its own spinlock (and ignores any
hwspinlock configured on the parent syscon node), while CCF audsys clock
gates update AUDIO_TOP_CON0 via mtk_cg_set_bit_no_setclr() under the
parent syscon regmap's lock.  mt8192_afe_runtime_resume() concurrently
modifies BIT(29) of AUDIO_TOP_CON0 through afe->regmap:

CPU0                              CPU1
mt8192_afe_runtime_resume()
  lock(&afe->regmap->spinlock)
  read AUDIO_TOP_CON0
                                  mtk_cg_set_bit_no_setclr()
                                    lock(&syscon->spinlock)
                                    read AUDIO_TOP_CON0
                                    set clock gate bit
                                    write AUDIO_TOP_CON0
                                    unlock(&syscon->spinlock)
  write stale val | BIT(29)       <-- clobbers clock gate bit
  unlock(&afe->regmap->spinlock)

This silently reverts clock gate changes and desynchronizes hardware
gating from CCF enable_count.  Any audsys clock gate registers outside
AUDIO_TOP_CON0..3 would also be cached in AFE's REGCACHE_FLAT and
overwritten with stale values on regcache_sync().  Routing shared
AUDIO_TOP_CON accesses through the parent syscon regmap would preserve
serialization.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-audi=
o-v1-0-686258d9d0d8@yahoo.com?part=3D6
