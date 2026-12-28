Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798470276;
	b=XzG00w+Wz5PiDnExjfS3FwZqv0XmAruE43PBBVHGigEPcbDzunVLdY/ShncNJ22VBoFS
	 GcmNkx0VxkmO/gpKCJP8Nle765OiFlhK0Vi/JWoPLFgGNkNQ5fJrYFVBdH6jITxrO1ocq
	 hfOUCXRKoIAI+H66bQxGqY6y26sBXqEDljuyz2ZAfQ23JLZ4wUqEv+F8m1tDgU0roRkqF
	 cPCSXoL1WYzUEFG8T4llGrBPuWTSLe4heZZfTxyqBAEL4bPDa3gfusZrfnG0fDtraOAwt
	 vt/QVvEVc6OuhtZC5j1inw+7wsPgH+cI0nEDDbmbb4lqyRL0IrzMHft4ZG0OqHNmDgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798470276;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ssEj0Uk2WvH+6e5+RAIttyVDDZwXO0KXorvYx5K1CjI=;
	b=Wf+2hWZZ2hNVb97rg1OUopyUuu49fnVM9eo6Djq3G53BWyTK+hyELfPftRJBy5/oNnGj
	 PFKg2a8MedvlB0xswMTXdNiIiUyIvtsS62CtECzyE1wWRhGWto2yKeBCtV1J3s4+G+mXH
	 onv1vW1B2qbGoO08zEKBcEFpOrlyTYDTDDcNXMt/d8e7lSfz8csQxLQWjU7VMZlTppbS4
	 5QUyrmjllmCg9Q+a1rNDlYprDHpkeFb+wHA5UT0tbtwkoz3h+i6zQ22ePmsgRea/TaP2d
	 pAyjUuUtCfpMLsFKQAyErfhL5sKq7R1zWJ83DFmNnpyd9nS9GNPlvY5hvt85k/RkD7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QjKUDvUN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C5D5606A31F;
	Mon, 28 Dec 2026 15:04:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QjKUDvUN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F41181F000D9;
	Mon, 28 Dec 2026 15:04:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798470275;
	bh=ssEj0Uk2WvH+6e5+RAIttyVDDZwXO0KXorvYx5K1CjI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QjKUDvUN3ZsBITXg7OplFYzy5krcKmX0IH0wgK/o6LgW95QmrbUtxMqAD1j4zG0M1
	 q2xjVe9jjT0QzYY07ohBCHQrSxjGvSgaFSqxbhzWWn5inY8plBs9jMNzYNzJ2X5qIe
	 ZIIXx9z9/AMz/BfXpuZADjUvy1/ttoM3UF3Ci53CU6sI2noQ8KtwTJYVRPGq0cUa8l
	 0taRNS0ZfwF0pDtztgAIJ3Oeh407K0zFLvdBFTcl3kUg89YxND3V/WSIwwJW3RVeIe
	 q7w41EqbY2zSukz11flIpOk4PRLYY3ERxx9U6FHAOyCCANsVbZ3AZqoF3qTeKQeXuC
	 PHhAQke9wNg+w==
Message-ID: <sashiko-outbox-290566@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/7] ASoC: qcom: qdsp6: q6afe-dai: Add PCM port DAIs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stephan Gerhold" <stephan.gerhold@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261228-qdsp6-pcm-v1-4-27884c52e380@linaro.org>
References: <20261228-qdsp6-pcm-v1-0-27884c52e380@linaro.org>
 <20261228-qdsp6-pcm-v1-4-27884c52e380@linaro.org>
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
Date: Mon, 28 Dec 2026 15:04:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: qcom: q6pcm_set_tdm_slot() allows negative INT_MIN slots
  on 32-bit
--

commit 2158cba41da0c744912a7a4eff556875a2c54a18
Author: Stephan Gerhold <stephan.gerhold@linaro.org>

ASoC: qcom: qdsp6: q6afe-dai: Add PCM port DAIs

This commit adds Q6AFE PCM port DAI definitions, DAPM widgets and routes,
and DAI operations including format, TDM slot, hw_params, and sysclk
handling.

> diff --git a/sound/soc/qcom/qdsp6/q6afe-dai.c b/sound/soc/qcom/qdsp6/q6af=
e-dai.c
> index ddcae0c382fe3..479b4466965f4 100644
> --- a/sound/soc/qcom/qdsp6/q6afe-dai.c
> +++ b/sound/soc/qcom/qdsp6/q6afe-dai.c

[ ... ]

> @@ -282,6 +284,97 @@ static int q6tdm_hw_params(struct snd_pcm_substream =
*substream,
>  	return 0;
>  }
> =20

[ ... ]

> +static int q6pcm_set_tdm_slot(struct snd_soc_dai *dai, unsigned int tx_m=
ask,
> +			      unsigned int rx_mask, int slots, int slot_width)
> +{
> +	struct q6afe_dai_data *dai_data =3D dev_get_drvdata(dai->dev);
> +	struct q6afe_pcm_cfg *pcm =3D &dai_data->port_config[dai->id].pcm_cfg;
> +
> +	if (!slots) {
> +		pcm->frame_bits =3D 0;
> +		return 0;
> +	}
> +
> +	/* 16, 32, 64, 128 or 256 bits per frame with 16-bit slots */
> +	if (slot_width !=3D 16 || !is_power_of_2(slots) || slots > 16) {
> +		dev_err(dai->dev, "invalid slots %d with width %d\n",
> +			slots, slot_width);
> +		return -EINVAL;
> +	}
> +
> +	if ((tx_mask | rx_mask) & ~GENMASK(slots - 1, 0)) {
> +		dev_err(dai->dev, "invalid masks %#x/%#x for %d slots\n",
> +			tx_mask, rx_mask, slots);
> +		return -EINVAL;
> +	}
> +
> +	pcm->frame_bits =3D slots * slot_width;
> +
> +	return 0;
> +}

[Severity: Low]
Can a negative slots value of INT_MIN bypass the validation here on
32-bit architectures?

When slots is INT_MIN (0x80000000), is_power_of_2() returns true on
32-bit kernels and slots > 16 is false.  GENMASK(slots - 1, 0) and
slots * slot_width then hit signed overflow and shift-out-of-bounds
undefined behavior, leaving 0 in pcm->frame_bits.

This is reachable from a malformed device tree with
dai-tdm-slot-num =3D <0x80000000> and a non-zero slot mask, because
snd_soc_of_parse_tdm_slot() reads an unchecked u32 that
qcom_snd_apply_dai_tdm_slots_cfg() passes to snd_soc_dai_set_tdm_slot().

Checking slots < 0 before is_power_of_2(slots) would close this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-qdsp6-pcm-=
v1-0-27884c52e380@linaro.org?part=3D4
