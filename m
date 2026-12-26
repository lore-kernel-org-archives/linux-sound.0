Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798267735;
	b=I2AZEArFeQIvwqquBSRcxDYAGFrKIUK1FX6FAnhlNMKc05834Ax5JobHgUesBbilMXQz
	 NcwjjMA/6Qb8xQWQ94JcGNt6fxcYtBxqQYqgpqpBXqar66UVSrZbYNB21qMRFZocV3fzr
	 l3aFQVbFwDX8OdHuUjgNFxqfWFWp0jpFkWOLJFxz1nDAQtjiPcAEyjyBJw14nrDNNKEfn
	 IJvwvQjsgAZg7EIjvzDN1ia0dmuCqZQiKlMgTko9jm4XQtGeD04HOF6T2ga+8SBYVThjR
	 gQ5BqXBmq6BMDDQLTBxdomiMspol2pVsENDksSg0JSc6H/AXEsDn6k1ZcSqM7autGlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798267735;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qr3vErw21VMK7sZg6cL/rvam+x6CzW77O6YD8kXCk4k=;
	b=DOVZJ03YOcVHQwDsz6UkSpCFSf3+nGTFcB4xfC961b3l58ugrl6RT4/onjN9m1xsldBq
	 i9ex7f63JKTdNQYBpHUc/09IZQA7+FZNf4S+UuMn9v5nxIBjMqOJJ59jtdkcnt4EKUkM5
	 B+0eRY0NCSP8fn2flRkg4k4ag8nyMCvdqJ2fvQtu/P9X4l75CbWxGAS32FbAxYTKBaelZ
	 okLgMMH+Q/mCgy0a+D1kqubC3dfvOsvGBMm2hqIRXH2qnVhmeSJQrqmtw+Vk74SjM3fzR
	 fUyHWF2DOZ0B5+OdB+ww4Jcfr1JuyR8UDTDXHgg59tncgXV4WotpOrZIbRvLDGV7O6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HbPCfrT5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55E09606A31A;
	Sat, 26 Dec 2026 06:48:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HbPCfrT5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C48B51F000D9;
	Sat, 26 Dec 2026 06:48:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798267734;
	bh=qr3vErw21VMK7sZg6cL/rvam+x6CzW77O6YD8kXCk4k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HbPCfrT5G2StCXrEGm8VtMg3ov91ExNcjlARskEClHO8PWz/suv36hZV1S/YHyJUL
	 4EzGO9PXIltAoannMrDjNWfvGG5948txgik4DccuENCdx6+RfIPVnR8nby7lu3JSl5
	 XOiFSSBVWdR6eeVD36HVS5YRJF533f6+R+sxjd268mFtLo0kNK30fDgFmu3G8FEDOq
	 BitquEULm7k0ZCtYRQOCoM3Hl6mj7JmQgNveO/kF7ysJCeHfZuWKKlYiX01GEeeFtq
	 ojhJ9O8xvnD7EJjq1njJ7gViItWyzMJVfFw5EOiUGJhKCG4Ygr+DeURLvcZAcnq0Hq
	 kzMlHyn6s3pug==
Message-ID: <sashiko-outbox-288704@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: codecs: wcd934x: refcount MBHC mclk requests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lam chunyau" <chunyaulam@hotmail.com>
Cc: =?utf-8?b?bGludXgtc291bmRAdmdlci5rZXJuZWwub3Jn?= <linux-sound@vger.kernel.org>,
 =?utf-8?b?bGludXgtYXJtLW1zbUB2Z2VyLmtlcm5lbC5vcmc=?= <linux-arm-msm@vger.kernel.org>
In-Reply-To: <20261226063651.98642-1-chunyaulam@hotmail.com>
References: <20261226063651.98642-1-chunyaulam@hotmail.com>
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
Date: Sat, 26 Dec 2026 06:48:54 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ASoC: wcd934x: wcd934x_mbhc_deinit() leaks active
  mbhc_mclk_users hold
- [Medium] ASoC: wcd934x: mbhc_mclk_users drifts upward on missed
  MICB_DISABLE
- [Low] ASoC: wcd934x: missing Fixes trailer for commit 9fb9b1690f0b
- [Low] ASoC: wcd934x: early MCLK error return leaves MICB_DISABLE
  unbalanced
--

commit 55cf443c9f778e866d6a0712fcb20c6b16939c89
Author: Lam chunyau <chunyaulam@hotmail.com>

> ASoC: codecs: wcd934x: refcount MBHC mclk requests
>
> wcd-mbhc-v2 can issue unbalanced MICB_DISABLE calls through
> ->mbhc_micbias_control() during headset hotplug and plug-type detection
> (via wcd_micbias_disable() and the exit path in wcd_correct_swch_plug(),
> paired with MICB_ENABLE in wcd_mbhc_adc_detect_plug_type()), while
> wcd934x_mbhc_request_micbias() unconditionally forwards every
> MICB_ENABLE and MICB_DISABLE call to __wcd934x_cdc_mclk_enable().
>
> On Samsung Galaxy S10 (SM-G9730 / beyond1qlte, WCD9341), repeated 3.5mm
> headset hotplugs trigger unbalanced clk_disable_unprepare() warnings on
> ln_bb_clk2 and subsequent MBHC over-current (OCP) buzzing loops.
>
> Track MBHC's mclk requests with a dedicated mbhc_mclk_lock mutex and
> mbhc_mclk_users counter so __wcd934x_cdc_mclk_enable() is only called
> on the 0 -> 1 and 1 -> 0 transitions. A separate mutex is used because
> __wcd934x_cdc_mclk_enable() acquires wcd->sysclk_mutex internally.
>
> Also check the return value of __wcd934x_cdc_mclk_enable(wcd, true)
> before incrementing mbhc_mclk_users.
>
> Tested on SM-G9730 (WCD9341) with repeated 3.5mm hotplugs: no
> ln_bb_clk2 warnings, no MBHC OCP errors, and clean impedance detection
> (HPH_L =3D 36 Ohm / HPH_R =3D 34 Ohm).
>
> Signed-off-by: Derek Lam <chunyaulam@hotmail.com>

[Severity: Low]
This fixes a bug in wcd934x_mbhc_request_micbias().  Should it include:

  Fixes: 9fb9b1690f0b ("ASoC: codecs: wcd934x: add mbhc support")

> diff --git a/sound/soc/codecs/wcd934x.c b/sound/soc/codecs/wcd934x.c
> index 99e198761a6c6..427bf3a91598a 100644
> --- a/sound/soc/codecs/wcd934x.c
> +++ b/sound/soc/codecs/wcd934x.c

[ ... ]

> @@ -2457,13 +2459,27 @@ static int wcd934x_mbhc_request_micbias(struct sn=
d_soc_component *component,
>  	struct wcd934x_codec *wcd =3D dev_get_drvdata(component->dev);
>  	int ret;
> =20
> -	if (req =3D=3D MICB_ENABLE)
> -		__wcd934x_cdc_mclk_enable(wcd, true);
> +	if (req =3D=3D MICB_ENABLE) {
> +		mutex_lock(&wcd->mbhc_mclk_lock);
> +		if (wcd->mbhc_mclk_users =3D=3D 0) {
> +			ret =3D __wcd934x_cdc_mclk_enable(wcd, true);
> +			if (ret) {
> +				mutex_unlock(&wcd->mbhc_mclk_lock);
> +				return ret;
> +			}
> +		}

[Severity: Low]
Can this early return leave micb_ref[] unbalanced?

wcd_mbhc_adc_detect_plug_type() ignores the return value from
mbhc_micbias_control() and still schedules correct_plug_swch, which later
calls MICB_DISABLE.  Skipping wcd934x_micbias_control() here leaves
micb_ref[1] unincremented, so that MICB_DISABLE can decrement it and power
down an active DAPM MIC_BIAS_2.

> +		wcd->mbhc_mclk_users++;
> +		mutex_unlock(&wcd->mbhc_mclk_lock);
> +	}

[Severity: Medium]
Can mbhc_mclk_users drift upward and pin MCLK enabled after a missed
MICB_DISABLE?

A rapid unplug before correct_plug_swch starts causes
mbhc_plug_detect_fn() to cancel the queued work and exit without calling
wcd_micbias_disable() while current_plug is still MBHC_PLUG_TYPE_NONE.
Each missed disable leaves mbhc_mclk_users incremented, so later normal
plug cycles cannot reach 0 to release wcd->extclk and wcd->sysclk_users.

Since wcd-mbhc-v2 only issues MICB_ENABLE from a single serialized path in
wcd_mbhc_adc_detect_plug_type(), tracking a boolean flag instead of a
counter would let the next MICB_DISABLE recover.

>  	ret =3D wcd934x_micbias_control(component, micb_num, req, false);
> =20
> -	if (req =3D=3D MICB_DISABLE)
> -		__wcd934x_cdc_mclk_enable(wcd, false);
> +	if (req =3D=3D MICB_DISABLE) {
> +		mutex_lock(&wcd->mbhc_mclk_lock);
> +		if (wcd->mbhc_mclk_users > 0 && --wcd->mbhc_mclk_users =3D=3D 0)
> +			__wcd934x_cdc_mclk_enable(wcd, false);
> +		mutex_unlock(&wcd->mbhc_mclk_lock);
> +	}

[Severity: Medium]
Does wcd934x_mbhc_deinit() leak the MCLK reference if teardown cancels a
queued plug detection?

wcd934x_comp_remove() -> wcd934x_mbhc_deinit() -> wcd_mbhc_deinit()
cancels pending correct_plug_swch work before MICB_DISABLE can run.  That
leaks wcd->extclk and wcd->sysclk_users, and leaves a stale non-zero
mbhc_mclk_users across ASoC component unbind/rebind.

Draining mbhc_mclk_users under mbhc_mclk_lock and calling
__wcd934x_cdc_mclk_enable(wcd, false) after wcd_mbhc_deinit() would clean
this up.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226063651.9864=
2-1-chunyaulam@hotmail.com?part=3D1
