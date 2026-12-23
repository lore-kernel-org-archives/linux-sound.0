Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032579;
	b=obXKsz7qPjysUNu6HZcC8+qVnzyig177/AlzpGKI5g8ruU1PgTfUuBA4G6I1yggM5Laj
	 MWcFEphLXdAAiplTUP4B/ryzPh0UzTOhQpgpntAc1vjCWdnSAJ96fK4b56HA4yfOWYNuL
	 lhGoqMLyfabN2DIbDSTRVrfWbz9oFIS/+lL3ewT8DWbYWn1VmzSRXcscC4/ls+rKHECCR
	 lgdshTsodfXNq+4JcOyzlYNnav6UexJKlYlN643x9/Kpq4mP2hgwjsjcCDOcmxt/4fiN1
	 3xawH9ZbVhUJfD3/4xTIp++w99ChkP+r+oh+JN3SDumTYb7WJ0FuirHVWVb5c76Datw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032579;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6yp1QL/aSqQzwSZDCsf6EKpNVUSO22R7T2HseE61e+A=;
	b=bzWUCZ5u6IMvWep9t5+wdbpbVctbYCKqCwAov1qqMkWHP/2jf+zr+h9dpeV1WhvKBCFo
	 vUagUezu/ax91YSVal5XedHxGD2ieQjAu9MngjYTEprjPAOVSejU+t4okjJLYk6/gvLXD
	 OigkzdxEUyrHJyiAlqyR9qQLoZUK44xv4gt3bHErQ8RuphXGLF04kYPfEXTvEwZ3bl7s3
	 PBA7WFGdIzMDiZTwTX5sjkZLHNtyGSOvCnNyd7+8xYeAIa6KKARlwkoXKdj4atWfCxu2N
	 Vo0NB2YpJf7Fj7JKrxf8O6aLoIkvIUqAOYVFCrc4WPsGQYpw3QD6GFMZmWayB02OTBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aCfSHQs+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A56C606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 13:29:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aCfSHQs+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86F4E1F000D9;
	Wed, 23 Dec 2026 13:29:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798032578;
	bh=6yp1QL/aSqQzwSZDCsf6EKpNVUSO22R7T2HseE61e+A=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=aCfSHQs+l4eOSv0thfY3j7D73t1i7bFV7RUJOTs1GaQZzPzjObzMmerHsLCEFM6r2
	 s9poko8UmCpYhbTkm0ojnMjeMl2riy7uJvzuLXKB53Zz/a2IA9I/PwkeqDTISUfxV9
	 mnX5thiXHZ+Nans8PaytVjTzZfOn4koBkvvCG3QAjQLro7NEFU4pcrz8jg4dmEtmm7
	 Mc0VAHt6E85pgGy2vVnb5+AmfJrbH1Qj6S3p3NnfmvtxguxfZUPnmhRN06yCqXSYBC
	 QPrmwKHg6gg6TB5GJPl2+YKLDDJv9r0gCSKXRBuH4EFdpgZITfgZkYR5AE6ha6vL2U
	 rCKC7tKy1FG6Q==
Message-ID: <sashiko-outbox-286226@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/5] ASoC: Intel: cht_rt5677: Sequence headset keys
 with codec bias
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
In-Reply-To: <20261223131413.3654591-6-mauriziocasciano7@gmail.com>
References: <20261223131413.3654591-1-mauriziocasciano7@gmail.com>
 <20261223131413.3654591-6-mauriziocasciano7@gmail.com>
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
Date: Wed, 23 Dec 2026 13:29:38 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: Intel: cht_rt5677: race between deferred_resume_work
  and codec_exit()
- [Medium] ASoC: Intel: cht_rt5677: hibernation poweroff leaves ts3a227e
  key_work armed
--

commit e843d36e1f52b9de8a921371dec727450dffba94
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: Intel: cht_rt5677: Sequence headset keys with codec bias

This commit maps RT5677 microphone bias to headset button detection and
sequences TS3A227E jack attachment across card probe, suspend/resume, and
link exit.

> diff --git a/sound/soc/intel/boards/cht_rt5677.c b/sound/soc/intel/boards=
/cht_rt5677.c
> index 48b5630468968..5eac3017bb676 100644
> --- a/sound/soc/intel/boards/cht_rt5677.c
> +++ b/sound/soc/intel/boards/cht_rt5677.c

[ ... ]

> @@ -359,7 +375,30 @@ static int cht_rt5677_headset_init(struct snd_soc_co=
mponent *component)
>  		return ret;
>  	}
> =20
> -	return ts3a227e_enable_jack_detect(component, jack);
> +	ctx->headset =3D component;
> +	ctx->jack =3D jack;
> +
> +	return 0;
> +}
> +
> +static int cht_rt5677_connect_jack(struct snd_soc_card *card)
> +{
> +	struct cht_rt5677_private *ctx =3D snd_soc_card_get_drvdata(card);
> +
> +	/* Let MICBIAS1 settle before the switch samples MICP. */
> +	return ts3a227e_set_bias_jack(ctx->headset, ctx->jack, 50);
> +}
> +
> +static int cht_rt5677_disconnect_jack(struct snd_soc_card *card)
> +{
> +	struct cht_rt5677_private *ctx =3D snd_soc_card_get_drvdata(card);
> +
> +	return ts3a227e_set_bias_jack(ctx->headset, NULL, 0);
> +}
> +
> +static void cht_rt5677_codec_exit(struct snd_soc_pcm_runtime *rtd)
> +{
> +	cht_rt5677_disconnect_jack(rtd->card);
>  }
> =20
>  static int cht_rt5677_aif1_startup(struct snd_pcm_substream *substream)

[Severity: Medium]
Can cht_rt5677_connect_jack() race with cht_rt5677_codec_exit() and use a
freed snd_jack?

snd_soc_resume() schedules card->deferred_resume_work, which runs
cht_rt5677_connect_jack() without client_mutex or card->mutex.  When the
card or a component is unbound after resume, snd_soc_card_unbind() ->
snd_soc_card_cleanup_resources() does not cancel deferred_resume_work before
clearing card->instantiated, calling cht_rt5677_codec_exit(), and freeing
card->snd_card (which frees jack->jack).

Because ts3a227e_set_bias_jack() only calls disable_irq() with no mutex,
deferred_resume_work can run concurrently with or after unbind:

CPU0                              CPU1
snd_soc_card_unbind()
  card->instantiated =3D false
  cht_rt5677_codec_exit()
    ts3a227e_set_bias_jack()
  snd_card_free(card->snd_card)
                                  snd_soc_card_resume_deferred()
                                    cht_rt5677_connect_jack()
                                      ts3a227e_set_bias_jack()
                                        ts3a227e_map_keys(jack)
                                          <-- use-after-free

Seeing !snd_soc_card_is_instantiated(jack->card), ts3a227e_set_bias_jack()
calls ts3a227e_map_keys(jack) on the freed jack->jack, re-attaches ts->jack,
and re-arms ts->key_work on the torn-down card.

[ ... ]

> @@ -426,6 +466,9 @@ static const struct snd_soc_card cht_rt5677_card =3D {
>  	.owner =3D THIS_MODULE,
>  	.num_links =3D ARRAY_SIZE(cht_rt5677_dailink),
>  	.num_aux_devs =3D 1,
> +	.late_probe =3D cht_rt5677_connect_jack,
> +	.suspend_pre =3D cht_rt5677_disconnect_jack,
> +	.resume_post =3D cht_rt5677_connect_jack,
>  	.dapm_widgets =3D cht_rt5677_widgets,
>  	.num_dapm_widgets =3D ARRAY_SIZE(cht_rt5677_widgets),
>  	.dapm_routes =3D cht_rt5677_map,

[Severity: Medium]
Can hibernation poweroff leave ts->key_work running after the card and codec
shut down?

During hibernation, .thaw runs snd_soc_resume() -> cht_rt5677_connect_jack(=
),
which schedules ts->key_work for 50 ms when a 4-pole headset is attached.
Next, .poweroff calls snd_soc_poweroff() rather than card->suspend_pre,
shutting down DAPM while leaving card->instantiated set and power_state at
SNDRV_CTL_POWER_D0.  ts3a227e_suspend() only disables the IRQ and does not
cancel ts->key_work:

CPU0                              kworker
snd_soc_resume() (.thaw)
  cht_rt5677_connect_jack()
    mod_delayed_work(key_work)
snd_soc_poweroff() (.poweroff)
  snd_soc_dapm_shutdown()
ts3a227e_suspend() (.poweroff)
  disable_irq(ts->irq)
                                  ts3a227e_key_work()
                                    ts3a227e_process_events()
                                      <-- I2C/DAPM after poweroff

Because system_wq is not frozen during dpm_suspend(), ts3a227e_key_work() c=
an
run after poweroff, see ts3a227e_card_ready() return true, perform I2C
transfers to a suspended device, and re-power RT5677 via DAPM after
snd_soc_dapm_shutdown().  Cancelling ts->key_work in ts3a227e_suspend()
would prevent it from firing across hibernation poweroff.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223131413.3654=
591-1-mauriziocasciano7@gmail.com?part=3D5
