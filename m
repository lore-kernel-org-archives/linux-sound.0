Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171607;
	b=uBFWbzRW4A8tYisMYGFm0P/5qmc5c0OdVhtUE4x6TfaTDU4k9u9n3cRip1XptPJJftkK
	 5OwIEObaSXl5+WWtdP2YZfxyoXcolX57dUupfsOobmF8XX7Kam250nidbjUR6OxmTCpsv
	 XKwPOE35tVu8abZ/AIkeJj2by8B3Qr3WewNdakepIceNXDqxBwkdVFQDFT+qt+28Op6EL
	 LfjOqMYyaZ7nMoD2Dogr7r4MXCMQyfGGOr2Wd/00KpW2OLWNjaKJTMaANIovErtzldmqP
	 wbmbb1mZ1nygkB1jrV3rz/d3AbQGfiqAp91eO5UesOoETBWm8kco531fMJ9spfVqa+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171607;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6USLhrpuld3QeHVyisu6luBOV0wzEGSjOxVNxr5Q4Us=;
	b=PtWoU4s9pgHtTxmMTby3+DyTJlct9vwGaUME56uNZGRGJ3soPcW2p2YEbnTICsc3wSFl
	 QEwCzUKB+KaPadYHoQlss5S1QmIdLZ9OdHSQgC+NUkGa3LRYnkSQpEh+gWSbtl9GjGCQU
	 LovTK7EFWEiuPaCSsYf+kV8BlzdpIvRuHzQbTNmoqYwU2JJG0Snk8/FbA661AXuIdHyF0
	 6jDBZFWt/lkJapLHTUQOhCu3lIGPTd84zFtUJ6wVIYUM4bE7WlcNULQSUO0b9Po00+EtW
	 dpTkkmj8w8jSAL1/ZEJ/rhvgQPgYlskXGpXXMdgWVsALqypsTlI6HfU+IKaPkqe4mbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lbEunINI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 014FE606A682
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 14:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lbEunINI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E7321F0156B;
	Sun, 13 Dec 2026 14:20:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797171606;
	bh=6USLhrpuld3QeHVyisu6luBOV0wzEGSjOxVNxr5Q4Us=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lbEunINIC2f8SWUKC2hxt3IHGCLW6I603F+DwVy1Nge9H26sxqb01aC/LuBV5MRxN
	 INNOZBgD8czNv4u7sJo0cKU0p7MnGg0j7XrU11DJ8j//peJRcRw8WX5hJlaY/WHY1E
	 bvTHbkQRasBgK5BA0XvennKwMWM5BNDT1PQdiZOO3dmmP3ex8H1Lxlu5jYShcDejNL
	 PhjFU2V8UMvPBRTkdxIrxJjEI2oYeqwynvx85yRQBN+NpqVTMa7KTGwB33ByNESSZM
	 cc1K3SfwTJi8FTwje7EARmf2JxgAzF7iMNP+Yf69RC/2WJ4h7BuV+R7tDqzlcW86n5
	 37C2z/skDXeJg==
Message-ID: <sashiko-outbox-266859@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: codecs: wcd938x: quiet impedance ramp errors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yong Zhang" <zy349931@163.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261213140729.11981-1-zy349931@163.com>
References: <20261213140729.11981-1-zy349931@163.com>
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
Date: Sun, 13 Dec 2026 14:20:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: wcd938x: silencing ramp error contradicts MBHC and
  floating-Z logic
--

commit 7eff2b7237550e0f89390e8ff4d14919c5f15b35
Author: Yong Zhang <zy349931@163.com>

ASoC: codecs: wcd938x: quiet impedance ramp errors

This patch changes the impedance detect ramp error message in
wcd938x_mbhc_get_result_params() from dev_err() to dev_dbg().

> diff --git a/sound/soc/codecs/wcd938x.c b/sound/soc/codecs/wcd938x.c
> index 1c4833584b5ef..8a863a27c70e1 100644
> --- a/sound/soc/codecs/wcd938x.c
> +++ b/sound/soc/codecs/wcd938x.c
> @@ -2091,7 +2091,7 @@ static void wcd938x_mbhc_get_result_params(struct s=
nd_soc_component *component,
>  		usleep_range(5000, 5050);
> =20
>  	if (!c1 || !x1) {
> -		dev_err(component->dev, "Impedance detect ramp error, c1=3D%d, x1=3D0x=
%x\n",
> +		dev_dbg(component->dev, "Impedance detect ramp error, c1=3D%d, x1=3D0x=
%x\n",
>  			c1, x1);
>  		goto ramp_down;
>  	}

[Severity: Medium]
Does demoting this message to dev_dbg() hide a spurious plug-insertion
and an unhandled ramp failure rather than normal unplugged behavior?

Impedance detection only runs on plug insertion via
wcd_mbhc_report_plug_insertion() -> wcd_mbhc_compute_impedance() ->
wcd938x_wcd_mbhc_calc_impedance().  Firing on boot with an empty jack
points to a spurious plug detection, such as wrong devicetree jack flags.

In wcd938x_mbhc_get_result_params(), floating impedance is handled only
when c1 and x1 are non-zero (denom <=3D 0 and x1 < minCode_param[noff]).
When !c1 || !x1 triggers, *zdet is left at 0 from
wcd938x_mbhc_zdet_ramp().

With z1L left at 0, wcd938x_wcd_mbhc_calc_impedance() satisfies
WCD938X_MBHC_IS_SECOND_RAMP_REQUIRED(0), runs four ramps in total, and
misclassifies the jack as WCD_MBHC_HPH_MONO with zl =3D 0 and zr =3D 0.
That explains the four boot errors, which are a real failure path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213140729.1198=
1-1-zy349931@163.com?part=3D1
