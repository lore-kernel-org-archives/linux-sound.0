Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796600106;
	b=3rGg2tyfwotcHCw/u70dWBi1x2jOpGK1FYBVNtQhFKMCwCHDV8HhhO+9M/eCc6WmVpVt
	 09Sww9+jDh2M8rGc2nrHpmfZahsqtq1FDzvOHbGHRQSI7soub2hnQfzwyvy78V/L6m8M3
	 UjXMZpAxWdTmoLzBerg9SLFSy8Iczrsr46gXOhvJ5O48Ra0s4mhZ6MC5SOR5sHoTFsFhp
	 Jm2uUj7NeGaP4iv8AprwYE7Sp3p4DczizU6yyhEdU5dptGHpT7ITtRtfchWJ5IGYxy6VG
	 vknIWDHIdLghyGjP9LqQSLAYmHUTkAK8h9iGpXW8aCu/EaJYlyG5ak7B/sxfRQ9OLNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796600106;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=rVGhl1HAXigaCNeEBkAdEDg+1gxSKSHzbg0/0hJo3KM=;
	b=RD/AttJ/RI/QX55t014M7KvXRCWm3GWX8gnwe7HTTyl/fxLfap8EgihqZNLN6wy347yS
	 wqW8iG+WX2z5cRJq5/eippFxcTQhWcLN9vpA7wX4YY4IsJFWhEbGRqWNeNwiFyO5cSKza
	 eGb23eF+SDbUGeZ4ReDswARua2/LC0a1rVKZBFllVscWZs/3JUWxXj8TvCK3rb93AbWTU
	 trwdGZ6CMYXhGJxkAL4DnaGNjMTes37nq0uNzltA8rk0bwDgIHRlbCbB39HALuz4yRlJH
	 bHR0YpK32xYXQp+8fwz/fGR5tcy3SeOxLXqZj2x1TwWl6Lgh4KNl4/0RZIirihLlNWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jZLmYy8T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81CC0606A31F
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 23:35:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jZLmYy8T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31D081F0093B;
	Sun,  6 Dec 2026 23:35:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796600106;
	bh=rVGhl1HAXigaCNeEBkAdEDg+1gxSKSHzbg0/0hJo3KM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jZLmYy8TlE5cvDto1SCneu5FXrzsL2GSoHii/FhXANVKJ/dSltAwUO9iZTdG0oYqV
	 bKeHb7bbbgMcF7XZIXHZ3jSNsHOueFQhszHxVLUMitFZf0G9R0KJfioLsd9wXbGrYN
	 JzJQZxrMO5/6UsAKhieMWAqdAAdUsDmgAR1f6Ri9PikBltRZWXkC8zadrs4f+A6Tdb
	 8lL5h3zTGzqZ35W8/bppvOVO54gFJrBmOmH4cZfpqKmj8FrAPwlyJg4a1MQ/ztUspP
	 5nPGh7hoRbaZs6Zo3G5RY4sQfEd+Ockgo8gcYhuj9oMTJzSVEVDS8NMjuAH6AQz2V6
	 Wm1fnhd4+bM7g==
Message-ID: <sashiko-outbox-253049@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: tegra: Don't report jack events to a freed jack
Reply-To: sashiko-reviews@lists.linux.dev
To: "Patrick Fischer" <admin@tsv-stahl-riesa.de>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261207-upstream-tegra-asoc-jack-v1-1-462865a0d2cb@tsv-stahl-riesa.de>
References: <20261207-upstream-tegra-asoc-jack-v1-1-462865a0d2cb@tsv-stahl-riesa.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 23:35:05 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ASoC: tegra: jack GPIO work races with card re-bind
  initialization
- [Medium] ASoC: tegra: workqueue mismatch in
  tegra_machine_jack_add_gpio() breaks flush
- [Medium] ASoC: tegra: racing jack->jack clear in
  tegra_machine_jack_detach_gpio()
- [Low] ASoC: tegra: direct access to private snd_soc_jack_gpio and
  snd_soc_jack fields
--

commit a55fb29bfad9d179486857ecae25ea8aa79f8753
Author: Patrick Fischer <admin@tsv-stahl-riesa.de>

ASoC: tegra: Don't report jack events to a freed jack

This commit requests Tegra jack detection GPIOs only on the first card bind,
reschedules their work item on subsequent binds, and clears jack->jack and
cancels the work item from a new DAI link exit callback before the card is
freed.

> diff --git a/sound/soc/tegra/tegra_asoc_machine.c b/sound/soc/tegra/tegra=
_asoc_machine.c
> index c4e62e2b7fd07..f72ed1321c74f 100644
> --- a/sound/soc/tegra/tegra_asoc_machine.c
> +++ b/sound/soc/tegra/tegra_asoc_machine.c

[ ... ]

> @@ -138,6 +139,54 @@ static const struct snd_kcontrol_new tegra_machine_c=
ontrols[] =3D {
>  	SOC_DAPM_PIN_SWITCH("Mic Jack"),
>  };
> =20
> +/*
> + * snd_soc_jack_add_gpios() ties the detection GPIO, its IRQ and its wor=
k to
> + * the platform device, while the jack it reports to is freed together w=
ith
> + * the sound card. The card can be unbound and bound again while the pla=
tform
> + * device stays bound, for example when the codec driver is unbound. Req=
uest
> + * the GPIOs only on the first bind and point them at the new jack on la=
ter
> + * binds.
> + */
> +static int tegra_machine_jack_add_gpio(struct snd_soc_jack *jack,
> +				       struct snd_soc_jack_gpio *gpio)
> +{
> +	int err;
> +
> +	if (gpio->jack) {
> +		/* Report the current state to the new jack */
> +		schedule_delayed_work(&gpio->work,
> +				      msecs_to_jiffies(gpio->debounce_time));
> +		return 0;
> +	}

[Severity: Medium]
Can scheduling gpio->work on system_percpu_wq break the flush in
tegra_machine_jack_detach_gpio()?

gpio_handler() and snd_soc_jack_pm_notifier() in sound/soc/soc-jack.c queue
gpio->work on system_power_efficient_wq, while schedule_delayed_work() here
queues it on system_percpu_wq.  In kernel/workqueue.c:__queue_work(),
non-reentrancy across pools is only enforced within the same workqueue, so a
GPIO IRQ or PM resume can start a second execution on
system_power_efficient_wq and overwrite the pool ID in work->data:

CPU0 (system_percpu_wq)           CPU1 (card unbind / IRQ)
gpio_work()
  snd_soc_jack_report()
                                  gpio_handler()
                                    queue_delayed_work(
                                      system_power_efficient_wq,
                                      &gpio->work, ...)
                                  tegra_machine_jack_detach_gpio()
                                    cancel_delayed_work_sync(&gpio->work)
                                      /* checks only newer pool */
                                  soc_cleanup_card_resources()
                                    snd_card_free()
  snd_jack_report()  <-- use-after-free

Because start_flush_work() only inspects the single pool recorded in
work->data, cancel_delayed_work_sync() can return while the first gpio_work=
()
is still running, letting card teardown free struct snd_jack underneath it.
Queueing on system_power_efficient_wq with queue_delayed_work() avoids the
workqueue mismatch.

> +
> +	err =3D snd_soc_jack_add_gpios(jack, 1, gpio);
> +	if (err)
> +		gpio->jack =3D NULL;
> +
> +	return err;
> +}
> +
> +/* Stop reporting to a jack that is going to be freed with the card */
> +static void tegra_machine_jack_detach_gpio(struct snd_soc_jack *jack,
> +					   struct snd_soc_jack_gpio *gpio)
> +{
> +	if (!gpio->jack)
> +		return;
> +
> +	WRITE_ONCE(jack->jack, NULL);
> +	cancel_delayed_work_sync(&gpio->work);
> +}

[Severity: Medium]
Can clearing jack->jack before cancel_delayed_work_sync() cause a NULL
pointer dereference in the ASoC jack tracepoints?

snd_soc_jack_report() checks jack->jack once and then invokes
trace_snd_soc_jack_report() and trace_snd_soc_jack_notify(), both of which
evaluate jack->jack->id unconditionally via __string(name, jack->jack->id) =
in
include/trace/events/asoc.h:

CPU0 (gpio_work)                  CPU1 (card unbind)
snd_soc_jack_report()
  if (!jack || !jack->jack)
                                  tegra_machine_jack_detach_gpio()
                                    WRITE_ONCE(jack->jack, NULL)
  trace_snd_soc_jack_report()
    jack->jack->id  <-- NULL pointer dereference

When either tracepoint is enabled, clearing jack->jack without
synchronization while gpio_work() is in flight crashes the workqueue thread.

[Severity: Medium]
Will gpio_work() race with card re-bind initialization because the GPIO IRQ
handler and PM notifier stay armed after tegra_machine_jack_detach_gpio()?

cancel_delayed_work_sync() re-enables gpio->work before returning, and
neither gpio_handler() nor snd_soc_jack_pm_notifier() is disabled.  On a
later bind, a GPIO edge or system resume can run gpio_work() while
tegra_asoc_machine_init() re-initializes the static struct snd_soc_jack:

CPU0 (card re-bind)               CPU1 (gpio_work)
snd_soc_card_jack_new_pins()
  jack_new()
    snd_jack_new()
      *jjack =3D jack
  snd_soc_jack_add_pins()
                                  snd_soc_jack_report()
                                    if (!jack || !jack->jack)
                                    mutex_lock(&jack->mutex)
    list_add(..., &jack->pins)      list_for_each_entry(..., &jack->pins)
                                      <-- unlocked list race

Because snd_jack_new() publishes jack->jack before snd_soc_jack_add_pins()
populates jack->pins and jack->jack->kctl_list without holding jack->mutex,
a concurrent gpio_work() can walk those lists while they are being mutated,
risking list corruption or an oops.

On weakly ordered ARM/ARM64 CPUs, the plain store of jack->jack and plain
load in snd_soc_jack_report() also lack release/acquire ordering, so
gpio_work() can observe a non-NULL jack->jack before mutex_init(&jack->mute=
x)
or list head initialization is visible.

After tegra_asoc_machine_init() returns, snd_soc_bind_card() calls
dapm_add_path() without card->dapm_mutex, racing with gpio_work() calling
snd_soc_dapm_sync().

On boards with nvidia,coupled-mic-hp-det, re-bind briefly overwrites
tegra_machine_mic_jack_gpio.desc with machine->gpiod_mic_det before restori=
ng
machine->gpiod_hp_det while gpio_work() can read gpio->desc.

WRITE_ONCE(jack->jack, NULL) in tegra_machine_jack_detach_gpio() also races
without jack->mutex against the plain loads in snd_soc_jack_report().

[Severity: Low]
Both tegra_machine_jack_add_gpio() and tegra_machine_jack_detach_gpio() rea=
ch
into fields marked private in struct snd_soc_jack_gpio (gpio->jack and
gpio->work) and mutate jack->jack outside jack->mutex.

This couples the machine driver to soc-jack.c internals such as the early
!jack->jack check in snd_soc_jack_report() and snd_soc_jack_add_gpios()
leaving gpio->jack set on failure.  Acquiring the detection GPIO descriptors
per card bind and tearing them down with snd_soc_jack_free_gpios() would ke=
ep
the driver on the public API and avoid the lifecycle races above.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-upstream-t=
egra-asoc-jack-v1-1-462865a0d2cb@tsv-stahl-riesa.de?part=3D1
