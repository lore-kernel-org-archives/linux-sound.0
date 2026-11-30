Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796075112;
	b=GwgFmgeM5/g4n2wqoMzS+NMSRFTZpbJyxcuXwMJbkz1/WvpdTHQIwHXgMtRCoaIM9vtr
	 VdzBFV7cS15tMFHwxktShGQGiJXB0OxhiN17avig346aD9K82bn5eYAAd5ZNiDRYUJKd8
	 78NRarNBuckEgvFtoUIVAcwZAmF6YoDJ3ZC6aoAAhzjmA8lRMQkVECTjVBrZ4nCvehxq8
	 71OnuNHhgSB2HdMIBofMHY4mvZ6desmFZKS8UpdxvAVaWxeJcQaR53kMTv+ClJQN5tRZ0
	 m983HrC6WxFglKlXycBn8NQP5zy9S9BLjqDDO2quj3ZzUjvvuUtaJgFEIntw2PLeO7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075112;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=olUEO68gnHh2gRca4LlNK+A3CZX9bKhFkixEsUNXeBI=;
	b=jWeNBqrszsKl35vewSeh49PpWrChXq2Q/vkXXh8Bzqt049ugF2NtkMT9rE9ZXlGav49h
	 9jN0zFQJGFAgRuFOmgyKoW/M978lmbhllRI4BKobveTjK8Fi1UyCF+v4wExYjkiYUhbFv
	 CNfZ6uq8G8jBN8YCzlkR4krczstzUEgOYZAAFIrtIrOpsrBww8tdJIz9gzicoS9kp3raP
	 VsRtWAseZZHI5HPG2WaHxstUyYTsralp5Tv6+zxCoFrF7JYU7wtHJX2fQf20RoFaCZgyR
	 uUoN4NRQXExlw7I2m3iDIf5NU0X/zAYXZkAUt8xgKTPvS2gfltN6cqvG3oV6+VA+AeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lX32TCDB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BACB606A32E;
	Mon, 30 Nov 2026 21:45:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lX32TCDB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B12B41F00896;
	Mon, 30 Nov 2026 21:45:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796075111;
	bh=olUEO68gnHh2gRca4LlNK+A3CZX9bKhFkixEsUNXeBI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lX32TCDB7e9gJiS2JWjljqcz/msTU7VQ8NQTqrWy3exUCUoRXYzAoEskbLfoIGLwj
	 AQkW+b27kgzlYqsOTYlyQpQCQL8mGMcsX4EmYa7r8tQCbDkhvvBfbQ3bVjgX9B0juZ
	 Q5EBBzdUwJzn3t1pncOapiQw5ak7YJfWmoIoOQHR5vqujV3d46WzPjKPJQynLv9NQK
	 ygaxvEtFIteTJR0B7kBVCu13d4ve+gJ85A9agX4X1QwYBiIh2Z0WHKLJbZpr1vGGVy
	 Rl3bAkrX/Vug5wfpoF6B2wrIkLBrqYrpxFYdifuoXQt0uzZ4neyKSgFosFvvy5/vXT
	 ox0cCzMs8p1Wg==
Message-ID: <sashiko-outbox-242039@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 24/24] arm64: dts: qcom: x1e78100-t14s: add WSA
 speaker protection VI feedback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Srinivas Kandagatla" <srinivas.kandagatla@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261130212258.7376-25-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261130212258.7376-25-srinivas.kandagatla@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 21:45:11 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: x1e78100-t14s: wsa-dai-link codec sound-dai
  exceeds maxItems
--

commit f59e719ef83cc20d4f1e115929999321b25a2b79
Author: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>

arm64: dts: qcom: x1e78100-t14s: add WSA speaker protection VI feedback

This commit adds the WSA8845 V/I sense DAIs, SoundWire VI ports, and the
WSA macro VI capture DAI to the WSA playback link for speaker protection on
the Lenovo ThinkPad T14s.

> diff --git a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi =
b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
> index 1536ad8d47933..2c7166e15097d 100644
> --- a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
> +++ b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
> @@ -477,8 +477,20 @@ cpu {
>  				sound-dai =3D <&q6apmbedai WSA_CODEC_DMA_RX_0>;
>  			};
> =20
> +			/*
> +			 * WSA SPKR playback-side codec DAIs plus the WSA
> +			 * speaker-protection VI capture-side DAIs. One MM1
> +			 * playback open brings up both chains via the
> +			 * machine driver's multi_direction_codecs flag;
> +			 * the SP<->SP_VI control link in the tplg handles
> +			 * the DSP-side pairing.
> +			 */
>  			codec {
> -				sound-dai =3D <&left_spkr>, <&right_spkr>, <&swr0 0>, <&lpass_wsamac=
ro 0>;
> +				sound-dai =3D <&left_spkr 0>, <&right_spkr 0>,
> +					    <&swr0 0>, <&lpass_wsamacro 0>,
> +					    <&left_spkr 1>, <&right_spkr 1>,
> +					    <&swr0 10>, <&swr0 11>,
> +					    <&lpass_wsamacro 2>;
>  			};

[Severity: Low]
Does expanding sound-dai to 9 entries break dtbs_check against
Documentation/devicetree/bindings/sound/qcom,sm8250.yaml?  That binding
validates qcom,x1e80100-sndcard and caps codec sound-dai at maxItems: 8.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130212258.7376=
-1-srinivas.kandagatla@oss.qualcomm.com?part=3D24
