Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409585;
	b=LiXzLBLpd+QeV/7nVR0A/QGlnqk5TtwgfWSOhvpj67l8wvrovsyGPiveMcojFpvB9HrR
	 rDtA4qEOU+6SPTY3PGT9yBIRKnG7Yi9o5Wif4KJLoGjVOmxO3ZKRXtEYV6REEpZ5jxGIh
	 DLb/Cw5/tLXXqtKd2s5z50jruegzS8f3m9C8adyzTQ7tA7siFHXYcaWDIqv9x7uI8Ol66
	 iiqK7OHcNjHtd63ZBmSYAHiTYhuUSA9M1aE86XK6/FuuPBBwW/5quxIi/7N49RbkeGD8s
	 TSAu8dYhZbY19QQX10UIWC4MhAT9UZyglb51e2PquHhk7DZ8uFrNONdivarwPG438Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409585;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YIK4N74WiZ3jUIPOhNhi0SI1JInKjopJqkkB8xBZTqc=;
	b=EejSh7UXZpbcfyKIHE9gsLINIr/QrzXndElMXECPs6KIiJ15X0LddIPRYJU7qfFz5smy
	 iPgb2/cNCjyvTVe717SBgxb62HatiiSAOj3VBuNSLEZTi4JFagDZd4AYeCwD4bcOo3bl8
	 NeKK8n/oKrEaO1crOqTJj8u063pbVKk4fk55gopVatep5wXwxPMzspJXAsMUJOUuL8ldi
	 5e77cEY/mDvJdhiQnNKmshdpt6NvwdWM0MJ4iSAeDillE9H5pQQbFj3BcI7cZIOgUuDMX
	 49ZUi1FXHjuwsT3JdthRyz6X/eKLmV080DRdjMsGoWPiAsMm4Ea8L5rxuNlRwwQoAAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jI19DOYi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 463D1606A31F;
	Wed, 16 Dec 2026 08:26:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jI19DOYi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B06801F00936;
	Wed, 16 Dec 2026 08:26:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409584;
	bh=YIK4N74WiZ3jUIPOhNhi0SI1JInKjopJqkkB8xBZTqc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jI19DOYiAKmYeOvWcysZwqF5TyJzyeCDwFZ3MQJA/p0a1pHyqlxJzsrjtQ/Uw6297
	 3gm+RXk196CL2/VwiY2p5dcIePYURPDxsec1vSZx+3niW6C34JNYnAikKAO8YXjjKZ
	 Xpq2SgdkMsbLtgR5a84L8NgWG2kCfvAECpmLAOKdrBmFo7NrK9hmO71YFc5BtnzGhk
	 Zg3vRHYx3LaTYUbrLDcu4JmQ901kXP78bXmbk2Hi9yIv4F5JHqmIIU27RSaJ5YuzqZ
	 x97DiTD+zUqgUZigfcVqiQu8auAQV9z174NV6ksedkNXgsoR8NahoFJaHW3fTM2FsE
	 WKd5di3vK9j1Q==
Message-ID: <sashiko-outbox-272500@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 18/25] ASoC: qcom: audioreach: pin
 SPEAKER_PROTECTION_VI media format
Reply-To: sashiko-reviews@lists.linux.dev
To: "Srinivas Kandagatla" <srinivas.kandagatla@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216080323.19893-19-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261216080323.19893-19-srinivas.kandagatla@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 08:26:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: qcom: dead sp_vi_cfg overrides in
  audioreach_set_media_format()
--

commit 302b3614e7ed36a566121b9ad7148bbfb479cf76
Author: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>

ASoC: qcom: audioreach: pin SPEAKER_PROTECTION_VI media format

This commit overrides the sample rate and bit width to 8 kHz and 32 bits
in audioreach_set_media_format() for MODULE_ID_SPEAKER_PROTECTION_VI and
for any MODULE_ID_CODEC_DMA_SOURCE in a subgraph containing it.

> diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/aud=
ioreach.c
> index 19cbb6098fe32..ce6e807079afd 100644
> --- a/sound/soc/qcom/qdsp6/audioreach.c
> +++ b/sound/soc/qcom/qdsp6/audioreach.c

[ ... ]

>  int audioreach_set_media_format(struct q6apm_graph *graph,
>  				const struct audioreach_module *module,
>  				const struct audioreach_module_config *cfg)
>  {
> +	struct audioreach_module_config sp_vi_cfg;
>  	int rc;
> =20
> +	/* The VI module and its codec DMA source always run at 8 kHz, S32_LE */
> +	if (module->module_id =3D=3D MODULE_ID_SPEAKER_PROTECTION_VI ||
> +	    (module->module_id =3D=3D MODULE_ID_CODEC_DMA_SOURCE &&
> +	     audioreach_sg_contains_sp_vi(module->container ?
> +					  module->container->sub_graph : NULL))) {
> +		sp_vi_cfg =3D *cfg;
> +		sp_vi_cfg.sample_rate =3D 8000;
> +		sp_vi_cfg.bit_width =3D 32;
> +		sp_vi_cfg.bits_per_sample =3D 32;
> +		cfg =3D &sp_vi_cfg;
> +	}

[Severity: Low]
Does the MODULE_ID_SPEAKER_PROTECTION_VI branch here have any effect?

audioreach_speaker_protection_vi() only reads sp_op_mode, num_channels, and
channel_map[], so sample_rate, bit_width, and bits_per_sample are never sent
to the DSP for the VI module.  Unless a media-format command for the VI
module is missing, that branch only makes an unused stack copy of cfg.

Similarly, audioreach_codec_dma_set_media_format() never reads
bits_per_sample (nothing in sound/soc/qcom/qdsp6/ does), so
sp_vi_cfg.bits_per_sample =3D 32 is a dead store.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216080323.1989=
3-1-srinivas.kandagatla@oss.qualcomm.com?part=3D18
