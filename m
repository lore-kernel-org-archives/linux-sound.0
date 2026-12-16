Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409453;
	b=q2zJtWW5SNRMBiZxvmH+LcAnLj0zKbpWgk57jLkWSWQC3h7HJkLYla0eB4gskEi62BdT
	 xI60q/R6trFg3ipVx+SvtAfnWdOKKe5GY9meYq8weXXpef2w20MH4HgrNTFYorW3q8qGG
	 u/6bA5utJi/XBWnX49nV/f16hc37AnlkkvoSVlYA2toW3dabtwq6AxRzq3psQEwb7Vbmi
	 oDnMh1i5hNJX/iynqTV/x5kdiAIvD3+w+Nnz1sSVZ4+c1uCqOOi60ld39WTCxYnRiRe0T
	 wKbnfgjtkMDaiLCi7yzK4p8ZOogsvZleoFVSUIaUTI2UzBD/ELYYkyNi51pCx3WDzSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409453;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rUXHvn7MQdbZZam0B8H3+X696RYvP5zlig11nE2HCRQ=;
	b=mbxDJ205iS6i1Na4gj1SHBAxndFdWSNRfP+2TZ871hCudgbXvxhmFTelqgIXqiQ8e5hK
	 V6RdRpayiIbaVqx2xrNSLkBAePpF4j4BoVPyLhDWtSQx47MKftHMWz7Nix3S/1QxaifrI
	 7u1jRok+BGijLkBl/doxLj19UR6Svi1/wvDaQAmC3Ov+ShoCK44fU+TAe7x+Ww+tZKk5v
	 YlWlvpUfFmhqkuA45YRmGDqYvOh+Efgd4GYnXEuHTcNtH2lzxu4v8heapsKBz2aiyyK5C
	 /w1bKGzzjtU8YTlRtFLsiFdeKRUkjlTbtDwbh6CU3DTbQDp0ctN+G/Lz+LT6P4Hl1YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iT4EaQhs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5972606A326;
	Wed, 16 Dec 2026 08:24:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iT4EaQhs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 513291F01565;
	Wed, 16 Dec 2026 08:24:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409452;
	bh=rUXHvn7MQdbZZam0B8H3+X696RYvP5zlig11nE2HCRQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iT4EaQhsHDGsV4sCjIIx/A195HXJFyOk2003K4aZ65eakKjtVjGmfE4qQznQ4DT39
	 sd2Fip1jReWjZP9C/GUI0nhEssAsgbYc5RyEJwZ1fHq0wiaifpB/bL5lTBkG4G8IdQ
	 26+Ooo6bQJISkQzJBmv70N6E9qUwOEAu2U9U6Gi+rsFz5fDkpLZI3xPP0m0usqaxTv
	 4/jf6KKHdpUNlPltnUVkGxPkohMl1q0qlGLYQk2NKihe8xrogJDKMT3zcUlVugYpSs
	 oICqK/8ZdxYid+zWbIWAG7Vzlp08v6H09YYz4Lq7Obp7Oa5mNdm1GlZpQb+KEVzeV6
	 KT7S+cwVOvtzA==
Message-ID: <sashiko-outbox-272494@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 07/25] ASoC: codecs: wsa884x: add VI sense capture
 DAI
Reply-To: sashiko-reviews@lists.linux.dev
To: "Srinivas Kandagatla" <srinivas.kandagatla@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216080323.19893-8-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261216080323.19893-8-srinivas.kandagatla@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 08:24:11 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: wsa884x: 0-based SoundWire port bitmasks in
  wsa884x_probe()
- [Medium] ASoC: wsa884x: stale slave and channel double-count in
  wsa884x_vi_hw_params()
--

commit cba4e0236c217623c3f659e0fffb5413fbb6344e
Author: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

ASoC: codecs: wsa884x: add VI sense capture DAI

This commit moves the WSA884x VI sense port from sink to source, densely
packs the sink port properties array, and adds a capture DAI with its own
SoundWire stream runtime and callbacks.

> diff --git a/sound/soc/codecs/wsa884x.c b/sound/soc/codecs/wsa884x.c
> index f58ce92c46d40..0409e7c5357f7 100644
> --- a/sound/soc/codecs/wsa884x.c
> +++ b/sound/soc/codecs/wsa884x.c

[ ... ]

> @@ -1767,6 +1774,27 @@ static const struct snd_soc_component_driver wsa88=
4x_component_drv =3D {
>  	.num_dapm_routes =3D ARRAY_SIZE(wsa884x_audio_map),
>  };
> =20
> +static int wsa884x_vi_hw_params(struct snd_pcm_substream *substream,
> +				struct snd_pcm_hw_params *params,
> +				struct snd_soc_dai *dai)
> +{
> +	struct wsa884x_priv *wsa884x =3D dev_get_drvdata(dai->dev);
> +
> +	if (!wsa884x->port_enable[WSA884X_PORT_VISENSE])
> +		return 0;
> +
> +	wsa884x->vi_port_config =3D wsa884x_pconfig[WSA884X_PORT_VISENSE];
> +	wsa884x->vi_sconfig.frame_rate =3D params_rate(params);
> +	wsa884x->vi_sconfig.ch_count =3D 2;
> +	wsa884x->vi_sconfig.bps =3D 1;
> +	wsa884x->vi_sconfig.type =3D SDW_STREAM_PDM;
> +	wsa884x->vi_sconfig.direction =3D SDW_DATA_DIR_TX;
> +
> +	return sdw_stream_add_slave(wsa884x->slave, &wsa884x->vi_sconfig,
> +				    &wsa884x->vi_port_config, 1,
> +				    wsa884x->vi_sruntime);
> +}

[Severity: Medium]
Can repeated hw_params() calls without an intervening hw_free() leave a
stale slave attached to vi_sruntime or double-count channels?

ALSA allows userspace to invoke SNDRV_PCM_IOCTL_HW_PARAMS again from
SNDRV_PCM_STATE_SETUP or SNDRV_PCM_STATE_PREPARED without calling
hw_free().  If the VISENSE switch is turned off between calls, returning
0 early leaves the slave attached in SDW_STREAM_CONFIGURED, so
qcom_snd_sdw_prepare() still prepares and enables DP5.

If VISENSE stays enabled across repeated hw_params() calls,
sdw_stream_add_slave() calls sdw_config_stream() again, which adds
another 2 channels to vi_sruntime->params.ch_count and fails with -EINVAL
on any rate change.  Calling sdw_stream_remove_slave() before
reconfiguring or returning early would avoid both issues.

[ ... ]

> @@ -2091,9 +2154,11 @@ static int wsa884x_probe(struct sdw_slave *pdev,
>  					WSA884X_MAX_SWR_PORTS))
>  		dev_dbg(dev, "Static Port mapping not specified\n");
> =20
> -	pdev->prop.sink_ports =3D GENMASK(WSA884X_MAX_SWR_PORTS - 1, 0);
> +	pdev->prop.sink_ports =3D GENMASK(WSA884X_MAX_SWR_PORTS - 1, 0) & ~BIT(=
WSA884X_PORT_VISENSE);
> +	pdev->prop.source_ports =3D BIT(WSA884X_PORT_VISENSE);
>  	pdev->prop.simple_clk_stop_capable =3D true;
>  	pdev->prop.sink_dpn_prop =3D wsa884x_sink_dpn_prop;
> +	pdev->prop.src_dpn_prop =3D wsa884x_src_dpn_prop;
>  	pdev->prop.scp_int1_mask =3D SDW_SCP_INT1_BUS_CLASH | SDW_SCP_INT1_PARI=
TY;
> =20
>  	wsa884x_reset_deassert(wsa884x);

[Severity: Medium]
Should pdev->prop.sink_ports and pdev->prop.source_ports use 1-based
SoundWire data port bit positions rather than 0-based enum
wsa884x_port_ids indices?

SoundWire core treats source_ports and sink_ports as 1-based bitmasks
covering bits 1..14 (matching .num =3D WSA884X_PORT_* + 1 in the dpn_prop
tables), and sdw_slave_sysfs_dpn_init() creates dpN_src and dpN_sink
sysfs directories directly from the set bit positions.  Using 0-based
indices exposes dp4_src instead of dp5_src for VISENSE, creates an
invalid dp0_sink for control port DP0, and swaps DP4 and DP5 directions
in sysfs.

Using GENMASK(WSA884X_MAX_SWR_PORTS, 1) & ~BIT(WSA884X_PORT_VISENSE + 1)
for sink_ports and BIT(WSA884X_PORT_VISENSE + 1) for source_ports would
match the 1-based port numbers in wsa884x_sink_dpn_prop and
wsa884x_src_dpn_prop.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216080323.1989=
3-1-srinivas.kandagatla@oss.qualcomm.com?part=3D7
