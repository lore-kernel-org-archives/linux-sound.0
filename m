Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733028;
	b=ei+k1/oqWW5okGDkpCC/dBXYxmnrJweEDhv4UQQfgvva++Lrl0+yL9ltlbLaQF70aiIG
	 jbiw+h2avgyQ2lt8PD8f6U5t0MLSngYRw11nPrATi23K8ESlAMkElmdawc4+49S5XeNQl
	 XAw2paVGzh7qUD+CIkBMG8h5tg/hlb7tI71sbTstdTG49Q8vraiOJ3MMpmPFZviD8lnEb
	 T0rhEm8OkDsOgUseoK7NpJZLA6th5tALHwk7hXJU5ewLF4BVGoVB7UyhJap7nNcgbFG5N
	 8RQa1Pf83ps89igQQUga6B/HnEUiynlFBQTFEzjTYj6C7+6e6rn5JjQgdoPvC4csqvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733028;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3Be08HRoJYy80yj8IATtXY1oDjMVH9HC2RwCR9mpjJ4=;
	b=FyG7lLerUXcDUKzUF40ARJzUwlP+rPOzNluMxHty6XdhbaydMwkUPuN5tAeZlhDXXk2N
	 AFd124R0DlHrauxM4GmpAoYT7ucXcjCB/sxefsNBiv5Qp72tUi3hf83G0rSex3+NZ/iOP
	 Jzi1gZD5MPYq1x1sdKtMqtSE1RHFeJChmwYrZsCFvzmBP0GaN4wk/4BqaGqQSgTU/BafY
	 mugSK9XOgMZJ1ieAFPw6knecuSaKxOdKBlEtWDd465ryjZ1We+bXJ4ZkPgLgmnP1N+vPf
	 HADaSPlpAbqsH+eOsTvjdFlBXtKBleK9Vw+LMWUOiH2o8apFzIs9+hTD9H0B8bDuFSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kAalG7DJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A4C5606A32F
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 12:30:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kAalG7DJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCAC41F0092B;
	Tue,  8 Dec 2026 12:30:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796733027;
	bh=3Be08HRoJYy80yj8IATtXY1oDjMVH9HC2RwCR9mpjJ4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kAalG7DJmhLSyUJOyavHu5lUfbXhB/qZPnigPTzYEEgZcZpjV4xUG8Jm3TRZOB1wi
	 dtiN6FpwNNEEhCE7bDz6q5LR2G8pHuDaJcFlGV3dV6UOhKq8VPmKoaqVFnBcK/tVRK
	 Hmyx9lasb5IjTDb2jCuqgUn4JsA/QtVZt2XGIJpCyygpbCQmNF3r+hgD33JtK5JohS
	 +nEKXs818yduhgZCzVYBZwRZ+46Uq6wwtYW+YhLeQyTn6pY94UpJgakuRWW7y5wBSn
	 5un7HM8mH8gDMLKxvGmsNB6KI3bjVph3JSXtAiqCfBIfETu0J7GN8pv80MSr29yXbW
	 SpI11/bIcMRaw==
Message-ID: <sashiko-outbox-256462@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/5] ASoC: arizona-jack: Undo the rev A MICD
 workaround when disabling jack detection
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wong Steve" <shyckless@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261208111622.1453-4-shyckless@gmail.com>
References: <20261208111622.1453-1-shyckless@gmail.com>
 <20261208111622.1453-4-shyckless@gmail.com>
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
Date: Tue, 08 Dec 2026 12:30:27 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ASoC: arizona-jack: Fixes trailer cites ffcc84b9e814 instead of
  00053de52231
- [Low] ASoC: arizona-jack: duplicate arizona_stop_mic() in disable path
--

commit d021f658649dec6235af429a21435be1d42a45de
Author: Suyuan Wang <stevewong@hust.edu.cn>

> ASoC: arizona-jack: Undo the rev A MICD workaround when disabling jack de=
tection
>
> On wm5102 rev A, arizona_start_mic() writes 0x0 to the test register
> 0x294 before enabling MICD, and arizona_stop_mic() writes 0x2 back after
> disabling it. arizona_jack_disable_jack_detect() disables MICD directly
> and leaves 0x294 at 0x0 if MICD was enabled at that point, for example
> with a headset plugged in.
>
> Restore 0x294 when the disable path turns MICD off, the same way
> arizona_stop_mic() does.
>
> Sashiko pointed this out while reviewing v2.
>
> Fixes: ffcc84b9e814 ("ASoC: arizona-jack: convert into a helper library f=
or codec drivers")
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>

[Severity: Low]
Should the Fixes tag cite 00053de52231 ("extcon: arizona: Disable mic
detect if running when driver is removed") instead?

Commit ffcc84b9e814 ("ASoC: arizona-jack: convert into a helper library
for codec drivers") only renamed arizona_extcon_remove().  The direct
ARIZONA_MICD_ENA disable without restoring 0x294 came from the earlier
commit, so the current tag cuts off the affected stable range.

> diff --git a/sound/soc/codecs/arizona-jack.c b/sound/soc/codecs/arizona-j=
ack.c
> index 5e888c40c6e4b..72eb8b448194d 100644
> --- a/sound/soc/codecs/arizona-jack.c
> +++ b/sound/soc/codecs/arizona-jack.c
> @@ -1444,6 +1444,17 @@ static int arizona_jack_disable_jack_detect(struct=
 arizona_priv *info)
>  	if (ret < 0) {
>  		dev_err(arizona->dev, "Failed to disable micd on remove: %d\n", ret);
>  	} else if (change) {
> +		if (info->micd_reva) {
> +			const struct reg_sequence reva[] =3D {
> +				{ 0x80,  0x3 },
> +				{ 0x294, 0x2 },
> +				{ 0x80,  0x0 },
> +			};
> +
> +			regmap_multi_reg_write(arizona->regmap, reva,
> +					       ARRAY_SIZE(reva));
> +		}
> +
>  		regulator_disable(info->micvdd);
>  		pm_runtime_put(arizona->dev);
>  	}

[Severity: Low]
Could this block call arizona_stop_mic(info) instead of duplicating the
rev A 0x294 restore and partial MICD teardown?

Keeping a second open-coded stop path leaves MICVDD bypass disallowed if
jack detection is disabled mid-detection, and leaves the MICBIAS/MICVDD
DAPM pin force-enabled on runtime disable when micd_force_micbias is set.

All jack IRQs and delayed works are already stopped by this point, and
snd_soc_card_unbind() clears card->instantiated before cleanup so the
snd_soc_dapm_sync() inside arizona_stop_mic() is a safe no-op during
teardown while arizona->dapm is still valid.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208111622.1453=
-1-shyckless@gmail.com?part=3D3
