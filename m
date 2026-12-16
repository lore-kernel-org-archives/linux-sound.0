Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423126;
	b=z3zsKM5O86z06JQKQoOo3YshUAyk/pwfUI54zHclv3BlN7Vv2VoJGnUQ6QBmlT6k9BTo
	 xan2p62rGTywUWnnpKLRkXv6bvQJNs3WbycmOP7AGT/woOhhNtq7IUJsbpMsqzrVIIvFI
	 xMIXWrGkWqndrDQQRo8PVVUKA/+JLkwbqguh+XMiFIkwTzzNNN8XyNj5E/t9UBjGAZrfD
	 HFg3searqzuhzP5UzB+jA4W+mZ9W5NMLT5Z3vIbwSvsoMARXi8VCBMvmfCeBq5ZwcslND
	 FDaKvTQBVoZsTIiRjY7JaQScG7iiG9CxQopYZ7vGGkDLGPbMuqCcKPDluEktE8QzLCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423126;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6hO1898Lo/Pg0xyrpL5+zpKLw+w4jKex4dyxhHc801U=;
	b=sE/XeCAujsO6ljwGfuw8o7MFNu27pSrefLwgaGKdjgtamxdbruuE12/GO9oGl1FBZ8J7
	 s0q2KcpP9TlsPFstlNEvSsuekA75lPJXEmJ2JKPVvyvq+ZD5TEfeID+uzI67T5hrBiwDh
	 0Qrvv4rofM4xBXEZATcumnhUOdq6BCEcB6Z19v3qFTIpZWFxOnMVnzv+sXKinlUybMLt+
	 h+EL1dDb9i9VR+qmxUo8GS/cBMoQt8sA0wowI2uQthOX4kJTptqKqCcQYuDGevsO0c0PE
	 8K2ToFgYjYTwvN6Ih+L4n6QAJh0hgM0M9cKnvqrIZLclyTshbSltQoj77ndb6loXN0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FhtrUySh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41FAC606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 12:12:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FhtrUySh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BF8E1F00936;
	Wed, 16 Dec 2026 12:12:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423126;
	bh=6hO1898Lo/Pg0xyrpL5+zpKLw+w4jKex4dyxhHc801U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FhtrUyShGGYzRHt+Fi//Lsk6S7gaiYaZEWAXfSQaI/WE5fPr2T58Ua6kEHO3fkr0t
	 f4UkV/rsyK3NrD6PoAZvjVLvRaRZhwB8nUc/UU14ruIgfC3uatI58GW/Qhdil/VtkH
	 g0aZS0oLJptPjP/vzLGWQENtXnotN6a+7h3saJYXOm9x18Hn+2a3iLvWKL5iY7v++/
	 iZ8/GO4TwXA2zvjDu1U88AaJzLVK0QLUQSH91cR+j+qNh8gdcB3LLfXjnFqLBJ8GzM
	 UaNwHhgTG6HfJuwfSg+ykmixsQ26X356mD0e6dGioy9Kf3GpHUkIEbkdTERF7kZM7x
	 6g1vDjHJLOQYw==
Message-ID: <sashiko-outbox-272983@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] ASoC: codecs: wsa881x: keep SPKR_DRV_GAIN in the
 register cache
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261216-wsa881x-pa-gain-v1-1-4508f1e8322b@oss.qualcomm.com>
References: <20261216-wsa881x-pa-gain-v1-0-4508f1e8322b@oss.qualcomm.com>
 <20261216-wsa881x-pa-gain-v1-1-4508f1e8322b@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 12:12:05 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ASoC: wsa881x: SPKR_DRV_GAIN not restored on non-PM
  detach/re-attach
- [Medium] ASoC: wsa881x: wsa881x_init() can overwrite earlier or
  concurrent PA gain
- [Low] ASoC: wsa881x: wsa881x_init() latches drv_gain_init even if
  regmap_write() fails
--

commit b810224b8abd389d912b2cd671d23f15737f4fba
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

ASoC: codecs: wsa881x: keep SPKR_DRV_GAIN in the register cache

This commit moves the initial WSA881X_SPKR_DRV_GAIN write out of the rev
2.0 regmap patch into a one-time regmap_write() in wsa881x_init() so the
register stays populated in the regmap cache across runtime suspend.

> diff --git a/sound/soc/codecs/wsa881x.c b/sound/soc/codecs/wsa881x.c
> index d2599b1421999..d88adf2d0c6f5 100644
> --- a/sound/soc/codecs/wsa881x.c
> +++ b/sound/soc/codecs/wsa881x.c
> @@ -356,7 +356,6 @@ static const struct reg_sequence wsa881x_rev_2_0[] =
=3D {
>  	{ WSA881X_OTP_REG_31, 0x01, 0x00 },
>  	{ WSA881X_TEMP_ADC_CTRL, 0x03, 0x00 },
>  	{ WSA881X_ADC_SEL_IBIAS, 0x45, 0x00 },
> -	{ WSA881X_SPKR_DRV_GAIN, 0xC1, 0x00 },
>  	{ WSA881X_SPKR_DAC_CTL, 0x42, 0x00 },
>  	{ WSA881X_SPKR_BBM_CTL, 0x02, 0x00 },
>  	{ WSA881X_SPKR_MISC_CTL1, 0x40, 0x00 },

[ ... ]

> @@ -688,6 +688,11 @@ static void wsa881x_init(struct wsa881x_priv *wsa881=
x)
>  	regmap_register_patch(wsa881x->regmap, wsa881x_rev_2_0,
>  			      ARRAY_SIZE(wsa881x_rev_2_0));
> =20
> +	if (!wsa881x->drv_gain_init) {
> +		regmap_write(rm, WSA881X_SPKR_DRV_GAIN, 0xC1);
> +		wsa881x->drv_gain_init =3D true;
> +	}

[Severity: Medium]
What restores WSA881X_SPKR_DRV_GAIN in hardware if the amplifier detaches
and re-attaches without a runtime suspend/resume cycle?

Previously, keeping WSA881X_SPKR_DRV_GAIN in wsa881x_rev_2_0[] meant every
SDW_SLAVE_UNATTACHED to SDW_SLAVE_ATTACHED transition cleared hw_init and
reprogrammed the register through regmap_register_patch().  Now
drv_gain_init is never cleared, so re-attach relies on regcache_sync() in
wsa881x_runtime_resume().

If a SoundWire slave or bus reset happens while the device is already
RPM_ACTIVE (or when CONFIG_PM is disabled), pm_request_resume() in
sdw_handle_slave_status() is a no-op.  Neither wsa881x_init() nor
wsa881x_runtime_resume() then writes WSA881X_SPKR_DRV_GAIN, leaving the
hardware at its reset default while the regmap cache holds 0xC1 or the
user's volume.

[Severity: Medium]
Can this first-attach write clobber a PA Volume set before or during
wsa881x_init()?

wsa881x_probe() marks the device RPM_ACTIVE and registers the ASoC
component before sdw_drv_probe() calls update_status() -> wsa881x_init()
(or before an asynchronous attach in sdw_handle_slave_status()).  Because
the device is already RPM_ACTIVE, wsa881x_put_pa_gain() does not wait for
initialization and updates WSA881X_SPKR_DRV_GAIN without holding
slave->sdw_dev_lock:

CPU0                              CPU1
sdw_drv_probe()
  wsa881x_probe()
    pm_runtime_set_active()
    devm_snd_soc_register_component()
                                  wsa881x_put_pa_gain()
                                    pm_runtime_resume_and_get()
                                    snd_soc_component_update_bits(...,
                                      WSA881X_SPKR_DRV_GAIN, ...)
  wsa881x_update_status()
    wsa881x_init()
      regmap_write(..., WSA881X_SPKR_DRV_GAIN, 0xC1)  <-- overwrites gain

Unlike the removed cache-bypassing patch entry, this regmap_write()
overwrites both the hardware register and the regmap cache back to 0xC1,
losing the user's PA Volume or disrupting an in-progress gain ramp.

[Severity: Low]
Should drv_gain_init only be set if regmap_write() succeeds?

Because WSA881X_SPKR_DRV_GAIN is not in wsa881x_defaults[], the first
regmap_write() inserts a new REGCACHE_MAPLE entry and can fail with
-ENOMEM or a transient SoundWire bus error.  Latching drv_gain_init
unconditionally prevents any retry on later attaches, leaving the register
uncached (still failing suspended reads with -EBUSY) or unprogrammed in
hardware.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-wsa881x-pa=
-gain-v1-0-4508f1e8322b@oss.qualcomm.com?part=3D1
