Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032488;
	b=iuSAmzCa8pfdJf76XURVy3ctDQmYHBp0F0JeOJvG22fv926+VhhQ2Pu2KR9mP7Yqn4Bu
	 s8KrsLKxpOxiOz56k8IKJlNA60ezfn1HM0ENKp2zoJN/NYf5Px69Iu31Ao05kfIep4fKm
	 mNN4lZ1H4MXGMJ1+F1icn9tXW914BjUPbem3UkDimcvXPxQIEgaT8J8InkcftMZdQJFC8
	 gwdw8Ztq1m1VIKOtmbukKDBgylWknMRjWOexU6deev8sEfyrNWTlUYYtJAWiW513cYW27
	 3OkAeLlUGYwF9j4H8yLCccC0HxfWpsJAOJSylt6lB3bxgsmsRydCh4HVQIMHZ91GHyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032488;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tTDlf5CrMD7P7DJll04/mzdOfoLWirIy3m9hHrccyEM=;
	b=n6PKKpZISmqaYsEomHzRygZiAnh6mKyax/W7EJuTmyllli0BCXxgHBLMGW/UlUJdbtXD
	 kSUNJBvZndZqyyujbbe9wprGQc9wk7utWo6iCi2fyp762NZMMLDGb0F0a6wntwArd5JH4
	 EHmLMQt1x9QGeejmqQLsUb/4CI+M4j6Jd4pHtvECuAd8xSY81mqYzEqBl0eJJEPQUKG5r
	 b6XoUPu14T/0zX/btiKUDLfNY/qGY4PGiqaK/9hUMh++7JK0wEg3mIMfAEdgbC8grulBT
	 ThroSH58g67hnqYj3Bo8A64+GW61ew+DR3IPtlEddqjPdUYXiXKwfTViNBBEwjgM3KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SZNDO6+j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E930606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 13:28:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SZNDO6+j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4A8D1F000D9;
	Wed, 23 Dec 2026 13:28:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798032488;
	bh=tTDlf5CrMD7P7DJll04/mzdOfoLWirIy3m9hHrccyEM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=SZNDO6+jocrwMaC4BnWwXRtFDXumPY2OY0O7et775Q32GySeXPdBmcVlbVzZys6pa
	 2U1ZLIpypdEEkB0SW0OApT81cpe2TbpUE9zGVtJPbooVUMeamxUfuhP9lemVubgRPt
	 yyQsAc99j7ekZ/XcMcom2xpYP+Pm1dpUt8H/r3YqLJ81T7G1dtdEz2Cceio8qUjVH5
	 t1l/UFHZGgIJRogAi8ZRXqFQ8/ObSgabZaoDOogdNRr7Q34DDbUWqn/IcC0Ei5NVEb
	 ZMob3iiGoT+P6II9biQl6VWN7nlMkQvLrXfORGETFyZVuWkBNLpHAjgoi3ieTpXAGz
	 1fhQ2HvdwRLIw==
Message-ID: <sashiko-outbox-286223@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/5] ASoC: rt5677: Provide a bias path for headset
 buttons
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
In-Reply-To: <20261223131413.3654591-5-mauriziocasciano7@gmail.com>
References: <20261223131413.3654591-1-mauriziocasciano7@gmail.com>
 <20261223131413.3654591-5-mauriziocasciano7@gmail.com>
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
Date: Wed, 23 Dec 2026 13:28:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: rt5677: rt5677_add_headset_bias() API design and spurious
  jack kcontrol
--

commit 5367837b7a077ebaab6615b4b53830826d59f263
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: rt5677: Provide a bias path for headset buttons

This commit adds an exported rt5677_add_headset_bias() helper that
registers synthetic DAPM widgets and routes to keep MICBIAS1 powered and
run rt5677_vref_event() when a machine driver enables the "Headset Buttons"
pin.

> diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
> index 847d2f4c23a82..13bac9e1a9cd1 100644
> --- a/sound/soc/codecs/rt5677.c
> +++ b/sound/soc/codecs/rt5677.c
> @@ -2750,6 +2750,28 @@ static int rt5677_vref_event(struct snd_soc_dapm_w=
idget *w,
>  	return 0;
>  }
> =20
> +/* A jack-only power up does not run the stream POST widget. */
> +int rt5677_add_headset_bias(struct snd_soc_component *component)
> +{
> +	struct snd_soc_dapm_context *dapm =3D snd_soc_component_to_dapm(compone=
nt);
> +	static const struct snd_soc_dapm_widget widgets[] =3D {
> +		SND_SOC_DAPM_SIGGEN("Headset Ladder"),
> +		SND_SOC_DAPM_LINE("Headset Buttons", rt5677_vref_event),
> +	};
> +	static const struct snd_soc_dapm_route routes[] =3D {
> +		{ "Headset Buttons", NULL, "Headset Ladder" },
> +		{ "Headset Buttons", NULL, "MICBIAS1" },
> +	};
> +	int ret;
> +
> +	ret =3D snd_soc_dapm_new_controls(dapm, widgets, ARRAY_SIZE(widgets));
> +	if (ret)
> +		return ret;
> +
> +	return snd_soc_dapm_add_routes(dapm, routes, ARRAY_SIZE(routes));
> +}
> +EXPORT_SYMBOL_GPL(rt5677_add_headset_bias);

[Severity: Low]
Should rt5677_set_bias_level() or MICBIAS1 supply handling be fixed
directly instead of exporting this synthetic DAPM workaround?

Wiring "Headset Buttons" to a struct snd_soc_jack_pin causes
snd_soc_jack_add_pins() -> snd_jack_add_new_kctl() to expose a spurious
"Headset Buttons Jack" ALSA kcontrol to userspace duplicating
SND_JACK_MICROPHONE alongside "Headset Mic Jack".

Using snd_soc_jack_notifier_register() in the machine driver (as in
cht_bsw_max98090_ti.c) avoids creating that extra jack kcontrol, and
handling the VREF transition in rt5677_set_bias_level() would also cover
other non-stream MICBIAS1 users such as bdw-rt5677.c.

In addition, rt5677_add_headset_bias() is exported without a macro or
kernel-doc defining the hardcoded "Headset Buttons" pin name or the
required ordering relative to snd_soc_dapm_new_widgets() and jack pin
registration.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223131413.3654=
591-1-mauriziocasciano7@gmail.com?part=3D4
