Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798164692;
	b=qwlZ/HAcxLbWq70a828x2yz7KBTgk1Xi5HWaA8YbEGZAkGRNKF5BjJQd5LTuzgZzApab
	 5Zp3mHppZu8MMTZ0tRmOt8gdN2JWd6aR+IAq+hY78fFU4DiTeoQd2pFAGFt4x7b5drLux
	 fp4776b46JGLK8LEb9Wl3bzlzAQc0Ag8KiJmvbiqb5dwL1Ubke/BmFpE7pvsjtRTRoO1v
	 ZqVNH5RMpefxB4BVAJQTG5DpmBTlNgdan3gxh7alWq312Q+EewLqQNhZEWGvD3uIEFn4F
	 7ht2tOK+27xlp7C/TyEx3CwCLwJJ0HFcHl2u27UgqyXDNunT3ThU7X4RklobnCAPhkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798164692;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UiLt8l3xMHvLgfbGXramu4gntGGpUGf5/6o1G3SaWRs=;
	b=PFdZDmi7IodGye7LJtgdl5GncBd45QsdzQ66O/BQlZi90VuvbccQz6/iGCa+zr5xk5j8
	 RqC0zREyRGOBdKdmazgyMIpAFcyFy2LjC6nPOzJ8UbD0uIgEfIENhtD4wvLtRfxVp2lIo
	 24CKtH09rmKEXClrz3Admx3OHJ3yx/7Ny3hQ9rcsooBGDnFCBkG5ZCzsf4AotXQa0abqM
	 E6NYUh2DFiZZay2DEfiiUtTAyHHFJ2hL0zXYz0QEM/hg3z1RiFINK1iQwnWrSNwopSGNY
	 Vt27ESLmTjsGlUSwMAqqrif8CFRZGce8UezLmRx80wEhov+938RNHN53zRVLtI+kuyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BWkRifHk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 208BF606A31A
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 02:11:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BWkRifHk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFF041F000DA;
	Fri, 25 Dec 2026 02:11:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798164691;
	bh=UiLt8l3xMHvLgfbGXramu4gntGGpUGf5/6o1G3SaWRs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BWkRifHkoAoRSIusx19K/ujakuNM4ODlByo1/LR5VU5wGEzLYqVQVleQVr9BnzLJ+
	 5xJVC1XynXitwh68T0MfGEgoo467Txu90W2WBa7c9yiIjV0VBLynXn5h5rG7jGbnoY
	 VoTdyxAn1Wadz0K61dhutgn2wPp+WRKI/mmWdqHrmrCION7YeK5+EwHAnMMsEVSd5z
	 U6Y2RFe8nTozhCVMwzF1fTJ5a6eOeLkcROViK5gMH0gzedhkvJr7CV+QZsfmjFGbsU
	 ujAUKCY2uDLwseVjWuiLlNNfnBc+8F3pZ69Gua65LsdwUVlB1i6SoBvQwJ23A9IFC+
	 stCCEEM0pXt2g==
Message-ID: <sashiko-outbox-287849@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] ASoC: rt711-sdca: clear jack on card teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gris Ge" <cnfourt@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261225014939.58599-2-cnfourt@gmail.com>
References: <20261225014939.58599-1-cnfourt@gmail.com>
 <20261225014939.58599-2-cnfourt@gmail.com>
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
Date: Fri, 25 Dec 2026 02:11:31 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: rt711-sdca: late jack work cancel in
  rt711_sdca_component_remove()
- [Medium] ASoC: rt711-sdca: hardware jack IRQs left armed in component
  remove
--

commit 862dc3e7fb988f28c64aa4e963160b5a4da4788c
Author: Gris Ge <cnfourt@gmail.com>

ASoC: rt711-sdca: clear jack on card teardown

This patch adds a component .remove callback to clear rt711->hs_jack and
cancel the delayed jack and button works during card teardown, cancels those
works in set_jack(NULL), guards hs_jack updates with disable_irq_lock, and
converts the driver's mutexes to devm_mutex_init().

> diff --git a/sound/soc/codecs/rt711-sdca.c b/sound/soc/codecs/rt711-sdca.c
> index 54a3fd0a4e8df..2328437d16b91 100644
> --- a/sound/soc/codecs/rt711-sdca.c
> +++ b/sound/soc/codecs/rt711-sdca.c

[ ... ]

> @@ -563,6 +573,22 @@ static int rt711_sdca_set_jack_detect(struct snd_soc=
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
> +static void rt711_sdca_component_remove(struct snd_soc_component *compon=
ent)
> +{
> +	struct rt711_sdca_priv *rt711 =3D snd_soc_component_get_drvdata(compone=
nt);
> +
> +	scoped_guard(mutex, &rt711->disable_irq_lock)
> +		WRITE_ONCE(rt711->hs_jack, NULL);
> +	cancel_delayed_work_sync(&rt711->jack_detect_work);
> +	cancel_delayed_work_sync(&rt711->jack_btn_check_work);
> +}

[Severity: Medium]
Does canceling the jack works in rt711_sdca_component_remove() run too late
to prevent use-after-free on jack->input_dev and DAPM widgets during card
teardown?

CPU0 (unbind)                      CPU1 (kworker)
snd_soc_card_unbind()
  card->instantiated =3D false
  snd_soc_card_cleanup_resources()
    snd_card_disconnect_sync()
      snd_jack_dev_disconnect()
        input_unregister_device()
                                   rt711_sdca_btn_check_handler()
                                     snd_soc_jack_report(hs_jack, ...)
                                       snd_jack_report()
                                         input_get_device(jack->input_dev)
                                           <-- use-after-free
        jack->input_dev =3D NULL
    snd_soc_dapm_shutdown()
    snd_soc_card_link_components_remove()
      ...
      rt711_sdca_component_remove()

rt711_sdca_btn_check_handler() does not check snd_soc_card_is_instantiated(=
),
so a queued 200 ms button poll can run and self-rearm while
snd_soc_card_cleanup_resources() is in progress, and an already-running
rt711_sdca_jack_detect_handler() can also reach snd_soc_jack_report().
snd_jack_report() reads jack->input_dev without jack->input_dev_lock, racing
with input_unregister_device() freeing it in snd_jack_dev_disconnect().

Earlier components removed before rt711-sdca in
snd_soc_card_link_components_remove() also run snd_soc_dapm_free(), unlinki=
ng
and freeing widgets from card->widgets and card->dapm_list without
card->dapm_mutex while snd_soc_jack_report() walks those lists via
snd_soc_dapm_enable_pin() and snd_soc_dapm_sync() (and can reactivate DAPM
after snd_soc_dapm_shutdown()).

[Severity: Medium]
Should rt711_sdca_component_remove() also disable hardware jack and button
interrupts in RT711_GE_MODE_RELATED_CTL and SDW_SCP_SDCA_INTMASK1/2?

Because rt711_sdca_read_prop() sets prop->wake_capable =3D 1, leaving those
interrupts armed lets jack and button events keep waking the SoundWire devi=
ce
while no card is bound.  rt711_sdca_interrupt_callback() then acknowledges
and drops the event because rt711->hs_jack is NULL.

Dropping a button event skips rt711_sdca_button_detect(), which is the only
path that writes RT711_SDCA_CTL_HIDTX_SET_OWNER_TO_DEVICE to return HIDTX
buffer ownership to hardware.  When a card later rebinds without a hardware
reset, HIDTX ownership stays stuck at the host and headset button detection
remains broken until reset; a dropped jack event also leaves rt711->jack_ty=
pe
stale.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225014939.5859=
9-1-cnfourt@gmail.com?part=3D1
