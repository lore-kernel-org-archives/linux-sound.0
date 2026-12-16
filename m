Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409944;
	b=qMxQ4wXDEApESXi8Fy2DnbKxRj0TGCQO1+EbKAy+C00o3VDvP+X0mkZ05M0YHPc3m8Ve
	 DbDGLAXBEuKWaUToG1RcF2C/qEq1YV/fbOhtDoYpD8Ksy7Fmyy7vzgEqShQZy0gbhFoD+
	 +QXA7IN28KyBrgOAy3LMtc4edESh8oBIbKlfE6pSTCsZ/QPP3MuEemdCQ7cA0g6umdU2u
	 Z4DzHOg9aAEicO67oeGhIYssJcxAuHe+Xtp5BNjc/5ELjxEdpsP8729YMPUvMYyoh+Zzo
	 QKZrF+VJStxKkuRtw4nxUW8Xhyvpd5tLR4IKMW5fd6xf8TovP2Yt+eP/D5GtkzuJj8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409944;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KjTrfe9v7rBxgpTjqn4qjPNxZ2x/yYoW2Y9ycpTDOVM=;
	b=M9d37MH0tkrJYOtv/R/tOffSrnD5ngx2PRtLrdwpOspghF5kzd9xlyu0olpWIANhCDQz
	 KmFYHwchJJ80UywEGa2eRSFyFbnRNp4YAKtybqOkp9yKrsd9mmPefD0Pa3ehTH3kkjPV6
	 4iG+Y/zDTYCkjzcaXkbN6G/Kxj59/bw42y4ZBmgH/EucKJaFgkc3xurRxLuPVaxU1ygdJ
	 9xmbgwA1I8GyzLIqm6j4D8Wsz6P9wjrojKSukhLRoKFL8D0QYzpnQCpVa0myKx546eP4W
	 5Y7iXC6HC1JjIzLGOOGikbgaOA6LQ8ULXo96/GzAA9uWB23CO6P02q1/tlqKl8zeb5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oj0F8N3d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72074606A31F;
	Wed, 16 Dec 2026 08:32:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oj0F8N3d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 186BC1F01562;
	Wed, 16 Dec 2026 08:32:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409944;
	bh=KjTrfe9v7rBxgpTjqn4qjPNxZ2x/yYoW2Y9ycpTDOVM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Oj0F8N3dXYHF8DG09eRcPwnuNU12pe0+aA8Cs9xsZDZO5D2czKetz7fHlSOkPNeMR
	 u2fQSteqFf1CBpri0K9x+vzJ+nP0aViBt/vodl4UW8D5e2rBWyW2hjtzg3B7gJvfd9
	 Qell3HGRysS1H1ZhHkWOax+zTRQ//5QvUa6epVuXeJjp37R1gnAbw+sAQ7iGxW4yFc
	 KV8KwitdDDk70SMSuevAgaoH/LUKR57941wXOhTVJP6K9sq8LwhVLRCWNKX4+vj/6F
	 zlzenrnAW+USslyNPEmndGyqaNebNRbLr4HnEA1ngEnkE3YNKsCC26XHlPHBAnaWEl
	 sS52dia/8jj9A==
Message-ID: <sashiko-outbox-272518@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 24/25] arm64: dts: qcom: mahua-t14s: add WSA speaker
 protection VI feedback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Srinivas Kandagatla" <srinivas.kandagatla@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216080323.19893-25-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261216080323.19893-25-srinivas.kandagatla@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 08:32:23 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: qcom: mahua-t14s: duplicate swr0 capture DAI
  leaks m_rt_count
- [Low] arm64: dts: qcom: mahua-t14s: wsa-dai-link codec sound-dai
  exceeds maxItems 8
--

commit f3cd62d67f143bbe52cccd380b9f5377874539c7
Author: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>

arm64: dts: qcom: mahua-t14s: add WSA speaker protection VI feedback

This commit adds the WSA8845 speaker V/I sense DAIs, SoundWire VI ports,
and WSA macro VI capture DAI to the WSA Playback link, and updates both
speaker nodes to set #sound-dai-cells =3D <1>.

> diff --git a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd=
.dts b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
> index 26d6d8285e040..35419545d7156 100644
> --- a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
> +++ b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
> @@ -269,8 +269,11 @@ cpu {
>  			};
> =20
>  			codec {
> -				sound-dai =3D <&left_spkr>, <&right_spkr>,
> -					    <&swr0 0>, <&lpass_wsamacro 0>;
> +				sound-dai =3D <&left_spkr 0>, <&right_spkr 0>,
> +					    <&swr0 0>, <&lpass_wsamacro 0>,
> +					    <&left_spkr 1>, <&right_spkr 1>,
> +					    <&swr0 12>, <&swr0 13>,

[Severity: Medium]
Does listing two swr0 capture DAIs on the same DAI link leak
stream->m_rt_count?

qcom_swrm_stream_alloc_ports() already maps ports for all slaves on
ctrl->bus in one call without using dai->id, and still calls
sdw_stream_add_master() when nports is 0.

With VISENSE Switch off by default, wsa884x_vi_hw_params() skips
sdw_stream_add_slave(), so both DAIs pass num_ports =3D=3D 0.  Because
m_rt->port_list stays empty, sdw_stream_add_master() increments
stream->m_rt_count twice for one m_rt, while hw_free decrements it once.

On swr0 (qcom,soundwire-v3.1.0), bus->hw_sync_min_links is 3.  Once three
hw_params/hw_free cycles leak m_rt_count to 3 and VI sense is enabled,
sdw_bank_switch() takes the multi_link path and calls sdw_transfer_defer(),
failing with -ENOTSUPP because qcom_swrm_ops lacks xfer_msg_defer.

Listing only a single swr0 capture DAI here, matching playback's single
<&swr0 0>, avoids the duplicate call.

> +					    <&lpass_wsamacro 2>;
>  			};

[Severity: Low]
Does expanding wsa-dai-link's codec sound-dai to 9 entries fail
make dtbs_check?

Documentation/devicetree/bindings/sound/qcom,sm8250.yaml (which matches
qcom,glymur-sndcard) constrains codec sound-dai to maxItems: 8.  Dropping
the redundant <&swr0 13> brings this back to 8 entries, or qcom,sm8250.yaml
would need maxItems raised if more than 8 codec DAIs are needed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216080323.1989=
3-1-srinivas.kandagatla@oss.qualcomm.com?part=3D24
