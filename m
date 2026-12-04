Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407548;
	b=xiuG7hkmmnZfLts/+sq41KocODDIAs2FORFIIsrx8sQarNV4rLJGbJTBmFoZdNYRZKrS
	 hvH1h/5VRn2CW879Cq7B+jmePXusOzfwW3alGyb3jXhzjZftB5IqBppmaYLr4nQqdDkvj
	 0PyLR2VzVJlrhw7fx23Wf9GqiVMOgjNLjezZLVAWTCjFnhSh41xkn6i/ZOcyY+tG922DP
	 NTyuVo63WJXDZGCYmHcr3/3IX8xtCFHjw6YIy+GI+c7vmSo51g9NUhIRHho/UWGuR+lVA
	 TIhfV0yx74RxIUm3K1WhkWXyZzNTPwz6/q2fZeB2swW9QWyX0Ng7r48SGCvaRASwiOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407548;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=DrmiY14qioc9xqQ4tShSCHY1vctKzcFyQ1eY/UhgRQ4=;
	b=1iRkaSZAeJSb7pYNEr9LfYq5h7PfbcgDtARupn2Jd3Ph5qRff6j6RgAstIxHm+kTn8Ql
	 /cbwAjd2Ys6+gP746ABtUtxtMIIa4EE9eakdnSjABi/IDKsywP3313cECH3Q+tt8cAFDF
	 FKLNw8evFK/hE5Jp52qrsU+rKv6bAFSXUKe4844xcepMMBjpVMPOXfCNX62l/3MDmQuWX
	 ot/IXNDPZVFqOaA6nqNqAzsAJoTWfZsUZvMBFEGYR6fM04GyeZ1wlqCRxr1regMOjIOHB
	 Tn+xZrFMyfE2J+NLaOMgaOUk9Xw2ak3sfqMKl1Qb7xrC0vq9a+GlRCZQYq3Z4so0k5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CBfYSxAP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 005B1606C70D;
	Fri,  4 Dec 2026 18:05:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CBfYSxAP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50C9C1F01578;
	Fri,  4 Dec 2026 18:05:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796407547;
	bh=DrmiY14qioc9xqQ4tShSCHY1vctKzcFyQ1eY/UhgRQ4=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=CBfYSxAPRzLA0WqyfenPiMLixQNg3iubhXAeQaTh+fboAIPjQATIfmJlV69kQMeCk
	 cEKhXQVT0oNPLZ4DlttluZ6ugLOvEyRmtkqebxQ7bzvHzqHtugnC7gDCLfcJ2ZZhNr
	 bKNJIkr9dmMMAraZetMzTjCljtNZOJ6M8Q4ZIgSt0lnMbm9wvaOeL9zsxMIdnok/Lh
	 E/SWJBONzpze1FLA6w/c3NNkZZZPQw83JbZqngjJbHT//LFi5p2sFCgvFvTuZuCf2E
	 VDWHBu7dQifQH7FLw9hPRGP7LbxgF1W/ApS7SGMBP1pX7R/Re0fTpCZIIkAdFp2mNT
	 x4kth2e3sAgoA==
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v8 5/9] ASoC: qcom: lpass-va-macro: Add SoundWire
 microphone support
From: Mark Brown <broonie@kernel.org>
To: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
 linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
In-Reply-To: <20261201-add_shikra_support-v8-5-5e56d0ad3810@oss.qualcomm.com>
References: <20261201-add_shikra_support-v8-0-5e56d0ad3810@oss.qualcomm.com>
 <20261201-add_shikra_support-v8-5-5e56d0ad3810@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 18:05:36 +0000
Message-Id: <179640753686.164407.6765071033595737899.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1403; i=broonie@kernel.org;
 h=from:subject:message-id; bh=aHvpFRgyaHdpP7U2qaFBl5yb7L53Dc0kO8bmjhABd9g=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKFGT5V5BVbNezlm3ToYQjTzen+iavWLuQRYvmQ0Omix
 PnIesq/jlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAExklgPD/9RD34qz1fa2Kvjz
 Zh531Eky3dXaNu9DZ//08POH9XU9dBn+x/7iDzJp3X6Ve1J3586PfX3OF1Q2iOeXN01l6fq/+Pg
 UXgA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> The VA decimators can currently capture audio only from DMIC inputs.
> Add support for routing audio from SoundWire microphone (SMIC) inputs
> as well.

> +static int va_macro_put_dec_mux(struct snd_kcontrol *kcontrol,
> +				struct snd_ctl_elem_value *ucontrol)
> +{
> +	struct snd_soc_dapm_widget *widget = snd_soc_dapm_kcontrol_to_widget(kcontrol);
> +	struct snd_soc_component *component =
> +		snd_soc_dapm_to_component(widget->dapm);
> +	struct soc_enum *e = (struct soc_enum *)kcontrol->private_value;
> +	unsigned int val;
> +	u16 mic_sel_reg;
> +
> +	val = ucontrol->value.enumerated.item[0];

...

> +	/*
> +	 * This mux selects the input domain of the decimator, so ADC_DMIC_SEL
> +	 * has to follow it. When both sub muxes have an input selected the
> +	 * decimator stays powered across the switch, so va_macro_enable_dec()
> +	 * does not run and would leave ADC_DMIC_SEL on the previous domain.
> +	 */
> +	snd_soc_component_update_bits(component, mic_sel_reg,
> +				      CDC_VA_TX_PATH_ADC_DMIC_SEL_MASK,
> +				      val ? CDC_VA_TX_PATH_ADC_DMIC_SEL_ADC :
> +					    CDC_VA_TX_PATH_ADC_DMIC_SEL_DMIC);

The value ends up being constrained by this ternery but we should really
validate the enum passed in from userspace.  Should we also have some
sync with DAPM here - I think these get read during power up?

-- 
Mark Brown <broonie@kernel.org>
