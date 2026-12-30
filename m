Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611024;
	b=uwECvodm14nikTs1zuszB918W4ZL3envzBZpxUivE7Ck7UoKZzeuXn1kbHvzCP0u3cOc
	 aWSy4kljqXU/kDf4VzBvXf4rvtKs6AfJ+vCayCl9dIFAwPSrUlsVWGnltkCL2GNljzfRd
	 Lk7YyUx8DnUl4iCpImBZZkD2eods6Nf2mQpX4vzcifxA6OePZHZFbZ9AxMAhIzl+UpWP9
	 C/oNU5kSmR2mkBeZdVYXa9iR6KVdIiCDvkT5+9bC6yiPNIZCT7bs7K9l4Nqmbv7rq8Hjz
	 S5HM4sSYJwIYuvyGQogb42vxqIFm+mg48HHBUCbEeDc93aqYfu9jf3yPC7CkFGJEaXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611024;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6yZXLARcsJ9PRsXavv7kBODGyORPMYC8p8fsX0bsJOk=;
	b=LqTkgNxvPRYcqMJ/G5dNm6zhhRI3XfxVfMKeBvs5pv92YzZeW0/lWIKDh563lG3xrlLT
	 pp/k+iHU3cSPaeYCqlw+jFCHDZk+JPReAy6HZRhC+vdXFFkxWrq40x/Fsr8M+FZUzocYq
	 nUpVpFiigktYYeFBDNpyJO1HUmCbW7Ez7MnbFGJd+sHYFgSKZkaESazmDl1RRuecNsq4Q
	 2Vl7pkYOUikK2bVpHpcpPcTveVnoWazhk4vgGinp7sIRzsu5IPSDtubi0hmU1Ec0/jG0f
	 fJTpfPttk8ObLLpcxCA9xJsM3vyoRUM9uR1cvN+4KAp67HknA4fZSz7E13L8lUNa6EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lUmndOC1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0788606A31F
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 06:10:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lUmndOC1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A3931F000D9;
	Wed, 30 Dec 2026 06:10:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798611024;
	bh=6yZXLARcsJ9PRsXavv7kBODGyORPMYC8p8fsX0bsJOk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lUmndOC1IXb+oGEIP9jX76sdWtoLjF0HQJxv6d/ZCOpPtXxPaey6mOwSGig1Bvs9B
	 AV8Vby2Q2AnhyN8c2Cll6V04yDxcxK0kYO045cMoXJEpuxisBBkwaiqd6Ab0MZ5eSz
	 aNA+CM517mrWJrn8DFAuJv6R+45O0KijQSuiukrPEQJIuecXG3JGnhGnqR84wa4s1d
	 +DygQK5PE6T4JkxtS1Sf/aA0k+N4jkfdCk/G2ysByeEfUXChNL8Um1ezA766MN2hYG
	 IqNclQm4I4bmBlPVqMqzwzVlbU7b5IqFc6e6xKELwGj7RhXtQiunPerd1NntUvu6ik
	 cjjfBHzdnb3Tw==
Message-ID: <sashiko-outbox-292337@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/5] ASoC: soc-card: clear component jacks before
 card cleanup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gris Ge" <cnfourt@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261230055803.9701-2-cnfourt@gmail.com>
References: <20261230055803.9701-1-cnfourt@gmail.com>
 <20261230055803.9701-2-cnfourt@gmail.com>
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
Date: Wed, 30 Dec 2026 06:10:24 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ASoC: bind and probe error paths skip jack cleanup and leave
  jack stale
- [Medium] ASoC: unsynchronized component jack tracking races with PM
  and unbind
- [Low] ASoC: component->jack left dangling after remove or failed
  set_jack(NULL)
--

commit ee87683e5f7193980b172be8ccf94a620ad0f511
Author: Gris Ge <cnfourt@gmail.com>

ASoC: soc-card: clear component jacks before card cleanup

This commit records the attached jack in snd_soc_component_set_jack() and
detaches jacks for opt-in components in snd_soc_card_unbind() before card
resource cleanup runs.

> diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
> index 5cb6d11ce60ca..84ff12e3e90ff 100644
> --- a/sound/soc/soc-card.c
> +++ b/sound/soc/soc-card.c
> @@ -923,7 +923,22 @@ static void snd_soc_remove_device_links(struct snd_s=
oc_card *card)
> =20
>  void snd_soc_card_unbind(struct snd_soc_card *card, bool reuse)
>  {
> +	struct snd_soc_component *component;
> +
>  	if (snd_soc_card_is_instantiated(card)) {
> +		/*
> +		 * Disable component jack detection while the card-owned jacks,
> +		 * their input devices and the DAPM widgets are still alive.
> +		 * Codec jack work must not report through those resources once
> +		 * card cleanup starts disconnecting them. Only detach drivers
> +		 * that opted in and actually have a jack attached.
> +		 */
> +		for_each_card_components(card, component)
> +			if (component->driver->set_jack &&
> +			    component->driver->jack_cleanup_on_unbind &&
> +			    READ_ONCE(component->jack))
> +				snd_soc_component_set_jack(component, NULL, NULL);
> +
>  		card->instantiated =3D false;
> =20
>  		snd_soc_remove_device_links(card);

[Severity: Medium]
What happens if snd_soc_card_bind() fails after a jack is attached, before
card->instantiated is set?

Machine drivers attach card-owned jacks during snd_soc_card_bind() (for
example via asoc_sdw_rt_sdca_jack_rtd_init()) before card->instantiated is
set.  On a later bind error, probe_end calls snd_soc_card_cleanup_resources=
()
directly, leaving codec jack work armed against torn-down jacks and DAPM.

Similarly, if snd_soc_component_add_controls() or snd_soc_dapm_add_routes()
fails in snd_soc_component_probe() after snd_soc_component_init() attached a
jack, err_probe calls snd_soc_component_remove() before the component is
added to card->component_list_head and without detaching the jack.

> diff --git a/sound/soc/soc-component.c b/sound/soc/soc-component.c
> index 09a62078a561c..ce5705f560003 100644
> --- a/sound/soc/soc-component.c
> +++ b/sound/soc/soc-component.c
> @@ -350,8 +350,11 @@ int snd_soc_component_set_jack(struct snd_soc_compon=
ent *component,
>  {
>  	int ret =3D -ENOTSUPP;
> =20
> -	if (component->driver->set_jack)
> +	if (component->driver->set_jack) {
>  		ret =3D component->driver->set_jack(component, jack, data);
> +		if (!ret)
> +			WRITE_ONCE(component->jack, jack);
> +	}
> =20
>  	return soc_component_ret(component, ret);
>  }

[Severity: Medium]
Can snd_soc_component_set_jack() race with snd_soc_card_unbind() and system
resume?

Boards such as bytcht_es8316 clear the jack in suspend_pre and re-attach it
in resume_post via snd_soc_card_resume_deferred(), which runs on system_wq
without client_mutex or device_lock(card->dev).  Unbind checks
component->jack unlocked and does not cancel card->deferred_resume_work:

CPU0                                kworker
snd_soc_card_unbind()               snd_soc_card_resume_deferred()
  READ_ONCE(component->jack)
  /* NULL from suspend_pre */
  snd_soc_card_cleanup_resources()
    snd_card_disconnect_sync()
    ...
    snd_card_free()
                                      snd_soc_card_resume_post()
                                        snd_soc_component_set_jack()
                                          <-- re-attaches freed jack

Concurrent calls to snd_soc_component_set_jack() from unbind and
suspend_pre/resume_post also execute component->driver->set_jack() without
mutual exclusion and can commit WRITE_ONCE(component->jack, ...) out of
order relative to the codec's state.

[Severity: Low]
Can component->jack remain a dangling pointer after teardown or a failed
set_jack(NULL) call?

snd_soc_card_unbind() ignores errors from set_jack(component, NULL, NULL),
so a codec that fails mid-teardown (such as rt711_sdca_set_jack_detect()
when pm_runtime_resume_and_get() fails) skips WRITE_ONCE(component->jack,
NULL).  snd_soc_component_remove() also leaves component->jack set.

If the component later rebinds to a card without a jack, the next unbind
will see the stale non-NULL component->jack and spuriously invoke
set_jack(component, NULL, NULL).  Clearing component->jack in
snd_soc_component_remove() and whenever jack is NULL here would avoid
leaving a dangling pointer behind.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230055803.9701=
-1-cnfourt@gmail.com?part=3D1
