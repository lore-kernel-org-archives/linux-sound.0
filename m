Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798763073;
	b=GXwoa1XXd0/eH4+Sn2WHwVRYjhTJdwgK6UkSM9Ze/ZqObwUh0kt3HtD6e5vfZpIyXAsl
	 meJuXM2F+Q607ZSYMdJ6ijAT4KbQTKn8fEagKV5QgvXlqULLjO2HIIfuO90yJIrZdpLOR
	 97GI2kOJ+QHmzZOqjbEFSvv5v0wJivKGoLGMDWJOFtgGFJggyEuu8w4gihcHmYVm5hpPn
	 Z19PQH5IhTQge+h69itHdw0ljUHniAjMNw6YZtgjcH9stUcr7mNd6rwMv72iRxzgqa72z
	 NkBdn2bTXm0RksFj+PsiL7q16UcYjqmm79GrdWWbMYCReSWtqLWGF97tzh0YC7S9mEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798763073;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ijvjkn22dQCP8FKZT0XSkEVExjPkjFOc5Xli+UtTxMo=;
	b=KrsWmuJRp4z6uAIBlPjldrqzy0vlOvdrowkk4Wc6Dc1P1zbc6PD4tdyWyGEDn7+hb7iA
	 dJ+XIVrObWv4eLJMvHtFamKzI8aueat8Nskg7D0WXvWueFsrn3wmECXQbtVwN+XB6QBlk
	 eJiWeI8/SRTC3dATAusKXiK6xlmCbqnVTGavmbCUvkLROVVw6ZNbF33lCGGcK0LamxkX3
	 f/rjcQ1yE9itUPP3mN1tdWBCt1gGrf6DXhj4VtVfvxZzKwOb3wdeP4r6szKC3TfDbWP0r
	 QSMfwky4Nk/WSm/6zC+JeWGAYTmY2SEacK+2IvHHM7eJNY585r31eduXoNyOHarDK2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OYdTkZ9K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B4FA606A31F
	for <linux-sound@vger.kernel.org>; Fri,  1 Jan 2027 00:24:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OYdTkZ9K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 043751F000C4;
	Fri,  1 Jan 2027 00:24:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798763073;
	bh=Ijvjkn22dQCP8FKZT0XSkEVExjPkjFOc5Xli+UtTxMo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OYdTkZ9KYz7WS7XrEm1GzayQHrYoRq1rn3Tg+LDZ7cYAssDt1guNv4PHwXRb7mzl6
	 5scRcxlJx8s6YtoLKYdV3ZDu3M32Rc6lRlWl4k4ykfFHQOsFA32eaFoddsQq52v+uq
	 KKK4314ZBv/bMW/zkFqHtgCFed6aqHYdjqDNjD7XoRLHQbdHyIQanaJDGtCUiyGLPs
	 ov+P3kvC4Oso/LKJc13foNR8LmzQK5Mp3Ln+mCtlngxKmK7spvmlKePOxgdFkkD/i9
	 0fM5q+gqqTaF2XrbjP3Ia59rxwT8aSS2ZzsjhPLIQTPP2KVuuJhumX+mBxilHaBQsl
	 3He/Ti2qcZtEQ==
Message-ID: <sashiko-outbox-294374@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/6] ASoC: codecs: aw88166: add TDM support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aaron Kling" <webgeek1234@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261231-aw88166-cleanup-v2-2-b968f5d8a411@gmail.com>
References: <20261231-aw88166-cleanup-v2-0-b968f5d8a411@gmail.com>
 <20261231-aw88166-cleanup-v2-2-b968f5d8a411@gmail.com>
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
Date: Fri, 01 Jan 2027 00:24:32 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] ASoC: aw88166: silent parent compile fix breaks series
  bisectability
- [Medium] ASoC: aw88166: aw88166_dev_configure_syspll() clobbers ACF
  I2SCTRL2 settings
- [Medium] ASoC: aw88166: off-by-one slot index check in
  aw88166_set_tdm_slot()
- [Medium] ASoC: aw88166: partial state update on error in
  aw88166_set_tdm_slot()
- [Medium] ASoC: aw88166: stale slotvld masks in aw88166_set_tdm_slot()
- [Medium] ASoC: aw88166: 20-bit slot_width mapped to 48FS in
  aw88166_set_tdm_slot()
- [Medium] ASoC: aw88166: missing lock in aw88166_set_tdm_slot() races
  with start
- [Medium] ASoC: aw88166: missing lock in aw88166_set_fmt() and
  aw88166_hw_params()
- [Low] ASoC: aw88166: misplaced rx_mask closing brace in
  aw88166_set_tdm_slot()
--

commit 7d55e62cbb2226cbc9a4060731e7a58b708ad837
Author: Aaron Kling <webgeek1234@gmail.com>

ASoC: codecs: aw88166: add TDM support

This commit adds TDM mode support to the aw88166 codec driver by
implementing the set_tdm_slot DAI callback and programming the TDM slot
and bit clock settings in aw88166_dev_configure_syspll().

> diff --git a/sound/soc/codecs/aw88166.c b/sound/soc/codecs/aw88166.c
> index cc745007e0768..2747f69cdcd79 100644
> --- a/sound/soc/codecs/aw88166.c
> +++ b/sound/soc/codecs/aw88166.c

[ ... ]

> @@ -126,11 +133,35 @@ static int aw88166_dev_check_pll(struct aw_device *=
aw_dev)
>  	return -EPERM;
>  }
> =20
> -static int aw88166_dev_configure_syspll(struct aw88166 *aw88261)
> +static int aw88166_dev_configure_syspll(struct aw88166 *aw88166)
>  {
>  	struct aw_device *aw_dev =3D aw88166->aw_pa;
>  	int ret;

[Severity: Medium]
Should this parameter rename be folded into commit "ASoC: codecs: aw88166:
support changing sample rate and bit width"?

That earlier patch in this series names the parameter aw88261 while its body
dereferences aw88166, so it fails to build on its own and breaks git bisect
across the series.

> +	/* Configure TDM slots (I2S is represented as no slots) */
> +	ret =3D regmap_update_bits(aw_dev->regmap, AW88166_I2SCTRL2_REG,
> +			~AW88166_SLOT_NUM_MASK, aw88166->slot_num_value);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D regmap_update_bits(aw_dev->regmap, AW88166_I2SCTRL2_REG,
> +			~AW88166_I2S_TX_SLOTVLD_MASK,
> +			aw88166->tx_slotvld_mask);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D regmap_update_bits(aw_dev->regmap, AW88166_I2SCTRL2_REG,
> +			~AW88166_I2S_RXL_SLOTVLD_MASK,
> +			aw88166->rxl_slotvld_mask);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D regmap_update_bits(aw_dev->regmap, AW88166_I2SCTRL2_REG,
> +			~AW88166_I2S_RXR_SLOTVLD_MASK,
> +			aw88166->rxr_slotvld_mask);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Will these unconditional writes to AW88166_I2SCTRL2_REG overwrite slot
assignments loaded from the ACF firmware when set_tdm_slot() is never
called?

aw_dev_update_reg_container() writes per-channel firmware register tables
right before aw88166_dev_start(), while aw88166_i2c_probe() initializes
identical slot-0 defaults for every amplifier instance.  On multi-amp I2S
boards without DT TDM properties (such as qcs8550-ayntec-common.dtsi), both
amplifiers are forced onto TX slot 0 instead of keeping their ACF firmware
configuration.

[ ... ]

> @@ -1265,9 +1298,11 @@ static int aw88166_set_fmt(struct snd_soc_dai *dai=
, unsigned int fmt)
> =20
>  	switch (fmt & SND_SOC_DAIFMT_FORMAT_MASK) {
>  	case SND_SOC_DAIFMT_I2S:
> +	case SND_SOC_DAIFMT_DSP_A:
>  		aw88166->md_value =3D AW88166_I2SMD_PHILIPS_STANDARD_VALUE;
>  		break;
>  	case SND_SOC_DAIFMT_MSB:
> +	case SND_SOC_DAIFMT_DSP_B:
>  		aw88166->md_value =3D AW88166_I2SMD_MSB_JUSTIFIED_VALUE;
>  		break;
>  	case SND_SOC_DAIFMT_LSB:

[Severity: Medium]
Is there a data race between aw88166_set_fmt() / aw88166_hw_params() and
aw88166_dev_configure_syspll()?

Neither DAI callback acquires aw88166->lock, while aw88166_profile_set()
restarts the amplifier under aw88166->lock without card->pcm_mutex:

CPU0                              CPU1
soc_pcm_hw_params()
  aw88166_hw_params()
    aw88166->cco_mux_value =3D BYPASS
                                  aw88166_profile_set()
                                    guard(mutex)(&aw88166->lock)
                                    aw88166_start()
                                      aw88166_dev_configure_syspll()
                                        read cco_mux_value  <-- data race
    /* 8/16/32 kHz */
    aw88166->cco_mux_value =3D DIVIDED

Because HW_PARAMS is allowed in SNDRV_PCM_STATE_PREPARED while the
amplifier is already powered on, concurrent profile switches can program
torn clock or format values (or a transiently bypassed CCO mux for
8/16/32 kHz streams) and fail PLL lock.  Acquiring aw88166->lock in
aw88166_set_fmt() and aw88166_hw_params() would serialize these updates.

[ ... ]

> +static int aw88166_set_tdm_slot(struct snd_soc_dai *dai,
> +	unsigned int tx_mask, unsigned int rx_mask, int slots, int slot_width)
> +{
> +	struct snd_soc_component *component =3D dai->component;
> +	struct aw88166 *aw88166 =3D snd_soc_component_get_drvdata(component);
> +	int chan;
> +
> +	switch (slots) {
> +	case 0:
> +		/* Just reset everything TDM related to I2S values */
> +		aw88166->slot_num_value =3D AW88166_SLOT_NUM_I2S_MODE_VALUE;
> +		aw88166->tdm_bck_value =3D AW88166_TDM_BCK_UNSET;

[Severity: Medium]
Does aw88166_set_tdm_slot() also need aw88166->lock to prevent a data race
with aw88166_dev_configure_syspll()?

Callers such as simple_set_tdm_slot() invoke set_tdm_slot() from hw_params
without aw88166->lock, which can race with aw88166_profile_set() restarting
the amplifier:

CPU0                              CPU1
soc_pcm_hw_params()
  ...
    aw88166_set_tdm_slot(..., 0, 0)
                                  aw88166_profile_set()
                                    guard(mutex)(&aw88166->lock)
                                    aw88166_dev_configure_syspll()
                                      if (tdm_bck_value !=3D UNSET)
      tdm_bck_value =3D UINT_MAX
                                        write tdm_bck_value  <-- writes 0x3

Because aw88166_dev_configure_syspll() reads tdm_bck_value twice, a
concurrent slots =3D=3D 0 reset can write the reserved value 0x3 into the 2=
-bit
I2SBCK field or leave AW88166_I2SCTRL2_REG and AW88166_I2SCTRL1_REG with a
torn mix of TDM settings.

[ ... ]

> +	case 1:
> +		aw88166->slot_num_value =3D AW88166_SLOT_NUM_TDM1S_VALUE;
> +		break;

[Severity: Medium]
Can aw88166_set_tdm_slot() leave struct aw88166 partially overwritten when
it returns -EINVAL?

slot_num_value, tdm_bck_value, tx_slotvld_mask, and rxl_slotvld_mask are
each written in place before subsequent slot_width or mask checks run.  If a
later check fails, the next aw88166_dev_configure_syspll() programs a mix of
old and rejected TDM settings; computing the values in local variables and
committing them at the end would avoid partial updates.

[ ... ]

> +	switch (slot_width) {
> +	case 16:
> +		aw88166->tdm_bck_value =3D AW88166_I2SBCK_32FS_VALUE;
> +		break;
> +	case 20:
> +	case 24:
> +		aw88166->tdm_bck_value =3D AW88166_I2SBCK_48FS_VALUE;
> +		break;
> +	case 32:
> +		aw88166->tdm_bck_value =3D AW88166_I2SBCK_64FS_VALUE;
> +		break;

[Severity: Medium]
Should slot_width =3D=3D 20 be rejected with -EINVAL instead of selecting
AW88166_I2SBCK_48FS_VALUE?

In snd_soc_dai_set_tdm_slot(), slot_width is the physical slot width in bit
clock cycles, and I2SBCK only supports 16, 24, or 32 BCK cycles per slot
(matching aw88166_hw_params()).  Programming 48FS (24 BCK/slot) when the
host drives 20 BCK cycles per slot causes a BCK/WCK mismatch and PLL unlock
or misaligned framing.

[ ... ]

> +	if (tx_mask !=3D 0) {
> +		if ((chan =3D __ffs(tx_mask)) > 16)
> +			return -EINVAL;
> +
> +		aw88166->tx_slotvld_mask =3D chan << AW88166_I2S_TX_SLOTVLD_START_BIT;
> +	}

[Severity: Medium]
Are the > 16 checks in aw88166_set_tdm_slot() off by one, and should they
also reject slots >=3D slots?

__ffs() returns a 0-based index while the SLOTVLD fields in
AW88166_I2SCTRL2_REG are 4 bits wide (slots 0..15).  A mask with bit 16 set
passes > 16, overflows the 4-bit field mask in regmap_update_bits(), and
silently programs slot 0; indices >=3D slots for smaller slot counts are al=
so
accepted without error.

> +	if (rx_mask !=3D 0) {
> +		if ((chan =3D __ffs(rx_mask)) > 16)
> +			return -EINVAL;
> +
> +		aw88166->rxl_slotvld_mask =3D chan << AW88166_I2S_RXL_SLOTVLD_START_BI=
T;
> +	}
> +
> +	if ((rx_mask & ~BIT(chan)) !=3D 0) {
> +		if ((chan =3D __ffs(rx_mask & ~BIT(chan))) > 16)
> +			return -EINVAL;
> +
> +		aw88166->rxr_slotvld_mask =3D chan << AW88166_I2S_RXR_SLOTVLD_START_BI=
T;
> +	}

[Severity: Low]
Should the second rx_mask check be moved inside the if (rx_mask !=3D 0) blo=
ck?

With the closing brace above it, a TX-only call (tx_mask !=3D 0, rx_mask =
=3D=3D 0)
evaluates rx_mask & ~BIT(chan) using the TX channel index, and Smatch flags
an uninitialized symbol warning on chan.  The sibling driver fixed this same
brace placement in 015f14e42b22 ("ASoC: codecs: aw88261: small cleanup in
aw88261_set_tdm_slot()").

[Severity: Medium]
Can rxr_slotvld_mask or the other slotvld masks retain stale slot indices?

When a mono amplifier is configured with a single bit in rx_mask,
rxr_slotvld_mask is not updated and stays at the probe default of slot 1 (or
a previous stereo slot), so profiles using the right channel or L+R mix
sample the wrong TDM slot.  Similarly, reconfiguring TDM with tx_mask =3D=
=3D 0
or rx_mask =3D=3D 0 without an intervening slots =3D=3D 0 call leaves the p=
revious
tx_slotvld_mask or rx slot masks intact.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-aw88166-cl=
eanup-v2-0-b968f5d8a411@gmail.com?part=3D2
