Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401211;
	b=ZL5t8vU30R+DLHPbgkMoFxbdP2e1Qm4rrRNWsRrm8ri4G9jIoNYHFKelKXe0Yajt03ck
	 rFWzxCReyJCLJdPZSVtlZxKREA8ZSB9ppQ5n7aeH7A8ELPpXBraC6fyQlnC3/kgn/fOcZ
	 ZPz6ZEOYw1w09w3cFb2fzaQawasAOspOMJ2V8wIIBDIEvDwDk3DwD3rBPAiAPnG90P/ZT
	 ojeNN6GWpbQAZlCakooWFVtB/ykUaSzN+IKP+ojjj4TEZ1XSh8CDcFY9fRyxbLGdhIbMU
	 mnLQSJeBS4uGIcWDzhJGL34W3rEqG8P8PBOUvtzJ377xeFo0EDM2VDApySCE8OIe/PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401211;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=xQwxhEbNdvMS4W/9esKnI6OsknIij4tueM+3zAhUo8M=;
	b=SdNGuTV5X7u2w3kAcs5OmqqlPKHjRnBUrzI0f1tIFGsIEHGmwzpqsCMiqIfDCtB2bApv
	 uB4Fs8E4aaGqqwQgODPacIooGUiAPKQ+yENdjCH0w9+Gi/j7OxJNjXjGiI8nq24AAl9JC
	 FOOXDKYGF2q+DmiSi1s2y99QBvSjFLinM2fyNXM9dzrkQh4O2VVFvL/NAlFLJJiolohuC
	 8lpqij8GTGQazS36xZbWN8weCfmFfPUrod+M8+fNZvOrRz+rmXwNc6WBXdfNiFGXK3SyF
	 j1R3X6ut62708FVBBf/udrRrAGPAMqYeSzR0Hx2uxjrKf65QSikhSPs4mMT3BWTKLKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xxkp8t10;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ED78606A322;
	Fri,  4 Dec 2026 16:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xxkp8t10
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0C561F000C2;
	Fri,  4 Dec 2026 16:20:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796401210;
	bh=xQwxhEbNdvMS4W/9esKnI6OsknIij4tueM+3zAhUo8M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Xxkp8t107CM0PBq8AwXSdft1344+Hm9eYnvt9Sp1zcD0kSATSa+wZ3XIQvDcoX7P2
	 9AsYtcZZdbbGhO7QZ56OPF8D/oB4wonj61YMLVaMmBs2Kq0kDGjuwKFVs3vy1vqMnu
	 bRD8kEs6lufxZeLFelK6ngvQqrdfML79EFxL7z8yXgnzzt3HgfgTcYkS/25Lm3DKqA
	 x90oeHcCYlGB4C2f4DPmsTJ3NSD86g1ixU87o/klAL7cYqce0BktcSdIH1JIDliAJN
	 rwm3lAlxY04fMDcga2/KltqYcnRrmI+yx1ok4SN/u9GZIuA5T6vG7SXyLEk+zHc3jB
	 ueIIEtqumnnUA==
Message-ID: <sashiko-outbox-250176@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 05/19] ASoC: dt-bindings: qcom,lpass-*-macro:
 document less clock when ADSP is not used
Reply-To: sashiko-reviews@lists.linux.dev
To: "Neil Armstrong" <neil.armstrong@linaro.org>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261204-topic-sm8650-el2-v3-5-8384ef0ac751@linaro.org>
References: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
 <20261204-topic-sm8650-el2-v3-5-8384ef0ac751@linaro.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 16:20:10 +0000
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
- [Low] dt-bindings: sound: qcom,lpass-tx-macro relaxes clocks minItems
  for sc7280
--

commit 2e72798caf68b7d7f2a4800094a973b24d43f1bb
Author: Neil Armstrong <neil.armstrong@linaro.org>

ASoC: dt-bindings: qcom,lpass-*-macro: document less clock when ADSP is not=
 used

This commit updates the Qualcomm LPASS RX, TX, VA, and WSA macro DT
bindings to allow fewer clocks when ADSP is bypassed, and adds optional
power-domains to the WSA macro binding.

> diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.=
yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml
> index 6f5648a973cd7..093343f96f67d 100644
> --- a/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml
> +++ b/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml
> @@ -42,11 +42,11 @@ properties:
>      const: 0
> =20
>    clocks:
> -    minItems: 3
> +    minItems: 2
>      maxItems: 5
> =20
>    clock-names:
> -    minItems: 3
> +    minItems: 2
>      maxItems: 5
> =20
>    clock-output-names:

[Severity: Low]
Does lowering the top-level clocks minItems to 2 unintentionally relax the
clocks constraint for qcom,sc7280-lpass-tx-macro?

Unlike the other compatible branches in allOf, qcom,sc7280-lpass-tx-macro
omits its own clocks sub-schema and inherits the top-level minItems.
Because SC7280 requires mclk, npl, and fsgen in tx_macro_probe(), a
2-clock node would now pass the clocks check and fail at probe.

Adding clocks with minItems: 3 and maxItems: 5 to the
qcom,sc7280-lpass-tx-macro branch would preserve the existing constraint.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-topic-sm86=
50-el2-v3-0-8384ef0ac751@linaro.org?part=3D5
