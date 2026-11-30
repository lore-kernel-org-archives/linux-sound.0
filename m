Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074987;
	b=Hi3n3BtK0SZkv/MT9ioyHSAEGJiQpiB0llOya3o4YDPv3K9LpHZZX5cS4eZxui7fqML+
	 7tBoRQ/yvum/EeJrYKJwVqya+1M9voxfr5ZXQR8z8Z2RNNlgC+UvrYrBSGEtPixAyvwOp
	 nCy33DiGgvy5oRrXRngKx71+SaZ1+0Ay69GVYZNaRMaUue+RQbjT/XBPRUeN7jzNkiJO6
	 OnUGCYUSDixjF3zeDzXY/NzIueBvMXAyJy4ioJu4F8sYd5eVrBT5IE/5iSiYzBkaUMKIi
	 IqelUN19A3M83Yx4uCaBYUCqCvAX5mUEOg8KLpUbtEV6dE7k5Bqzt2FDbOdpqJ6NiLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074987;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=AhZVNpgxWml8is0Mm2Bk//CMbLPeVP9rfEUn0MQm8vI=;
	b=dfBMdxwfp9WlkbCANY8sQWQ5e5kPppwBzv/h8YY7P8ppF8ywqab2xySBU9Zu8S6tu0YZ
	 Z3kHOim9pF4uUNpnnsYv1n3GGKak7KVGFiSkv+bPd6ZyumiYByZ1qfPA2/uCnNKiGSlXS
	 ICXYB7vqotfEJAanSJWtOkc6gQ41WhERh6/WnJCGiMduxNUlt5GfeZ1LBRDXD2sG85BWC
	 SboZiFEYNlBk2gKrHEq2nPSPR780rvPf6diCp5pEY1O8s93tIC50azC0YhOz3D4eHYdfr
	 j5WIsVuiy6NXdqzsyLTSRkuNtWTtgPynWmQGtqJtRq+xEr7jA9PZ3+iFM2XwbtiG0ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e18vpz2u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7BBC606A31A;
	Mon, 30 Nov 2026 21:43:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e18vpz2u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7ED41F00898;
	Mon, 30 Nov 2026 21:43:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796074986;
	bh=AhZVNpgxWml8is0Mm2Bk//CMbLPeVP9rfEUn0MQm8vI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e18vpz2ukYTDpFlNAUHwQT4hr8sakl/A3jKO5IZLARQi7F8Fo8VWAkq0pSFCYgu95
	 x9i4/2yx+Mtujqkuvx19Bb+SHeTkvJsBFp4ksxqRuRBW7jO0wfrUWhTVsrjHo1TMY0
	 Uhn+k83erZL3f3RCPJrBHU/2YItVkOG/mwKjvmNBHglzO2h6NU5CUp4m5HPlhpSiPg
	 PgAbijuk5hDbh7ou+axO8G6/NtzeajXlLYU85LKeC9l5gLPdyz1SVs1Igal69UyIxb
	 oFj7xLHDCLZOw+Ft4Qj2+LQKaranwvKMoXkTOEfxxcPFeASpBVyxdXZNiVxsfCtbq9
	 qBgz4qU+08RRg==
Message-ID: <sashiko-outbox-242034@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 23/24] arm64: dts: qcom: mahua-t14s: add WSA speaker
 protection VI feedback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Srinivas Kandagatla" <srinivas.kandagatla@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261130212258.7376-24-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261130212258.7376-24-srinivas.kandagatla@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 21:43:05 +0000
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
- [Low] arm64: dts: qcom: mahua-t14s: wsa-dai-link codec sound-dai
  exceeds maxItems 8
--

commit 3d6a43340a840399f3b68292ad81d695df18d252
Author: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>

arm64: dts: qcom: mahua-t14s: add WSA speaker protection VI feedback

This commit adds the WSA8845 V/I sense DAIs, SoundWire VI ports, and WSA
macro VI capture DAI to the WSA Playback link on Lenovo ThinkPad T14s
Gen 7 for speaker protection.

> diff --git a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd=
.dts b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
> index 2d6578edcc823..81799b38711ad 100644
> --- a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
> +++ b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
> @@ -254,8 +254,11 @@ cpu {
>  			};
> =20
>  			codec {
> -				sound-dai =3D <&left_spkr>, <&right_spkr>,
> -					    <&swr0 0>, <&lpass_wsamacro 0>;
> +				sound-dai =3D <&left_spkr 0>, <&right_spkr 0>,
> +					    <&swr0 0>, <&lpass_wsamacro 0>,
> +					    <&left_spkr 1>, <&right_spkr 1>,
> +					    <&swr0 12>, <&swr0 13>,
> +					    <&lpass_wsamacro 2>;
>  			};

[Severity: Low]
Does expanding wsa-dai-link/codec/sound-dai to 9 entries fail dtbs_check?
The sound node uses compatible =3D "qcom,glymur-sndcard", and
Documentation/devicetree/bindings/sound/qcom,sm8250.yaml limits
codec/sound-dai under ".*-dai-link$" to maxItems: 8.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130212258.7376=
-1-srinivas.kandagatla@oss.qualcomm.com?part=3D23
