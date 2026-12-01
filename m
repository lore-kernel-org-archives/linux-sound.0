Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131673;
	b=iokhfH1qlQ2lgedwhCJrNCUVJyRot5izNaRmzVuviQL7eUYZ6VTFgoa4vEaNN5vZER5q
	 3GQsk9e52241J9e+lcJW6vjAxDha43tK7A4OAnBS+4moH0K+npv2OEV57ScC2pNYKvaMx
	 pEw+pRsG2uSJoeQQpwNkLzwOkA8/avkuXE0tRmMJMa1Bwq2hgESv7axNY2Qd49RlmfoKi
	 GPHk23GpDy0drSG+g1l8FdvJSmWGX5yHIY8MaLrXQQIROvx42QiktximzpvzeRf3Lz8En
	 xO3C80KdTl8j5ZqNomobGgCneRkXAIACmbaKiSrcRLxuoj0crYO1RMdtrbk+L6hgfvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131673;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=nwM3N8h3rUcQTwRlKja5TQRTd8r7ltZR6LM4KAjnuak=;
	b=LY2QwsATtiZn1n92UPo4jBhulPn9/wDEXhU7h0fjaLeGkyTgZXwy2APdyjJcLFyk5GoN
	 qJsQ2iiYq9vwN42YWIz3t2qv2fK+P8htfRLE3VP6itIhLIN/Om31QygOyfmC4ctVz5iTi
	 4lXPf2MvZsa3FUGQMM3l6GLPJgg0EvfR8ByKLNUFYaVmLxFL5CkCNswrz1o+KAXD8okku
	 ZOecbA+oAGSo3+Es0cQQvTD56qWH5+gCKXFJQpt1WwRoLwJ9eCveuUXJKJdpYizOm4I1R
	 9lmW/PMV9HKG9upq68Z8Sp6U8uhpm6qZg1QTM4LKoQRMYUSVqEYGUqMDx2rQZk8/dTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SPoY20oq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D7E9606A31A;
	Tue,  1 Dec 2026 13:27:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SPoY20oq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12E6B1F000C1;
	Tue,  1 Dec 2026 13:27:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796131673;
	bh=nwM3N8h3rUcQTwRlKja5TQRTd8r7ltZR6LM4KAjnuak=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SPoY20oqFNGUctOBJ10h1cb6husGLS8DxOOANEHgnjTk92LQh4ZTGqQT861bDMU58
	 HXCX4c8owTao53QARi5zOhhU38lHBjfHcjzrfT2x4gPP7q7dj+NPraFmqJTWIP0mJI
	 lZA1QCyTGKSXxn11PQUUW6g6/RIYNNmo5FxRj1ESIvhe55x+y0q3tt8com4RE/7CZd
	 WBEfv96tsG8xvlZUmQ+11WBfpD3ZYDG5hfvQo0c26w++hFUPEkPS8yfSG3TXJXRdxp
	 6pq9ENEIeyFPgulAGGvPyGdrrRIK9c09Beqy9BsIw/a+mCJmk/zlffeo6H4DKmb7o+
	 DAKEJvPot75tw==
Message-ID: <sashiko-outbox-243397@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 24/24] arm64: dts: qcom: x1e78100-t14s: add WSA
 speaker protection VI feedback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Srinivas Kandagatla" <srinivas.kandagatla@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261201124753.196748-25-srinivas.kandagatla@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261201124753.196748-25-srinivas.kandagatla@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 13:27:52 +0000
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

commit 6af1c59f2e59cca09bc129347b90a78a9ba9b449
Author: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>

arm64: dts: qcom: x1e78100-t14s: add WSA speaker protection VI feedback

This commit adds the WSA8845 V/I sense DAIs, SoundWire VI ports, and WSA
macro VI capture DAI to the WSA Playback link, and sets #sound-dai-cells to
1 on both speaker nodes.

> diff --git a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi =
b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
> index 93c7e3a02041c..c5fb20ef9f1ca 100644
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
Does expanding sound-dai to 9 entries break dtbs_check validation against
Documentation/devicetree/bindings/sound/qcom,sm8250.yaml?

The sound node uses compatible =3D "qcom,x1e80100-sndcard", whose binding
caps codec sound-dai under ".*-dai-link$" at maxItems: 8.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201124753.1967=
48-1-srinivas.kandagatla@oss.qualcomm.com?part=3D24
