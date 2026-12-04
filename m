Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393896;
	b=jtv5FtDvGNj9nAMMYEAHhyV2GRLCa6b20CTLsPge7tWGiyyNrYZwjusSze+gHwIZ7RDB
	 YDudGrq/fgEzTNrC0SmAIlP5GLPd4R//vYppAOeQ67dmFPBW/UH4m6P9pUk/GRk5wraCE
	 DO+uI5xc1tsXQKwkAjzBep468WK1S8mzOq8qzfsviAldCgC1LIHQ5m4N/4Jf/KIRH7tHg
	 GsABqBvToXFpWRg+8Y5dPWl2vLoMvShreoEC+r0rPjn1Ynk/sLew7NmSYNbJkclfB4XcO
	 yncB9gwU90B1A7QPo5KpaZ11ogJzNBoWhS+y2FXvwcvFaw/e0hAPX2KNxfSgf+/bw9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393896;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=dp4fxwdhWViBmgtNn05uuznHVTQnvKy4mOzJRc0v7Oc=;
	b=FVhvxXe/gLsmy+8RlLz1B89yysINwS7PrHYNiZqrocS7kh0o/jYej1k78rfJ4c5gg8Bz
	 StQXRT6NF6fW/tZWs5IpqdfbkIUBtJAuy94dmdfd1QzD1jTE2pyNHFgSUb8lfI77q0oO7
	 56KaqM/WaeR+S009dR+35Cl5B9zdLiccBMJO0CVwIJxGaqKfQJQn3Y9THk/sjNT8apu/s
	 x8DC/7B+IyoVYEZ3wV11k7Nb3rMnJJonK5JMUkCCKk0wFNx3QPRX7By/jtltHHzk6O0G5
	 Y31ckTWmW8IW15ARq4wBMSpJxih7QmNsx84ce0hPvObKHnu/Z0lZQ4niRL4qvvXOrlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DlViHZPt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A296606A322;
	Fri,  4 Dec 2026 14:18:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DlViHZPt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F28101F000C2;
	Fri,  4 Dec 2026 14:18:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796393896;
	bh=dp4fxwdhWViBmgtNn05uuznHVTQnvKy4mOzJRc0v7Oc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DlViHZPt6mlQOVyKpdvlyZQSUXLOj8LqFikDrqZosannGF1hRzYNbm4jvR53+4pgC
	 CFUPpNGMz6cdKa68sjWvxGZNP7NkVcEhPMONvskreveN/qPRne6JEjbdX2vXg5/Lfz
	 TnkHGYX/vBVnh40S9gKY3Rn+fba1fDEBwG9Z5BRV2pGKV9Kqi37/+FlIvt8IepK7Xm
	 gcMaw1o0qyGk7Jc4gRCkOuzceqYWMGe7WsinlyKeta3y51x3G/2fRd26euzhBidDu6
	 5cfMoeXTzdSPrtGSOotfMGSaLqUyeHIIPk7kYuxDYaOkU7x+CunoDO7iJcerfrcwvP
	 wCkgdG58Bs75w==
Message-ID: <sashiko-outbox-249955@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 22/24] arm64: dts: qcom: glymur-crd: add WSA speaker
 protection VI feedback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Srinivas Kandagatla" <srinivas.kandagatla@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261204113101.1141644-23-srinivas.kandagatla@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261204113101.1141644-23-srinivas.kandagatla@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 14:18:15 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: qcom: glymur-crd: duplicate swr capture DAIs
  corrupt m_rt_count
- [Low] arm64: dts: qcom: glymur-crd: wsa-dai-link sound-dai exceeds
  maxItems 8
--

commit 9edf854ed04ec9661b034e307113813304c4887f
Author: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

arm64: dts: qcom: glymur-crd: add WSA speaker protection VI feedback

This commit adds the WSA8845 V/I sense speaker DAIs, SoundWire VI ports, and
WSA macro VI capture DAIs to the WSA Playback DAI link in glymur-crd.dtsi,
and updates the four speaker nodes to use #sound-dai-cells =3D <1>.

> diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/d=
ts/qcom/glymur-crd.dtsi
> index 58158b51fe295..93bee2a97e548 100644
> --- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
> +++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
> @@ -257,10 +257,16 @@ cpu {
>  			};
> =20
>  			codec {
> -				sound-dai =3D <&left_woofer>, <&left_tweeter>,
> +				sound-dai =3D <&left_woofer 0>, <&left_tweeter 0>,
>  					    <&swr0 0>, <&lpass_wsamacro 0>,
> -					    <&right_woofer>, <&right_tweeter>,
> -					    <&swr3 0>, <&lpass_wsa2macro 0>;
> +					    <&left_woofer 1>, <&left_tweeter 1>,
> +					    <&swr0 12>, <&swr0 13>,
> +					    <&lpass_wsamacro 2>,
> +					    <&right_woofer 0>, <&right_tweeter 0>,
> +					    <&swr3 0>, <&lpass_wsa2macro 0>,
> +					    <&right_woofer 1>, <&right_tweeter 1>,
> +					    <&swr3 12>, <&swr3 13>,

[Severity: Medium]
Should wsa-dai-link list only one capture DAI per SoundWire controller
instead of two (<&swr0 12>, <&swr0 13> and <&swr3 12>, <&swr3 13>)?

qcom_swrm_hw_params() allocates all mapped master ports for every slave on
the controller regardless of dai->id, matching why the playback side only
lists <&swr0 0> and <&swr3 0>.  It also calls sdw_stream_add_master()
unconditionally even when nports is 0.

When VISENSE Switch is disabled on a bus, wsa884x_vi_hw_params() skips
sdw_stream_add_slave(), leaving nports =3D=3D 0 and m_rt->port_list empty.
Because sdw_master_port_allocated() checks !list_empty(&m_rt->port_list),
the duplicate DAI increments stream->m_rt_count twice for one m_rt.

With VISENSE Switch enabled on only one bus, m_rt_count reaches
bus->hw_sync_min_links (3 on SoundWire v3.1.0), so sdw_bank_switch() enters
multi-link mode and calls sdw_transfer_defer().  Because qcom_swrm_ops has
no .xfer_msg_defer, this returns -ENOTSUPP and fails WSA Playback prepare.

> +					    <&lpass_wsa2macro 2>;
>  			};

[Severity: Low]
Does expanding codec/sound-dai to 18 entries break dtbs_check against
Documentation/devicetree/bindings/sound/qcom,sm8250.yaml?

That binding validates qcom,glymur-sndcard and caps codec/sound-dai at
maxItems: 8, so make dtbs_check fails on glymur-crd.dtb and mahua-crd.dtb.
Even after removing the two duplicate SoundWire capture DAIs, sound-dai
would still have 16 entries and need maxItems updated in the binding.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204113101.1141=
644-1-srinivas.kandagatla@oss.qualcomm.com?part=3D22
