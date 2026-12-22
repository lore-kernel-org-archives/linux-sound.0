Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946145;
	b=RKoko0sDDu0636YaoXyl60AEf3/2R3ZT0j3EawpZwMVaHMoYCUdeVvOAxA3QnzLak5t3
	 t26qV0Pq5fUYxYUPOAhl1e5kVH5WfeF1eelmx3xTJDZfaFCo5MUFuVAkdEBs2Zknfp/8v
	 T4qZDyjiT2SfSPP4WyQ9AcNAP9F7dS+zPUxlMC+Sn0K3p3HO7CTKxgKgPEmktaSNSNv4Y
	 fX+3VnEBvKe2QC3R+iXDuf1slD5jb+A+5ijqwU/xjmPIATYhCSj6vkSM2dkGLTSF8MfsX
	 4PAfUTuIjXgqEKZqe3WsF6A/XPYRPWpFW9IFRiXAGQo7N0khVyAJt8FLyluJcQD9iwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946145;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=k9C5R6A16BbbwV8KIrYJnPfJJWvNdiSGydAIib1cipk=;
	b=HjzaGPT+akJKdIV6xHMNcZYrtA1vcjkH049hK79Dffc0Np2T1hI/FV78M2E/95/1oAZo
	 +qlFvv9xNdEIVscAvfCO3h2RfoaA/y4RL6sIcwAmXAdH11/QrweFOYdSBY7QrFz7eOdLw
	 CQlYlOk6X1g+gyVCvsYVnVXrm7YEaM7GJqZnvNurSDypHHUkUsido1uNz/Oe9MtGervXb
	 L3IDPvmuJDEd7j8q74bRKBKx10k//Cv5QfBve0zMDjsIZ6JqS/fBAcNfrT1L1frHNkEA1
	 SFJiCx7yNSqLXqdffxS5NHuAvnPWRO3/8Fxw3fDzx8eCfoiOwef6aMovkJRcxBeweDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g+mLfhBs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CE44606A31A
	for <linux-sound@vger.kernel.org>; Tue, 22 Dec 2026 13:29:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g+mLfhBs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6C741F000D9;
	Tue, 22 Dec 2026 13:29:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797946145;
	bh=k9C5R6A16BbbwV8KIrYJnPfJJWvNdiSGydAIib1cipk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g+mLfhBskzDdXQyACNeRN/18dBKNEqhIbjbAkWOwHe2jqN50i1hbZx49ej1pA9lC5
	 bObXDo3eZzVY4kKGibcjJevFrIUb2upjeceBlc9Dll3h/xeMfMDYEZ0laYJeYowkTQ
	 Oh58BoNDJV7GV9h09AoEtv/QYOsZRf5SHu5VsCeiImLI3rhaSuk2+eHw6xRQ16csk3
	 J6cNHRJqLJ8zvQgYo4wYdE29QbUQnk9sVtRkBAZZdBGI3V/J8li1qRWDrMQe6oa+4O
	 KMq/A6t3ctEINVov6WU1mvyJepu9QWYxqT1bF2Q8+IIUvDqkJX6KyJTMEbchflHY7k
	 WC2JtNPSQTHpQ==
Message-ID: <sashiko-outbox-284394@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: SOF: Intel: hda: Remove devices on SoundWire
 startup failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yige Jiang" <yigejiang86@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <rc-300c-20261202-vc-329-30c4eb035f82@gmail.com>
References: <rc-300c-20261202-vc-329-30c4eb035f82@gmail.com>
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
Date: Tue, 22 Dec 2026 13:29:04 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ASoC: SOF: Intel: hda: unbalanced pm_runtime_put_noidle() on
  SDW startup error
- [Medium] ASoC: SOF: Intel: hda: hda_sdw_exit() before free_irq() races
  with IRQ thread
- [Medium] ASoC: SOF: Intel: hda: hda_codec_device_remove() races with
  IRQ thread
- [Medium] ASoC: SOF: Intel: hda: MMIO writes to unpowered SDW IP on
  startup error
--

commit 2b8827eff13ab2b51e63dce87e3507a4c2fe9dd3
Author: Yige Jiang <yigejiang86@gmail.com>

ASoC: SOF: Intel: hda: Remove devices on SoundWire startup failure

This patch updates the hda_dsp_probe() error path to remove HDA codec
and SoundWire devices and free the multi-link list when hda_sdw_startup()
fails on ACE2+ platforms.

> diff --git a/sound/soc/sof/intel/hda.c b/sound/soc/sof/intel/hda.c
> index 9fc95806697e1..8f00bd0fce43d 100644
> --- a/sound/soc/sof/intel/hda.c
> +++ b/sound/soc/sof/intel/hda.c
> @@ -923,7 +923,7 @@ int hda_dsp_probe(struct snd_sof_dev *sdev)
>  		ret =3D hda_sdw_startup(sdev);
>  		if (ret < 0) {
>  			dev_err(sdev->dev, "could not startup SoundWire links\n");
> -			goto disable_pp_cap;
> +			goto remove_devices;
>  		}
>  	}
> =20
> @@ -933,7 +933,9 @@ int hda_dsp_probe(struct snd_sof_dev *sdev)
> =20
>  	return 0;
> =20
> -disable_pp_cap:
> +remove_devices:
> +	hda_codec_device_remove(sdev);

[Severity: Medium]
Can hda_codec_device_remove() race with hda_dsp_interrupt_thread() on
bus->codec_list?

hda_dsp_ctrl_stop_chip() and free_irq() do not run until later in the
error path, so the IRQ thread can still handle a STATESTS interrupt and
walk bus->codec_list unlocked in hda_codec_jack_check() while codecs are
being unlinked and freed:

CPU0                            CPU1
hda_dsp_probe()
  hda_codec_device_remove()
    ...
                                hda_dsp_interrupt_thread()
                                  ...
                                    hda_codec_jack_check()
                                      list_for_each_codec(codec, hbus)
      snd_hdac_bus_remove_device()
        list_del_init(...)
      put_device(&codec->dev)
                                      codec->jacktbl_used  <-- use-after-fr=
ee

Because list_del_init() points codec->list.next to itself and
put_device() frees the codec, the concurrent traversal can spin forever
or hit a use-after-free.  Stopping the chip and calling free_irq() before
removing devices would prevent this.

> +	hda_sdw_exit(sdev);

[Severity: Medium]
Does calling hda_sdw_exit() here underflow the parent PCI device's
runtime PM usage count when sdw_clock_stop_quirks is 0?

When hda_sdw_startup() fails in hda_sdw_check_lcount(),
sdw_intel_startup_controller() never runs and never calls
pm_runtime_get_noresume(ldev->link_res.dev).

However, hda_sdw_exit() -> sdw_intel_exit() -> sdw_intel_cleanup()
unconditionally calls pm_runtime_put_noidle(ldev->link_res.dev) for each
enabled link when !ldev->link_res.clock_stop_quirks, underflowing
sdev->dev's runtime PM reference count.

[Severity: Medium]
Can hda_sdw_exit() also race with hda_dsp_interrupt_thread() on
hdev->sdw?

Because hda_sdw_exit() runs before free_irq(), an active IRQ thread can
still read hdev->sdw unlocked while sdw_intel_exit() frees ctx and its
link devices, or after hdev->sdw is set to NULL:

CPU0                              CPU1
hda_dsp_probe()
  hda_sdw_exit()
    sdw_intel_exit(hdev->sdw)
                                  hda_dsp_interrupt_thread()
                                    lnl_dsp_check_sdw_irq()
                                    hda_dsp_sdw_thread(irq, hdev->sdw)
      sdw_intel_cleanup(ctx)
      kfree(ctx)
                                      sdw_intel_thread(irq, ctx)
                                        list_for_each_entry(...,
                                          &ctx->link_list, ...)
                                          <-- use-after-free
    hdev->sdw =3D NULL

On ACE2+, lnl_dsp_check_sdw_irq() does not check hdev->sdw for NULL, so
if CPU1 reads hdev->sdw after it is cleared, sdw_intel_thread() hits a
NULL pointer dereference instead.  hda_sdw_process_wakeen_common() has a
similar use-after-free window before hdev->sdw is cleared.

[Severity: Medium]
Will hda_sdw_exit() write to unpowered SoundWire IP registers when
hda_sdw_startup() fails?

When hda_sdw_startup() fails before intel_link_startup() runs,
intel_link_power_up() never enables the ACE2+ SoundWire sublink power
rail and sdw->startup_done remains false.

In hda_sdw_exit() -> sdw_intel_exit() -> intel_link_remove(),
intel_link_remove() checks !bus->prop.hw_disabled without checking
sdw->startup_done and calls sdw_cdns_enable_interrupt(cdns, false), which
unconditionally writes CDNS_MCP_SLAVE_INTMASK0, CDNS_MCP_SLAVE_INTMASK1,
and CDNS_MCP_INTMASK.

Those MMIO writes hit power-gated SoundWire IP registers, violating
power-domain sequencing and risking fabric timeouts or platform faults.
Guarding the interrupt disable in intel_link_remove() on
sdw->startup_done, matching the other callbacks in
drivers/soundwire/intel_auxdevice.c, would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/rc-300c-20261202-vc=
-329-30c4eb035f82@gmail.com?part=3D1
