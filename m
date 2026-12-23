Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994421;
	b=Ot0/mZnzbb1LCZYpgsbzksZkBqGj7TnIhDUnX32KDrt/We/TATDASuwTdYtENarUP2z7
	 6PTV06+fnbMXj2LGUZpMeNOXMcAHmFSMv6lqR3989CvCZsbdN6OrXnS+AUXcqZG7lofm2
	 4YXyBxK41kNl8H7sJKjNqyamvfm1XohbsXk7l9pQLVIPfrNZw9ooPjzdB4muzicCA3RhU
	 mpoeJ1alxAtUhK6XbgxamNkpAyFdOc2SCYWHjOUVdHWiIZSul38WSixpogf+a7AKLxLnE
	 o3Mo6n/+PouPiydZ2XyAHmqez8q66vvOab/DWUplqsgWLt/qGA+dQbBfDYkgRRKHgDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994421;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=P9ct+ABqM/JMpKiCdQJZNUkHIxhcXtSrOa+Z1qp8Ofk=;
	b=JHzWFlTNnbb9/NCfaSXXaOF8s3ZhGmtGtdKgprR7h6oSbNj6PXgNmKlRmT5ugxi2nzMw
	 DDy+ljfK48nmO/b2A+kjpBdkH/g6lnzNOjP1xckv64QyANAbU2lDZwY0xqTKNcl7UGUrD
	 pCnmNlsNNi0qjbmvDvLowDOaDubY14d6Qw6TOJGRMDZ4KpdcJ7ttkVnJ+xmVHfxfwI6C+
	 E25QyquN06LzMMo+I7tMjNbslnL5Ig9ERVp5nltFetdENsBHqkfMRwy6+VOIeewug1KDW
	 hvK2fFw21PKTPSMohEJsLBJ8x/0XJcTfCShWu5EyCBSmi9JZ7k3XTdYv+SrzP/4tAJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=orMe7KP0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 526F9606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 02:53:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=orMe7KP0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA8E71F000DA;
	Wed, 23 Dec 2026 02:53:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797994420;
	bh=P9ct+ABqM/JMpKiCdQJZNUkHIxhcXtSrOa+Z1qp8Ofk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=orMe7KP0Ekzllqa97iEQXtSf9lbZUD0kSrI02Ezw/VRu3WlHBqkew2zWxk9FrcXKX
	 xejpMpw5TRB759s2Bj8VIg/b9lXfh19MPhz6fF4eplkd86GYqERZR2Pi9SKSGnYnHY
	 YU2l9aVuY9yEOXZnmrm9scg+GpQzwsfYjV2Omrmyct3oGw15foRPidCD6ljh906ZP+
	 pnhZ+zOae/vw59DbnFQAGXMEWU0nI7RfiYAwTSdy1CaDwEM3m70pWsFyhr+H60onu4
	 6urHxEXIGvxiuZRVWQuvqgxshlMcNLtQXsrxEUcidLzyezi3CDPY7WouHhjbJjwBcO
	 MyStZsK0iEKvw==
Message-ID: <sashiko-outbox-285306@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] ASoC: Intel: cht_rt5677: Power MICBIAS1 for headset
 buttons
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
In-Reply-To: <20261223023842.1652671-5-mauriziocasciano7@gmail.com>
References: <20261223023842.1652671-1-mauriziocasciano7@gmail.com>
 <20261223023842.1652671-5-mauriziocasciano7@gmail.com>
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
Date: Wed, 23 Dec 2026 02:53:40 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ASoC: Intel: cht_rt5677: UAF between RT5677 DAPM free and
  ts3a227e_interrupt()
- [Medium] ASoC: Intel: cht_rt5677: resume race between ts3a227e IRQ and
  rt5677_resume()
- [Medium] ASoC: Intel: cht_rt5677: jack DAPM sync leaves RT5677 VREF in
  fast-charge mode
--

commit a92ce6b4112aa56c82a3ce6253ec58305be67450
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: Intel: cht_rt5677: Power MICBIAS1 for headset buttons

This commit switches cht_rt5677_headset_init() to
ts3a227e_enable_jack_detect_with_bias(), binding the TS3A227E headset
button path to MICBIAS1 in the RT5677 DAPM context with a 50 ms settling
delay.

> diff --git a/sound/soc/intel/boards/cht_rt5677.c b/sound/soc/intel/boards=
/cht_rt5677.c
> index 48b5630468968..6f4ebec8694c1 100644
> --- a/sound/soc/intel/boards/cht_rt5677.c
> +++ b/sound/soc/intel/boards/cht_rt5677.c

[ ... ]

> @@ -359,7 +361,14 @@ static int cht_rt5677_headset_init(struct snd_soc_co=
mponent *component)
>  		return ret;
>  	}
> =20
> -	return ts3a227e_enable_jack_detect(component, jack);
> +	codec_dai =3D snd_soc_card_get_codec_dai(card, CHT_CODEC_DAI);
> +	if (!codec_dai)
> +		return -ENODEV;
> +
> +	dapm =3D snd_soc_component_to_dapm(codec_dai->component);
> +	/* Allow MICBIAS1 to settle before the switch samples MICP. */
> +	return ts3a227e_enable_jack_detect_with_bias(component, jack, dapm,
> +						    "MICBIAS1", 50);

[Severity: Medium]
Can this trigger a use-after-free on RT5677 DAPM widgets during card
teardown?

Binding ts->bias_dapm to RT5677 ties the auxiliary TS3A227E IRQ handler
to a link component whose DAPM widgets are freed first.  In
snd_soc_card_cleanup_resources(), snd_soc_card_link_components_remove()
frees RT5677 widgets unlocked before ts3a227e_remove() disables ts->irq:

CPU0                                 CPU1
snd_soc_card_cleanup_resources()
  snd_soc_card_link_components_remove()
    snd_soc_dapm_free(rt5677->dapm)
      snd_soc_dapm_free_widget(w)    ts3a227e_interrupt()
                                       ts3a227e_update_keys()
                                         __dapm_set_pin(ts->bias_dapm, ...)
                                           dapm_find_widget()
                                             <-- use-after-free
  snd_soc_card_aux_remove()
    ts3a227e_remove()
      disable_irq(ts->irq)

Because __dapm_set_pin() does not check card->instantiated, a jack
interrupt landing in that window walks card->widget_list_head and mutates
widget dirty and edge lists concurrently with snd_soc_dapm_free_widget(),
corrupting the lists or dereferencing freed widgets.

[Severity: Medium]
Could ts3a227e_interrupt() race with rt5677_resume() during system resume
and power up MICBIAS1 while RT5677's regmap is still cache-only?

Because the card links to the TS3A227E device as a PM supplier,
ts3a227e_resume() re-enables ts3a227e->irq before deferred card resume.
snd_soc_card_resume_deferred() then sets SNDRV_CTL_POWER_D2, unblocking
dapm_suspend_check(), before rt5677_resume() finishes its 10 ms delay:

kworker (deferred_resume_work)       IRQ thread (ts3a227e_interrupt)
snd_soc_card_resume_deferred()
  snd_power_change_state(..., D2)
  rt5677_resume()
    msleep(10)  /* cache_only */     ts3a227e_update_keys()
                                       snd_soc_dapm_sync()
                                         rt5677_set_bias_level(PREPARE)
                                         rt5677_set_micbias1_event()
                                         ts3a227e_keys_event()
                                           <-- writes cache-only regmap
    regcache_cache_only(..., false)
    regcache_sync()

A jack event in this window writes RT5677 bias and MICBIAS1 into the
cache-only regmap (or races with regcache_sync()) and enables button
detection before hardware MICBIAS1 has settled, risking spurious button
presses or stale bias state if regcache_sync() fails.

[Severity: Medium]
Does attaching Headset Buttons (snd_soc_dapm_line) to RT5677's DAPM
context leave VREF1 and VREF2 stuck in fast-charge mode when a four-pole
headset is inserted with no active stream?

Enabling Headset Buttons in a non-stream DAPM sync raises RT5677 to
SND_SOC_BIAS_ON.  rt5677_set_bias_level() clears RT5677_PWR_FV1 and
RT5677_PWR_FV2 on PREPARE, but dapm_seq_run() skips the
SND_SOC_DAPM_POST("vref") callback on SND_SOC_DAPM_STREAM_NOP:

sound/soc/codecs/rt5677.c:rt5677_vref_event() {
	...
	if (snd_soc_dapm_get_bias_level(dapm) !=3D SND_SOC_BIAS_ON &&
		!rt5677->is_vref_slow) {
		mdelay(20);
		regmap_update_bits(rt5677->regmap, RT5677_PWR_ANLG1,
			RT5677_PWR_FV1 | RT5677_PWR_FV2,
			RT5677_PWR_FV1 | RT5677_PWR_FV2);
		rt5677->is_vref_slow =3D true;
	}
	...
}

Because bias_level is already SND_SOC_BIAS_ON, subsequent playback and
capture streams also bypass rt5677_vref_event(), keeping VREF1 and VREF2
in fast-charge mode until the headset is unplugged or the system suspends.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223023842.1652=
671-1-mauriziocasciano7@gmail.com?part=3D4
