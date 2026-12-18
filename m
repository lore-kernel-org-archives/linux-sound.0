Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588743;
	b=WvWWGoL4cbxVg2DVscO2XVbBAmR2Ud/wfsJCuf2ckDs+lt/EqD3dqROIyJd+tsj49l1E
	 CYmTtNUnXQsT0aMaTpDYL5CYt3/rpxMRg7RsarWqpJfdBVYlOWTWMoqMGKYCIsIGaY1yJ
	 S9PH1TIRA0Cfb0YXkbonOiV8cCOsx2H5Fl0gtOFe6ZCcUXMvXRiSyZ5DKYxE1t311dABG
	 OyH1wZTkJ6oyxkk4d7vtXF8HSCeI+bancynte2dqSQU3mQ/n0Z9Fc0uP1PVnxgkKJXAvQ
	 UGA0QpPLy2HKiyOTmKqPdxlGq/M1sasAu+Y3gkVgwiDqCeL9X7LXxyQxJK2ITwKhL4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588743;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZJNC/xreFMxEKO4WKxdR5zrZMkZ6Lqo1SfhpjHi2dqs=;
	b=tUpH0I23GyAr1XuUuUmGBj/JnIMNWdOvxUK9jnFE5hk4QcSXdW3+sG92QfBCbIZCMCV0
	 f1F0/ulbKUsz1Tp35oj/HRr768s4ub6tU+Dp/ZYA/SUShzufuGyYdSDtUF+E1FpmKbwas
	 cGwVexRkwU3OYkOPyoTZMO63VpsE4hoWEkfcmBk42N5Vo4qU9mQuuPALIbhDEaHnm4vUD
	 g/0cugWF7YuNhBNQkzZZ0doS2cx4eMOqZ3RPXOue2AA55+74l9V0zbcqFX+h8qIessy46
	 lG4JfbzSWUQwinuPpot401d8kIbWC+xisHqPbiYKnNYMKnbZ1DNQqhPOtgoF4EIRAUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NTi1GaAh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E43D606A334;
	Fri, 18 Dec 2026 10:12:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NTi1GaAh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A13E1F000DB;
	Fri, 18 Dec 2026 10:12:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797588743;
	bh=ZJNC/xreFMxEKO4WKxdR5zrZMkZ6Lqo1SfhpjHi2dqs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NTi1GaAh/5kCWaEmEsfY6HjPkRaMVHRrKgIXaYI5GWmGri3xDgL1Lv7TPIdNIM+aa
	 RfMSGGD4PAveORDYPWVucU6MwZJ5g7JpdwTHzX4pABV1P89189re5Pt7GNOxjkZukn
	 yXSVAxjlNMsk6hTxMzcDZN3+LeMrp2V2RmvOz2tLyH9Plluo8jZk7DCmT/DwUT1Bhb
	 lZZj1YThRKOoaoCFGqWeY/Pgeu8dWu8nEwJuoz+1LJ+B6xxpC878WM3F59w0GaaC5D
	 6ExXXuq0wiZ4SfD0bu1lUVHB1mnKGd4FTGmRdRmAjTm5WXcy90JNFAbImkbkiPG3Qz
	 ruW+Q2g54DW0w==
Message-ID: <sashiko-outbox-277274@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: dt-bindings: qcom,lpass-cpu: allow up to 4 iommu
 entries
Reply-To: sashiko-reviews@lists.linux.dev
To: "Neil Armstrong" <neil.armstrong@linaro.org>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218-topic-sm8650-lpass-bindings-iommu-fix-v1-1-06f9585b979f@linaro.org>
References: <20261218-topic-sm8650-lpass-bindings-iommu-fix-v1-1-06f9585b979f@linaro.org>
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
Date: Fri, 18 Dec 2026 10:12:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: qcom,lpass-cpu: widening iommus maxItems lacks
  allOf constraints
--

commit 10b7122a431b9edc25f1aaddfa71cb7a5ce668bf
Author: Neil Armstrong <neil.armstrong@linaro.org>

ASoC: dt-bindings: qcom,lpass-cpu: allow up to 4 iommu entries

This commit increases the top-level maxItems for the iommus property in the
qcom,lpass-cpu DT binding from 3 to 4 to accommodate the SM8650 LPASS HDMI
DMA SID.

> diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml =
b/Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml
> index f431173a0e880..eee805b96f127 100644
> --- a/Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml
> +++ b/Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml
> @@ -57,7 +57,7 @@ properties:
> =20
>    iommus:
>      minItems: 2
> -    maxItems: 3
> +    maxItems: 4
>      description: Phandle to apps_smmu node with sid mask
> =20
>    dma-coherent: true

[Severity: Low]
Should the allOf branches constrain iommus per compatible?

None of the allOf branches restrict iommus, unlike reg, clocks, and
interrupts.  Raising the top-level maxItems to 4 allows
qcom,sc7180-lpass-cpu and qcom,sc7280-lpass-cpu nodes to pass dtbs_check
with a fourth iommus entry.

At the same time, qcom,sm8650-lpass-cpu remains unconstrained between 2
and 4 entries even though its branch requires the HDMI reg and interrupt
entries.  Capping iommus at maxItems: 3 for sc7180 and sc7280 and
constraining it for sm8650 would keep validation strict.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-topic-sm86=
50-lpass-bindings-iommu-fix-v1-1-06f9585b979f@linaro.org?part=3D1
