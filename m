Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409290;
	b=qKcXFuJjy5rmx5UjW3wfZFXfgL6G/uED/qM4Rz8GihPnef+LjOWQWEh1Xjx1o0w/zb3c
	 71vLbX4E7/xtcX/Ml6p5M0rGYoeLwEfqykR1hWRUz2cLCpsUlWNpXua/Xovf+m2Uxura2
	 b1dkKHRYCiPSTN2aiU4c2NAmZRsYp6cgFb6dSJeTWZ2BQ9hS3Xq40DDGjWsAAeAbO2YlZ
	 a6+qgoma1p4N4ibR20wE3i7LFQodZGYu9F3HRB/S/d17zfPhOl0Wvhcn761ntJOoVpPET
	 oESp58n+IznTDuUHl5po6qXl0hHpqQGK8frHKaA94noGh4qBm0vZXwbdw2nRdEBiPQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409290;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Fd5gtiYMFCDy2UqCkYI3PuWb/20g/X9fumXrr3fMsLc=;
	b=0FUZw2gCqQ7btlnyGBjsUyQ0nfPa848qNXW5nKre6FejQNl+DUd80t+U/vL9vtS1/UVx
	 XFMw7vcp1J7Lmf1c60wS5B3+Zq+1hkfJ6VfiVlas/EhUYs+IckU4u1TqUMFDlVMWzb4Cm
	 4hBhe5uS+awJBVCyDjN7YndLPyFsXnl43B7yUQhui3oIGvnkLI4O5oYS3720g7tFLT7T0
	 zoFtmroBq/qgVasZVX2KEyNCObqoCBmQd0yvCdb4WgvnUvPgQRa+5z4M5lVXuaRsfyQQ0
	 hfIQdXgFRyRxeC3+I3cotK5tKG74jmMCPozrk3UzYly7KHUo+V75Orlf4thF7UOs/uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GtsPRL4L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60400606A31F;
	Wed, 16 Dec 2026 08:21:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GtsPRL4L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDA6F1F00936;
	Wed, 16 Dec 2026 08:21:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409290;
	bh=Fd5gtiYMFCDy2UqCkYI3PuWb/20g/X9fumXrr3fMsLc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GtsPRL4LhSDYyYYCfDbfS4x1UAB9dslvvchtN3ZJAm6MyS4l4pTpxwZFVhMAp6IyA
	 9QxUIi/OMf6hAdkZa3IYevtu4mt8EwYSUIX9kOVpdmR5lrtolEH4XC5YcQO28yevYc
	 0cyOoB+V6WoZF8cNkoHXDHtqJcMUJQjaDyBMEz8msJbkT0Kb8dti4r+b5dacqfO8n/
	 ollXGoAscQREXcF87KiCZogFDa0K6w8ly4KrZ7mryo/5erwRHX9BNhhpOBZY4qNOdI
	 loRzA68GvuO0BDgljc00Ifh4ldt2y1LaxZPrUPyDNFDMfqQ5ziXYqUGE4w0Fy5350b
	 J9lneibYznwww==
Message-ID: <sashiko-outbox-272483@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 08/25] ASoC: codecs: wsa883x: add VI sense capture
 DAI
Reply-To: sashiko-reviews@lists.linux.dev
To: "Srinivas Kandagatla" <srinivas.kandagatla@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216080323.19893-9-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261216080323.19893-9-srinivas.kandagatla@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 08:21:29 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ASoC: wsa883x: zero-based SoundWire port bitmasks in
  wsa883x_probe()
- [Low] ASoC: wsa883x: VI capture DAI rate_max 352800 masks 384000 Hz
  rate
--

commit 48d37e67a74f137f407b9cdcad597f9e7e4d65a8
Author: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

ASoC: codecs: wsa883x: add VI sense capture DAI

This commit moves the WSA883x VISENSE port into the SoundWire source port
mask, adds a separate VI capture DAI with its own stream runtime and ops,
and installs a bus_config handler to program SCP_HOST_CLK_DIV2.

> diff --git a/sound/soc/codecs/wsa883x.c b/sound/soc/codecs/wsa883x.c
> index 64391d654a08b..f901ef0f26ba3 100644
> --- a/sound/soc/codecs/wsa883x.c
> +++ b/sound/soc/codecs/wsa883x.c

[ ... ]

> @@ -1423,6 +1476,19 @@ static struct snd_soc_dai_driver wsa883x_dais[] =
=3D {
>  		},
>  		.ops =3D &wsa883x_dai_ops,
>  	},
> +	{
> +		.name =3D "VI",
> +		.capture =3D {
> +			.stream_name =3D "VI Capture",
> +			.rates =3D WSA883X_RATES | WSA883X_FRAC_RATES,
> +			.formats =3D WSA883X_FORMATS,
> +			.rate_min =3D 8000,
> +			.rate_max =3D 352800,
> +			.channels_min =3D 2,
> +			.channels_max =3D 2,
> +		},
> +		.ops =3D &wsa883x_vi_dai_ops,
> +	},
>  };

[Severity: Low]
Should rate_max be 384000 here?  WSA883X_RATES includes
SNDRV_PCM_RATE_384000, but soc_pcm_hw_update_rate() clamps hw->rate_max
to p->rate_max, masking out 384 kHz on the VI capture DAI.

[ ... ]

> @@ -1636,9 +1702,11 @@ static int wsa883x_probe(struct sdw_slave *pdev,
>  					WSA883X_MAX_SWR_PORTS))
>  		dev_dbg(dev, "Static Port mapping not specified\n");
> =20
> -	pdev->prop.sink_ports =3D GENMASK(WSA883X_MAX_SWR_PORTS - 1, 0);
> +	pdev->prop.sink_ports =3D GENMASK(WSA883X_PORT_BOOST, 0);
> +	pdev->prop.source_ports =3D BIT(WSA883X_PORT_VISENSE);
>  	pdev->prop.simple_clk_stop_capable =3D true;
>  	pdev->prop.sink_dpn_prop =3D wsa_sink_dpn_prop;
> +	pdev->prop.src_dpn_prop =3D wsa_src_dpn_prop;
>  	pdev->prop.scp_int1_mask =3D SDW_SCP_INT1_BUS_CLASH | SDW_SCP_INT1_PARI=
TY;

[Severity: Low]
Should sink_ports and source_ports use 1-based Data Port bit positions?
The enum values are 0-based (0..2 and 3), while wsa_sink_dpn_prop and
wsa_src_dpn_prop declare .num =3D WSA883X_PORT_* + 1 (DP1..DP3 and DP4).

In the SoundWire core, bit 0 is reserved for DP0 and
sdw_slave_sysfs_dpn_init() names sysfs groups from the set bit index, so
this exposes dp0_sink..dp2_sink and dp3_src instead of dp1_sink..dp3_sink
and dp4_src.

Using GENMASK(WSA883X_PORT_BOOST + 1, WSA883X_PORT_DAC + 1) and
BIT(WSA883X_PORT_VISENSE + 1) would match the port numbers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216080323.1989=
3-1-srinivas.kandagatla@oss.qualcomm.com?part=3D8
