Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798743751;
	b=IXJUNMnzvlLEkNbosNUVw8dbn9wFA/5MUAwX3uUO3CVr4Zatc+3yjGx0E+o43ZVLCvor
	 1Xs8/EfvT+o8hmxUINU0Qok5I8QcZbTCTELzQKrIouJNTFswiRlyOR9y4kRlitmlFcOOI
	 v5MqIVUCPeh+XXC5gZ8mG9bc5t9x/e146UBCVJn5T5oGGAZx5ZE0tG1ehn8Rfbz9PWqat
	 Y5UON1qwJ9vY3KFxmhDa9qeRQlBbdgmIfV6ew/n6hI6fug8DmKR1rJ76Ilsi5J+1AnGHw
	 eEaK+CKZTsQnmfVr2pZsor/k+1tzTEn2vOpgOeWPxnWytPGPFDeVmKdcQ6Uq6AepM2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798743751;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7x7wu8FoKi+O39DzXNIld/qcpRdKaT5MU2Wxdx3g49s=;
	b=PRjVOHJaeX1ub8ZjUkUYMwuXyU6Ovl9eqdEVjYhsAUXzrIxIsduVHZ6+075Q4IuKIFTX
	 dMshxVbx4S/MoyJ2HanCkosgbmRZCixY2948xBMIafLHY7lhS65f+P080cN8jsJenXp5I
	 jx+nEsl/yNubw8dQ5oUFkdEEk21HXPJZX1spWABbrJ5U95diGjUUIHass/f1zyEldlhqp
	 RZdUXf8FnAGeUC71s0jFuZYn6woyLFjxD2j8NYJzd/PnzN0HQvG+7AqIXxjutedOULLqK
	 pB4U3cDakFyk3NJ1QXfAvjJ7kntdqRUoWo6BjYVJnTlF1A5RAdSSpy6cNi2zCtlJbpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k+Dh1zj8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71FFC606A31F;
	Thu, 31 Dec 2026 19:02:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k+Dh1zj8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5BD81F000CA;
	Thu, 31 Dec 2026 19:02:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798743751;
	bh=7x7wu8FoKi+O39DzXNIld/qcpRdKaT5MU2Wxdx3g49s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k+Dh1zj8gLVrIzEj9QDHzGyC6z2U0pE+7glD4rgajanlObnCQ9BbfiEnU4AxBLIIk
	 qDqLihf8T1mJyMa3Nbdg07qsp1FW633yt/slr/tT+m9oxmGSojmANjwQNvSbIw/YxN
	 l3Z+TZmj0nc4Vk+By1bsJXi0oW/vlLH0fK0jIloXOukFOX8mSz3Oy5jR4XAX5eZDTL
	 qB7rhDMIr9py1lFMm4c1I4TdY7reWzAH2dg+qrimHtfXtwIa1SM61NVfbQbvHCqj/8
	 8qYttfKHDgP3pA0x+Q5r2tuQcIhv6QBAo/Q/UbRyVaSAfEKm0Z0PkeqLCUcsO/ZZet
	 AU3HvuvKT/sig==
Message-ID: <sashiko-outbox-294163@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ASoC: codecs: lpass-va-macro: add SM8750 compatible
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yongyin Meng" <mengslwyts@gmail.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <CAGutVTOvK3yiq8vqosqqeqV=8+pEe1Rsu1mbAavjOxQtsy1k1g@mail.gmail.com>
References: <CAGutVTOvK3yiq8vqosqqeqV=8+pEe1Rsu1mbAavjOxQtsy1k1g@mail.gmail.com>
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
Date: Thu, 31 Dec 2026 19:02:30 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ASoC: lpass-va-macro: Author and Signed-off-by name mismatch
- [Low] ASoC: lpass-va-macro: redundant SM8750 compatible and wrong
  modalias claim
--

commit be267f89462c379482ad88eed3a9ff0d34b910ca
Author: Yongyin Meng <mengslwyts@gmail.com>

> ASoC: codecs: lpass-va-macro: add SM8750 compatible
>
> SM8750 describes the VA macro with:
>
>   compatible =3D "qcom,sm8750-lpass-va-macro",
>                "qcom,sm8550-lpass-va-macro";
>
> When snd-soc-lpass-va-macro is built as a module, udev matches only the
> first compatible in the modalias string, so the driver is never autoloaded
> and the sound card remains deferred with "VA Capture: codec dai not found=
".
>
> Add the SM8750 compatible entry pointing to sm8550_va_data so modalias
> autoloading binds the driver automatically on SM8750 platforms.
>
> Tested on Xiaomi Pad 8 Pro (SM8750 / piano) with Linux 7.3.11 and
> PipeWire/WirePlumber.
>
> Signed-off-by: slwyts <mengslwyts@gmail.com>

[Severity: High]
Should the Signed-off-by name match the Author header?  The Author is
"Yongyin Meng <mengslwyts@gmail.com>", while the trailer uses the handle
"slwyts" for the same email address, which triggers FROM_SIGN_OFF_MISMATCH
in checkpatch and violates the DCO guidelines in submitting-patches.rst.

> diff --git a/sound/soc/codecs/lpass-va-macro.c b/sound/soc/codecs/lpass-v=
a-macro.c
> index ee279a21afe17..c6b4716d06b8c 100644
> --- a/sound/soc/codecs/lpass-va-macro.c
> +++ b/sound/soc/codecs/lpass-va-macro.c
> @@ -2247,6 +2247,7 @@ static const struct of_device_id va_macro_dt_match[=
] =3D {
>  	{ .compatible =3D "qcom,sm8250-lpass-va-macro", .data =3D &sm8250_va_da=
ta },
>  	{ .compatible =3D "qcom,sm8450-lpass-va-macro", .data =3D &sm8450_va_da=
ta },
>  	{ .compatible =3D "qcom,sm8550-lpass-va-macro", .data =3D &sm8550_va_da=
ta },
> +	{ .compatible =3D "qcom,sm8750-lpass-va-macro", .data =3D &sm8550_va_da=
ta },
>  	{ .compatible =3D "qcom,hawi-lpass-va-macro", .data =3D &sm8550_va_data=
 },
>  	{ .compatible =3D "qcom,sc8280xp-lpass-va-macro", .data =3D &sm8450_va_=
data },
>  	{ .compatible =3D "qcom,shikra-lpass-va-macro", .data =3D &shikra_va_da=
ta },

[Severity: Low]
Is this SM8750 entry needed when qcom,sm8550-lpass-va-macro already carries
the same sm8550_va_data?  Both sm8750.dtsi and qcom,lpass-va-macro.yaml
already list qcom,sm8550-lpass-va-macro as the fallback compatible for
SM8750.

The commit message says udev only matches the first compatible, but
of_modalias() includes every compatible with a C prefix and do_of_entry()
emits of:N*T*Cqcom,sm8550-lpass-va-macro.  The T* wildcard already matches
preceding compatibles, so autoloading works via the existing SM8550 entry.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/CAGutVTOvK3yiq8vqos=
qqeqV=3D8+pEe1Rsu1mbAavjOxQtsy1k1g@mail.gmail.com?part=3D1
