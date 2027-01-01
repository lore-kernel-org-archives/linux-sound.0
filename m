Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762959;
	b=0zAiSkWQF9jj0qIZPmxRBnt/YPQEzIHt+fCfS/Q3OieDpYZQ47VKEKCo7hi9Z45dXhut
	 KdKlmc+UXAqq7AMigLNQ+vb4EtrKXWZ2fNiuL3C6NCWDQgvmwXvTgBAHLBwoyCqB7kmdp
	 2/7TAIxggs1L8xl2KW3IXQ4JA1tExEooUdRn+1OYZyuAfhmU53GcSNIZkqT5k0AM1F7/c
	 plVWRLP/QuQyfXZSN7sCqXOxxzyCGEv5BEu1vl6Zi9DziBWSbvfhqiFxGu62pmh+SHmMy
	 1RrSIrV5W2X81ZBd8fBOwuGQZ7482H7sGM5qcxsWMCqKMZrkNj1c+ybbPeXsOTFk6Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762959;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=X8ZDJ30RYcAPFzSUbo76PLGMO9Pw8E2Ju4VpSk+fG8Q=;
	b=lrkADFhzRdY/5Ai8ibES8zJeKjO011uOXzbqvGr4ZSv1My55c68oAyqtwN1dn3rapLOP
	 wt/VkWxPkIUuj7DhA6I72Yml+w4EVtZ531a8PU+K9/PGChT30/HOTsji7j18fPqM97V1S
	 +vGzHK/Yfg3r1iKymibiscJX9ofa1QpgJe8Q1PVrEReFpY5CiX0jc7x+02NinAPh8vNBW
	 XeZv8p/xsiW8aeBmjuaRTthnH9zXJBrDDUyxZo380XH/tRNlxmgf8WmRTd5KNCyekEwEe
	 +NvXzRVaYA8b2V3UDjctdIYK6daWDOlz1TiBSSRqEBTezdJ1eb0gPYZ3v/zeM3/WKFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hnoR6bjw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7F14606A31F
	for <linux-sound@vger.kernel.org>; Fri,  1 Jan 2027 00:22:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hnoR6bjw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DAA81F000C4;
	Fri,  1 Jan 2027 00:22:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798762959;
	bh=X8ZDJ30RYcAPFzSUbo76PLGMO9Pw8E2Ju4VpSk+fG8Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hnoR6bjwz9EIInHB6SHbLKEBBQvIvdWOoWVmnfbsMfPg08a1rwtvQY7YO4re8I64K
	 cFYVnJkpWK/6QFXmhTsRrG+WMjfbubwRTU8pWQl+A9p/outv09SrYfNZQon6KEbsZC
	 t9gaP15mYtCfWc+oDxPzTloJwLbpraaXspb4Ivz1wDK6E5q2rS6ovXSAfcrvg3AfeL
	 5+3rNZLxeVLWOjib865I+tOhl0KHqQwIOLnjso9DvX23ORp40SeE5txkWrv+2b7F/2
	 7qKKlF3c+44wqW0guSIhoj14xbojGrk75IslSe3lZb3XHUs9h4zdmsHjmhzDZ7Pc8G
	 2nzkLQsBQXyGw==
Message-ID: <sashiko-outbox-294368@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/6] ASoC: codecs: aw88166: support changing sample
 rate and bit width
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aaron Kling" <webgeek1234@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261231-aw88166-cleanup-v2-1-b968f5d8a411@gmail.com>
References: <20261231-aw88166-cleanup-v2-0-b968f5d8a411@gmail.com>
 <20261231-aw88166-cleanup-v2-1-b968f5d8a411@gmail.com>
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
Date: Fri, 01 Jan 2027 00:22:38 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] ASoC: aw88166: build failure in aw88166_dev_configure_syspll()
  param name
- [Medium] ASoC: aw88166: unexplained CCO_MUX move to PLLCTRL1_REG bit 8
- [Medium] ASoC: aw88166: aw88166_hw_params() ignored when amplifier is
  already PW_ON
- [Medium] ASoC: aw88166: unlocked config race with
  aw88166_dev_configure_syspll()
- [Medium] ASoC: aw88166: missing symmetric_rate and
  symmetric_sample_bits on aw88166_dai
- [Low] ASoC: aw88166: aw88166_set_fmt() does not validate clock
  provider mask
- [Low] ASoC: aw88166: partial state mutation on -EINVAL in hw_params()
  and set_fmt()
- [Low] ASoC: aw88166: %d format specifier used for unsigned
  params_rate()
--

commit 7e7638ffb4aa773ac0764da35c712a01ab468202
Author: Aaron Kling <webgeek1234@gmail.com>

ASoC: codecs: aw88166: support changing sample rate and bit width

This commit adds set_fmt and hw_params DAI operations to configure the
AW88166 PLL and I2S parameters dynamically instead of relying on fixed
defaults and the mode1/mode2 PLL retry loop.

> diff --git a/sound/soc/codecs/aw88166.c b/sound/soc/codecs/aw88166.c
> index 22c59553c97fb..cc745007e0768 100644
> --- a/sound/soc/codecs/aw88166.c
> +++ b/sound/soc/codecs/aw88166.c

[ ... ]

> @@ -117,71 +126,48 @@ static int aw_dev_check_mode1_pll(struct aw_device =
*aw_dev)
>  	return -EPERM;
>  }
> =20
> -static int aw_dev_check_mode2_pll(struct aw_device *aw_dev)
> +static int aw88166_dev_configure_syspll(struct aw88166 *aw88261)
>  {
> -	unsigned int reg_val;
> -	int ret, i;
> +	struct aw_device *aw_dev =3D aw88166->aw_pa;
> +	int ret;

[Severity: High]
Does this fail to compile because the parameter is named aw88261 while the
function body dereferences aw88166?

This breaks builds and git bisect whenever CONFIG_SND_SOC_AW88166 is enable=
d.
The typo is fixed later in commit "ASoC: codecs: aw88166: add TDM support",
but it should be folded into this patch.

> +	/* PLL divider must be used for 8/16/32 kHz modes */
> +	ret =3D regmap_update_bits(aw_dev->regmap, AW88166_PLLCTRL1_REG,
> +			~AW88166_CCO_MUX_MASK, aw88166->cco_mux_value);
>  	if (ret)
>  		return ret;

[Severity: Medium]
As reported by Mark Brown on v1 [1], is switching CCO_MUX from
AW88166_PLLCTRL2_REG bit 14 to AW88166_PLLCTRL1_REG bit 8 (along with
changing AW88166_CCO_MUX_START_BIT in aw88166.h) intentional for AW88166?

The vendor-authored driver and sibling aw88399 driver both place CCO_MUX in
PLLCTRL2_REG at bit 14, whereas PLLCTRL1_REG is where aw88261 places it.  If
AW88166 actually keeps CCO_MUX in PLLCTRL2_REG, every startup will corrupt
bit 8 of PLLCTRL1_REG and fail to configure the divider for 8/16/32 kHz
streams.  If the hardware really uses PLLCTRL1_REG bit 8, the commit message
should explain why the existing definition was wrong.

[ ... ]

> @@ -1259,6 +1245,140 @@ static int aw88166_stop(struct aw_device *aw_dev)
>  	return 0;
>  }
> =20
> +static int aw88166_set_fmt(struct snd_soc_dai *dai, unsigned int fmt)
> +{
> +	struct snd_soc_component *component =3D dai->component;
> +	struct aw88166 *aw88166 =3D snd_soc_component_get_drvdata(component);
> +
> +	switch (fmt & SND_SOC_DAIFMT_INV_MASK) {

[Severity: Low]
Should aw88166_set_fmt() also check fmt & SND_SOC_DAIFMT_CLOCK_PROVIDER_MASK
and reject non-consumer modes with -EINVAL?

AW88166 only operates as a clock consumer, so returning 0 for provider modes
masks a misconfigured machine driver or DT DAI link until PLL lock fails at
playback time.

[ ... ]

> +static int aw88166_hw_params(struct snd_pcm_substream *substream,
> +	struct snd_pcm_hw_params *params,
> +	struct snd_soc_dai *dai)
> +{
> +	struct snd_soc_component *component =3D dai->component;
> +	struct aw88166 *aw88166 =3D snd_soc_component_get_drvdata(component);
> +
> +	if (substream->stream =3D=3D SNDRV_PCM_STREAM_CAPTURE)
> +		return 0;
> +
> +	aw88166->cco_mux_value =3D AW88166_CCO_MUX_BYPASS_VALUE;
> +	switch (params_rate(params)) {
> +	case 8000:
> +		aw88166->sr_value =3D AW88166_I2SSR_8KHZ_VALUE;
> +		aw88166->cco_mux_value =3D AW88166_CCO_MUX_DIVIDED_VALUE;
> +		break;

[Severity: Medium]
As reported by Mark Brown on v1 [1], will new rate, width, or format settin=
gs
be ignored if aw88166_hw_params() runs while the amplifier is already power=
ed
on?

aw88166_hw_params() and aw88166_set_fmt() only cache values in struct
aw88166, while aw88166_start() and aw88166_dev_start() return early whenever
aw_dev->status is AW88166_DEV_PW_ON.  If userspace calls HW_PARAMS again in
SNDRV_PCM_STATE_PREPARED, or starts a new stream before DAPM pmdown_time
powers down AIF_RX, aw88166_dev_configure_syspll() never runs and the
hardware stays on the previous settings.

[Severity: Medium]
Can aw88166_hw_params() and aw88166_set_fmt() race with
aw88166_dev_configure_syspll() because they update the cached fields without
holding aw88166->lock?

hw_params() can run in SNDRV_PCM_STATE_PREPARED while the PA is active,
concurrently with the AW88166 Profile Set mixer control (and with
aw88166_startup_work() until commit "ASoC: codecs: aw88166: remove async
start"):

CPU0                            CPU1
aw88166_hw_params()             aw88166_profile_set()
  cco_mux_value =3D BYPASS          guard(mutex)(&aw88166->lock)
                                  aw88166_stop()
                                  aw88166_start()
                                    aw88166_dev_configure_syspll()
                                      regmap_update_bits(..., cco_mux_value)
  sr_value =3D 8KHZ                     regmap_update_bits(..., sr_value)
  cco_mux_value =3D DIVIDED             <-- programs BYPASS with 8KHZ

That can program inconsistent PLL/I2S register combinations across sleeping
I2C transfers and break PLL lock.  Computing into local variables and
committing them under aw88166->lock would avoid the race.

[ ... ]

> +	default:
> +		dev_err(aw88166->aw_pa->dev, "unsupported sample rate %d\n",
> +			params_rate(params));
> +		return -EINVAL;
> +	}

[Severity: Low]
params_rate() returns unsigned int, so this format specifier should be %u
rather than %d.

[ ... ]

> +	default:
> +		dev_err(aw88166->aw_pa->dev, "unsupported physical bit width %d\n",
> +			params_physical_width(params));
> +		return -EINVAL;
> +	}
> +
> +	return 0;
> +}

[Severity: Low]
If aw88166_hw_params() or aw88166_set_fmt() returns -EINVAL on a later
switch, do earlier fields on struct aw88166 remain overwritten?

aw88166_hw_params() overwrites cco_mux_value, sr_value, and fs_value before
validating bit width and physical width, and aw88166_set_fmt() overwrites
bck_inv_value before validating SND_SOC_DAIFMT_FORMAT_MASK.  Assigning to
struct aw88166 only after all checks succeed avoids leaving a mixed old/new
configuration.

[ ... ]

>  static struct snd_soc_dai_driver aw88166_dai[] =3D {
>  	{
>  		.name =3D "aw88166-aif",

[ ... ]

>  			.rates =3D AW88166_RATES,
>  			.formats =3D AW88166_FORMATS,
>  		},
> +		.ops =3D &aw88166_dai_ops,
>  	},
>  };

[Severity: Medium]
Should aw88166_dai set .symmetric_rate =3D 1 and .symmetric_sample_bits =3D=
 1?

aw88166_hw_params() returns 0 immediately for capture streams, relying on
playback to program the shared I2S and PLL registers.  Without those
constraints, concurrent playback and capture streams can be opened with
different rates or sample widths, silently running capture with the wrong
clock and slot format.

[1] https://lore.kernel.org/r/93d91d10-3d3c-4dae-bd5a-62a2f71458a0@sirena.o=
rg.uk

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-aw88166-cl=
eanup-v2-0-b968f5d8a411@gmail.com?part=3D1
