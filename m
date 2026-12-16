Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409985;
	b=un6sJbft8nd0zmkXCl3HjN6V+ev5+kqOG4MDr9IAQiaxrJl+fpXT1VJnyS3zzI8m7uTz
	 aS5WwO1czekjtNSwZalaYSCl2TytJqOPzwPzTeAJtOw8Gp99lx6jG5dPZBzbYvaGH7fug
	 4ulUGCJ/rD6V8B+Pj3dNY4fGX7XMDHrOqhEtHH4j/fteKG8STvhUQfiznz9v6DRdQkD5J
	 MtptLfHyvcrZeQKCMN22P9sL1rLco2dgTP6EsXZexEirIq1cMV1A439z4hzDpvmAsi27X
	 JxZh08j1vqkdGxbVW+e+QyGLFOyf9HsZzsqguBGpYmknIC5pco9heU9TVM07iPaeuHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409985;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wORA4eruRvd684nVzp9tW+vKiaJn4Qozgzz/5vgJk1U=;
	b=yTdo+U14dP8G3i5hJiob4SsXF9vwkSEcZRz6BzBvScOwwINs5Q40MWsh1p7sqOpUPj10
	 0HRnPWSwnFqrUDcNuH9fMmKVkmV+FVjX3pyS7x9FFIXZRd8Sf53xtj5BgzDQgFfgFH8x9
	 hIcm4wTqiPpRO+o9bYECSSAXOmawp8Dd+kETnFwCC1dRLeiFRt4CmpT0rH/kGPTgIrrcp
	 k1kWMOrR5D0f36LccYz3GG0sA+7hZgzO5h+jTgN9X3cS+9sTYLJ7jX+PmWm2QfarauSFk
	 dY9OvCYwMq7SNsZBEhw1cGL4lxbcvqDykbQvnDuYMqqBhqtKyk233Kmp999LMmjtzeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HPF521aw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6AD7606A33F;
	Wed, 16 Dec 2026 08:33:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HPF521aw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FE921F01569;
	Wed, 16 Dec 2026 08:33:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409985;
	bh=wORA4eruRvd684nVzp9tW+vKiaJn4Qozgzz/5vgJk1U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HPF521awjFUHMkac4Onbf3BxGsor16o+Wm0dXUOA2vgd8uNujQZRJ2xj+8lGh/sXc
	 /L1/Z9UA8sJGnwyoHgRSwYNKG9GtnmSUsurJ1/LELFhFlFKcIKPO5W/6G4/Hmfkeea
	 YtMF8fxyXVN4Gf+e/0F09DH2V7zPDahTvdB49LmSHx3KFZIJW+SEbpKrNjn2bwsFZX
	 rvGOySob9PaS0/M6cFMmZPIlnJ874z8HRuOAAxGOdstrgMwh4Lk1SGbkQYwrTyTddv
	 PtUUmPcFcgAGgh61PBE95fz3aRNPMBDKvh9Aiwav+qS+VTYWknG422ZnvmbQCyAxWk
	 yHpuiGuNB2LRg==
Message-ID: <sashiko-outbox-272519@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 23/25] arm64: dts: qcom: glymur-crd: add WSA speaker
 protection VI feedback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Srinivas Kandagatla" <srinivas.kandagatla@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216080323.19893-24-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261216080323.19893-24-srinivas.kandagatla@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 08:33:04 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: qcom: glymur-crd: duplicate swr capture DAIs
  corrupt m_rt_count
- [Low] arm64: dts: qcom: glymur-crd: wsa-dai-link sound-dai exceeds
  maxItems 8
--

commit e4f880d174bacbc4152a228eab8adc6ce4df2ac2
Author: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

arm64: dts: qcom: glymur-crd: add WSA speaker protection VI feedback

This commit adds the WSA8845 speaker V/I sense DAIs, SoundWire VI ports,
and WSA macro VI capture DAIs to the WSA Playback link in glymur-crd.dtsi,
and updates #sound-dai-cells to 1 on the four speaker nodes.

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
> +					    <&lpass_wsa2macro 2>;
>  			};

[Severity: Medium]
Can listing two SoundWire capture DAIs per controller (<&swr0 12>, <&swr0 1=
3>
and <&swr3 12>, <&swr3 13>) corrupt stream->m_rt_count on the shared capture
stream?

qcom_swrm_hw_params() ignores dai->id when selecting ports and calls
sdw_stream_add_master() for the whole controller on each DAI.  When VISENSE
Switch is off on a bus, wsa884x_vi_hw_params() skips sdw_stream_add_slave(),
so sdw_stream_add_master() runs twice with num_ports =3D=3D 0.

Because sdw_master_port_allocated() checks !list_empty(&m_rt->port_list),
both calls increment stream->m_rt_count for the same m_rt, while
sdw_stream_remove_master() only decrements it once.

With VISENSE Switch enabled on only one bus, m_rt_count reaches 3
(bus->hw_sync_min_links on qcom,soundwire-v3.1.0), so sdw_bank_switch()
calls sdw_transfer_defer() and fails WSA Playback prepare with -ENOTSUPP
because qcom_swrm_ops has no .xfer_msg_defer or .post_bank_switch.

12 and 13 are also 1-based port numbers rather than the 0-based DAI IDs
registered by qcom_swrm_register_dais(), where the 11 DOUT ports occupy
0..10 and VISENSE DIN ports start at 11.  Listing a single capture DAI per
controller (such as <&swr0 11> and <&swr3 11>) would match playback.

[Severity: Low]
Does sound-dai here exceed the schema limit in
Documentation/devicetree/bindings/sound/qcom,sm8250.yaml?

That binding validates qcom,glymur-sndcard and caps codec/sound-dai at
maxItems: 8, whereas wsa-dai-link now has 18 entries (16 even after
dropping the duplicate SoundWire capture DAIs).  This breaks make
dtbs_check on glymur-crd.dtb unless maxItems is raised in qcom,sm8250.yaml.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216080323.1989=
3-1-srinivas.kandagatla@oss.qualcomm.com?part=3D23
