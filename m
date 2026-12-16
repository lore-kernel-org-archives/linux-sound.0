Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409663;
	b=SIJCTwSlC77OVKt5AVa42SgyZyZflK8BvWRdQ03OnKfXeRQGUOk0BMEUXtHhXLaJsUjU
	 hy1yRPvY2xUwhHqIjfJwy7jicW5i/BywpANBbsAfqMz3dFQFai6aUvHYu7oDtPK+lPcAH
	 IjlGyOGFygVO5QEPEx1WnNFeubOueKie5boGLzEojeGSngn9DaPC3Q7cjbhxiUOqw4aPr
	 Zr8QJxuGrzBaMggZae/olSzX4u0itaSwOVM6ay6ZYy36IenyWe07oa8uGv4A+ZGGAl8AW
	 Ucc576T81lbjDz+/SkcOxtDFVB/PhcfkewCkwahQG8lsvOhMpN3K5y6XH0HAafJw2gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409663;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oiwC1JwMhISCvgV8F038IHpQ6zUP9grM3GkEvsUWLpM=;
	b=SB7H+e68ktcaDSwkBRVtWexZYIwnZeB5XQpP3XnFRRBf72qviqlPFUBjPjtCm/poSzZy
	 4+s6vLtFJQq+Y4G5NGo/e2bzKUvq+l5Or1P/pPElpxkm0k4+6C0u/fvWhHmIvJHDYOuiu
	 ejLUTuy48F4SfIjJTDem7Qx2QylBv6XuXmpRf7oOn86gEiqQVXgnlXHz4ZHKQrUa23uXI
	 5PaxBA280zDtaXtgyyMdcKmfXPsdH3rNpDc+d2K3lANb565pmBHkbNKVmcCXBhqfiqa8u
	 Zo/8OYjGFBLUUVb2LU2XSfhHK3kChXDUonZvk/LZCFpRY5qLVchc1n5pHHgiPpltqwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LABLY1ZZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6A65606A321;
	Wed, 16 Dec 2026 08:27:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LABLY1ZZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D5BB1F00936;
	Wed, 16 Dec 2026 08:27:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409663;
	bh=oiwC1JwMhISCvgV8F038IHpQ6zUP9grM3GkEvsUWLpM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LABLY1ZZt5AXgAo09oRWs4EUCSOe+Y3SbCAnEynvudQupRDa/1VkHhIbHEjIXn3+9
	 8SeRPssOzkki4v4nwARvfBFQkMXxouXmqgIYmMHJcWbjYA/HXXgjDAp+B+FjWq2atK
	 DDITzM+DyYGHj8flgCpuJT6dEczb+px3fJr74915LK8okCo8EEmbUQoSUcORRN/zn5
	 s6aPBPlrEZoDyI148cYvUADDIkfZp1jbU0tQF0a9toTV70bG/OUEqJMvNj7wg0nv28
	 ZWewOi+0XiKgsX/RzV7CAROSpJ+l5mU6JqhLQKrYQ8VwejNqD5B+GB+ymVjFrzIKxz
	 lCDh0AV89RjTw==
Message-ID: <sashiko-outbox-272503@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 04/25] ASoC: qcom: sdw: add per-direction stream
 runtimes for multi_direction links
Reply-To: sashiko-reviews@lists.linux.dev
To: "Srinivas Kandagatla" <srinivas.kandagatla@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216080323.19893-5-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261216080323.19893-5-srinivas.kandagatla@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 08:27:43 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ASoC: qcom: sdw: direction filter leaks sruntime and skips
  master DAI
- [Medium] ASoC: qcom: sdw: invalid opposite-stream disable/deprepare
  state in hw_free()
--

commit 68a34df8d03163897b16c34a34d292613815e86d
Author: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>

ASoC: qcom: sdw: add per-direction stream runtimes for multi_direction links

This commit splits Qualcomm SoundWire stream setup, prepare, hw_free, and
shutdown by direction so multi_direction_codecs links can manage a separate
sdw_stream_runtime per direction.  It also filters codec DAI stream lookups
and setup by snd_soc_dai_stream_valid() and drops qcom_snd_sdw_get_stream().

> diff --git a/sound/soc/qcom/sdw.c b/sound/soc/qcom/sdw.c
> index b071d2a797885..c070e158c2eab 100644
> --- a/sound/soc/qcom/sdw.c
> +++ b/sound/soc/qcom/sdw.c

[ ... ]

> @@ -53,102 +99,165 @@ static bool qcom_snd_is_sdw_dai(struct snd_soc_pcm_=
runtime *rtd)

[ ... ]

> +static int qcom_snd_sdw_setup_dir(struct snd_soc_pcm_runtime *rtd, int d=
ir)
>  {

[ ... ]

>  	for_each_rtd_codec_dais(rtd, i, codec_dai) {
> -		ret =3D snd_soc_dai_set_stream(codec_dai, sruntime,
> -					     substream->stream);
> +		if (!snd_soc_dai_stream_valid(codec_dai, dir))
> +			continue;
> +
> +		ret =3D snd_soc_dai_set_stream(codec_dai, sruntime, dir);
>  		if (ret < 0 && ret !=3D -ENOTSUPP) {
>  			dev_err(rtd->dev, "Failed to set sdw stream on %s\n", codec_dai->name=
);
> -			goto err_set_stream;
> +			goto err;
>  		} else if (ret =3D=3D -ENOTSUPP) {
> -			/* Ignore unsupported */
>  			continue;
>  		}
> +		any_accepted =3D true;
> =20
>  		ret =3D snd_soc_dai_get_channel_map(codec_dai, &tx_ch_cnt, tx_ch,
>  						  &rx_ch_cnt, rx_ch);
>  		if (ret !=3D 0 && ret !=3D -ENOTSUPP) {
>  			dev_err(rtd->dev, "Failed to get codec chan map %s\n", codec_dai->nam=
e);
> -			goto err_set_stream;
> -		} else if (ret =3D=3D -ENOTSUPP) {
> -			/* Ignore unsupported */
> -			continue;
> +			goto err;
>  		}
>  	}
> =20
> -	switch (cpu_dai->id) {
> +	/* No codec DAI stored the stream; nothing to track via get_stream(). */
> +	if (!any_accepted) {
> +		qcom_snd_sdw_release_stream(sruntime);
> +		return 0;
> +	}

[Severity: High]
Can filtering by snd_soc_dai_stream_valid() here and in
qcom_snd_sdw_find_dir_stream() skip the SoundWire master DAI and leak
sruntime?

Only drivers/soundwire/qcom.c implements .get_stream; slave codecs like
wcd939x only implement .set_stream.  On sm8650-hdk, swr2 sets
qcom,dout-ports =3D <1>, so <&swr2 0> is registered as playback-only, yet
wcd-capture-dai-link pairs it with <&wcd939x 1>.

On capture startup, <&wcd939x 1> sets any_accepted =3D true while <&swr2 0>
is skipped.  qcom_snd_sdw_find_dir_stream() then returns NULL in prepare,
hw_free, and shutdown, breaking capture and leaking sruntime and its
kasprintf()-allocated name on every open/close cycle.

[ ... ]

> @@ -156,60 +265,85 @@ int qcom_snd_sdw_prepare(struct snd_pcm_substream *=
substream,

[ ... ]

>  int qcom_snd_sdw_hw_free(struct snd_pcm_substream *substream, bool *stre=
am_prepared)
>  {

[ ... ]

> +	if (rtd->dai_link->multi_direction_codecs) {
> +		sr =3D qcom_snd_sdw_find_dir_stream(rtd, substream->stream ^ 1);
> +		if (sr && sr->state !=3D SDW_STREAM_ALLOCATED &&
> +		    sr->state !=3D SDW_STREAM_RELEASED) {
> +			sdw_disable_stream(sr);
> +			sdw_deprepare_stream(sr);
> +		}
>  	}

[Severity: Medium]
Will this call sdw_disable_stream() and sdw_deprepare_stream() on sr in
SDW_STREAM_CONFIGURED?

If qcom_snd_sdw_prepare() sets *stream_prepared =3D true while the opposite
stream is still SDW_STREAM_ALLOCATED (e.g. VI sense off), and a later
prepare step such as q6apm_lpass_dai_prepare() fails, the BE stays in
SND_SOC_DPCM_STATE_HW_PARAMS.

A retry hw_params() with VI sense enabled then moves sr to
SDW_STREAM_CONFIGURED, and the next qcom_snd_sdw_prepare() returns early
on *stream_prepared.  qcom_snd_sdw_hw_free() then calls sdw_disable_stream()
and sdw_deprepare_stream(), both of which reject SDW_STREAM_CONFIGURED.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216080323.1989=
3-1-srinivas.kandagatla@oss.qualcomm.com?part=3D4
