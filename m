Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798164230;
	b=yb+y9s9GgkO3w6S6LFXo6IGGcs9/d3y1XQiVgsAniuhWHFfV55t4zJOafQnwA+Z2P+/0
	 qmLuIMVHtK+4bNPiFLrf5aw8Z8L2OjMCC/VVdQhq5HeXsv1OraF4Bzb1i+6TsKcp2W9Wb
	 P6d4o18VIlIukNnfmvry8DoyM0zJwSs8c9JB/JDz5r4QFaoH0AHcpuXAuhHSoH613Tl/q
	 GZbeoZfMhjEOBfhlNzrR0g3OsEbHEqL01xIdHyai8xYCQEiU4RnnskR3sQ0DThEMWpNfe
	 oSU3ku9Dhhjvfaphut1TVtMZmXxoQ/ObtvLYWmuaK2NoebOMZx4VHSGe1SCvZbOeQIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798164230;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LJrt6Tk9rTtS8jSeGRQhaLRcFX2fNwZsNhNWnPEQULA=;
	b=Ljj81PH4+EwBJP8fQtcuXq7LOEk/j6nOmw8pP+YCg+nB5QN9f0oPkix4iwvM4VhkiEwE
	 duZ7WssFC1Eiosy53eu/32v/gzHTTq3G0xYE6V40AXevyi5e43rww2XSuvA2V+4FZugAD
	 6Lz42E1oLVZssthyhaqmOAEsIDhs+rZ9fbiG+uu7Z2givs/z2vprR0CIzjrEzy4Jkns0k
	 IZCvGHFUOprdEKI9rNwtXvQKi35EX1nAXLFEqRAoH5zGlzVXBjzH31yndOip8zBaFQ5P6
	 5J0xlpWPqeZ2F4iggV8ETveiIr6owET19ueIaGbJsll+IeebZNszOO7i62Sc0vStE+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q6prreec;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12563606A31A
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 02:03:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q6prreec
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C6D81F000D9;
	Fri, 25 Dec 2026 02:03:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798164229;
	bh=LJrt6Tk9rTtS8jSeGRQhaLRcFX2fNwZsNhNWnPEQULA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q6prreec7+XG60VejASn4Rxg5sssSobhPAIeP0VFNe/ZPf+LFS3uk2tfJo5z8S1hN
	 m8b6niBnRzQyFUV9+WNnpLDxqZWWCdnq+DfF3JWikU4ObYvnZ1H20eRlkoOpivkDzy
	 TvVt516VWyJl+5IHWDDzgKOnIOupzt9XvOEkoAy4c6fTgY2FlDGRTLtQKncvqrMf+K
	 c31mqNUqwZIB0amzYGJ9lL9R52gpwwENl0eRpY5yCFTfp2MdHSZ2dFK8fy7aoZRWZm
	 3qv/i6vGNH+72iGog/P7ce05U5KQkyxX2kWsGFOaSkxvdUxsvLLusLE8nv3Kfay5Xw
	 9r6C64IBXYUFw==
Message-ID: <sashiko-outbox-287842@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] ASoC: rt712-sdca: clear jack on card teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gris Ge" <cnfourt@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261225014939.58599-3-cnfourt@gmail.com>
References: <20261225014939.58599-1-cnfourt@gmail.com>
 <20261225014939.58599-3-cnfourt@gmail.com>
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
Date: Fri, 25 Dec 2026 02:03:49 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: rt712-sdca: rt712_sdca_component_remove() drains jack
  work too late
- [Medium] ASoC: rt712-sdca: component remove leaves SDCA IRQs active
  and HIDTX wedged
--

commit 4c1b605eac0059d9eaddebdd5721eb960e972506
Author: Gris Ge <cnfourt@gmail.com>

ASoC: rt712-sdca: clear jack on card teardown

This commit clears rt712->hs_jack and cancels the delayed jack work items
from a new component .remove callback and from set_jack(NULL), skips
re-arming jack work when hs_jack is NULL, and switches the codec mutexes
to devm_mutex_init().

> diff --git a/sound/soc/codecs/rt712-sdca-sdw.c b/sound/soc/codecs/rt712-s=
dca-sdw.c
> index c0385644cd221..ef4408b2f7a1e 100644
> --- a/sound/soc/codecs/rt712-sdca-sdw.c
> +++ b/sound/soc/codecs/rt712-sdca-sdw.c

[ ... ]

> @@ -345,7 +345,7 @@ static int rt712_sdca_interrupt_callback(struct sdw_s=
lave *slave,
>  			"%s scp_sdca_stat1=3D0x%x, scp_sdca_stat2=3D0x%x\n", __func__,
>  			rt712->scp_sdca_stat1, rt712->scp_sdca_stat2);
> =20
> -	if (status->sdca_cascade && !rt712->disable_irq)
> +	if (status->sdca_cascade && rt712->hs_jack && !rt712->disable_irq)
>  		mod_delayed_work(system_power_efficient_wq,
>  			&rt712->jack_detect_work, msecs_to_jiffies(30));

[Severity: Medium]
Can skipping jack_detect_work here while SDCA interrupts stay enabled leave
headset button detection wedged across card rebinds?

rt712_sdca_component_remove() clears rt712->hs_jack and cancels the delayed
works, but leaves RT712_GE_RELATED_CTL1 events and SDW_SCP_SDCA_INTMASK1/2
enabled.  While the codec stays bound without a card, jack/button events ke=
ep
firing; a button press transfers HIDTX ownership to Host (0).

rt712_sdca_interrupt_callback() then clears SDW_SCP_SDCA_INT2 in hardware
and skips scheduling jack_detect_work because rt712->hs_jack is NULL.  Since
rt712_sdca_button_detect() is the only path that returns HIDTX ownership to
the device, and rt712_sdca_jack_init() does not reset it on a later card
rebind, button detection stays broken until a codec hardware reset.

[ ... ]

> diff --git a/sound/soc/codecs/rt712-sdca.c b/sound/soc/codecs/rt712-sdca.c
> index d2ca67390b040..6103e9911a620 100644
> --- a/sound/soc/codecs/rt712-sdca.c
> +++ b/sound/soc/codecs/rt712-sdca.c

[ ... ]

> @@ -701,6 +710,22 @@ static int rt712_sdca_set_jack_detect(struct snd_soc=
_component *component,
>  	return 0;
>  }
> =20
> +/*
> + * The jack belongs to the card but this component can outlive it: the c=
ard is
> + * torn down when any of its component drivers is unbound. Drop the card=
-owned
> + * jack pointer and drain the delayed jack work before the card, its DAPM
> + * context and the snd_jack it owns are freed.
> + */
> +static void rt712_sdca_component_remove(struct snd_soc_component *compon=
ent)
> +{
> +	struct rt712_sdca_priv *rt712 =3D snd_soc_component_get_drvdata(compone=
nt);
> +
> +	scoped_guard(mutex, &rt712->disable_irq_lock)
> +		WRITE_ONCE(rt712->hs_jack, NULL);
> +	cancel_delayed_work_sync(&rt712->jack_detect_work);
> +	cancel_delayed_work_sync(&rt712->jack_btn_check_work);
> +}

[Severity: Medium]
Does rt712_sdca_component_remove() drain jack work too late during card
teardown, leaving a use-after-free on jack->input_dev and card->widgets?

In snd_soc_card_cleanup_resources(), snd_card_disconnect_sync() and earlier
components' snd_soc_dapm_free() run before rt712_sdca_component_remove().
Until then, rt712->hs_jack is still non-NULL, and
rt712_sdca_btn_check_handler() never checks card->instantiated.

CPU0 (card teardown)               CPU1 (kworker)
snd_soc_card_unbind()
  snd_soc_card_cleanup_resources()
    snd_card_disconnect_sync()
      snd_jack_dev_disconnect()
        input_unregister_device()
                                   rt712_sdca_btn_check_handler()
                                     snd_soc_jack_report(hs_jack, ...)
                                       snd_jack_report()
                                         input_get_device(jack->input_dev)
                                           <-- use-after-free
    snd_soc_card_link_components_remove()
      ...
      rt712_sdca_component_remove()
        cancel_delayed_work_sync(...)

snd_jack_dev_disconnect() frees jack->input_dev via input_unregister_device=
()
before clearing jack->input_dev, while snd_jack_report() reads jack->input_=
dev
without jack->input_dev_lock.

In addition, CPU DAI components are removed before CODEC components in
snd_soc_card_link_components_remove(), so their snd_soc_dapm_free() unlinks
and frees widgets from card->widgets without card->dapm_mutex while
snd_soc_jack_report() -> dapm_find_widget() walks card->widgets.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225014939.5859=
9-1-cnfourt@gmail.com?part=3D2
