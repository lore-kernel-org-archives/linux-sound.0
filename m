Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648252;
	b=AU8OR82p210zAMK1UuF+faQmXyQMi6HlHXWpUPiJiEpiPOzVXAls8lD6YkuS8HfdP85U
	 3GPmX0vft5uFHjXR94OQg+b5/DNFNQUH6JuvFUdw9FdAQDt6Z7Qj5iPIjQ/4yQPt4YCZ/
	 Bdhb69dv3cIY7ZWlrLYAWAaFBf8ISEOtjIoLxE2209ptZr1oKTX2x1jvV6yO4UIP3rpU2
	 ijUK5rW8UxW/D8g5kYxVJBFdYw4Rlq1NthxsYgsEn+n/ZVPP+kP6YY+hmxD6f20wbMEsd
	 oh4SPHKBc21CYmI3nG8ThQaTOvIV64sBZfGlt9TWwmNj9yuZkdwgB/ax9JGNFIXi2JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648252;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=TVWpf8YYlpnP2uVeRih379qnH7Erc6nstlXHcqyAS7w=;
	b=R8lodgBMcsmyaX/QtgaQjuQbdh5wEOSlatJ45xH/3SOgV8dtmG3fpu2UkqNIsJQhifnp
	 jCDnT2VXW+z+tSA116y4AL43yGrVRA2Ix/GCJ41WLCjjPsSR+PkBoTO4fyapn3TfUlyJP
	 BsgHbMT03UL0CMty83RllmMVBlUVX2DzRP5yV1wRGPjW9kNxbD+mwTZo15zwunuc1aHZM
	 GB26lMZXh9lNmIj77Re1/Pu6zrXfTU1ipxjpTUH8oAcHEEMX3T1DkA82hbi309Mq000xx
	 kCiw8y/Wgsz9xhCWpeuVSW25zxb66bv9wrL2bOxzHyPe5mu1qjcEQKDSQb1qMAlBn+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MZKvweu0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 155EE606A324
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 12:57:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MZKvweu0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A822C1F00936;
	Mon,  7 Dec 2026 12:57:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648251;
	bh=TVWpf8YYlpnP2uVeRih379qnH7Erc6nstlXHcqyAS7w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MZKvweu0L7Vok+Msyia7MVl2Gmy/vHX7XYXcyqnUkiPCoKJuhAoJQVhKiGrkd8izb
	 1U2PjSs50GokhdXzug+t9cOy8qCWVXuiRLqpeGLv1cQitcTH1O50Nytc6RCh+IavD4
	 /fpYIpgX7FQEk+D7SeuGuitkyVxdStXpdVYvvkQEHjLLU9Gdw0jQK2lZ9JQpnGZc69
	 T2OZRacziksQxGcUANAd1ZiowubDtbR5QwZA1OCZQnZVeq3tJtE0tqNh4VdzNNpmCR
	 ZaMCFAQJNcMoAXSbR8N9numIVM+7On3k8G2oUjFXlGPo0BvgCF2smnr3u4QrbODdb1
	 6NINJ/4Dt4mcQ==
Message-ID: <sashiko-outbox-254073@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ALSA: serial-u16550: shut down buffer_timer on
 teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Luo" <luob87709@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261207123516.506-1-luob87709@gmail.com>
References: <20261207123516.506-1-luob87709@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:57:31 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ALSA: serial-u16550: missing timer shutdown on
  snd_card_register() failure
- [Medium] ALSA: serial-u16550: single-bit filemode breaks concurrent
  substreams
--

commit 2633f449e1f3d68fb8643c19cb3d2f7f32b192b4
Author: Bin Luo <luob87709@gmail.com>

ALSA: serial-u16550: shut down buffer_timer on teardown

This commit checks the open bits in snd_uart16550_buffer_timer(), clears
the triggered bits on substream close, and registers a devm action after
snd_card_register() to call timer_shutdown_sync() on teardown.

> diff --git a/sound/drivers/serial-u16550.c b/sound/drivers/serial-u16550.c
> index 8f8bcbcdc8796..ad60fa637d447 100644
> --- a/sound/drivers/serial-u16550.c
> +++ b/sound/drivers/serial-u16550.c
> @@ -298,6 +298,8 @@ static void snd_uart16550_buffer_timer(struct timer_l=
ist *t)
>  	uart =3D timer_container_of(uart, t, buffer_timer);
>  	guard(spinlock_irqsave)(&uart->open_lock);
>  	snd_uart16550_del_timer(uart);
> +	if (!(uart->filemode & (SERIAL_MODE_INPUT_OPEN | SERIAL_MODE_OUTPUT_OPE=
N)))
> +		return;
>  	snd_uart16550_io_loop(uart);
>  }
> =20
> @@ -509,7 +511,7 @@ static int snd_uart16550_input_close(struct snd_rawmi=
di_substream *substream)
>  	struct snd_uart16550 *uart =3D substream->rmidi->private_data;
> =20
>  	guard(spinlock_irqsave)(&uart->open_lock);
> -	uart->filemode &=3D ~SERIAL_MODE_INPUT_OPEN;
> +	uart->filemode &=3D ~(SERIAL_MODE_INPUT_OPEN | SERIAL_MODE_INPUT_TRIGGE=
RED);
>  	uart->midi_input[substream->number] =3D NULL;
>  	if (uart->filemode =3D=3D SERIAL_MODE_NOT_OPENED)
>  		snd_uart16550_do_close(uart);
> @@ -545,7 +547,7 @@ static int snd_uart16550_output_close(struct snd_rawm=
idi_substream *substream)
>  	struct snd_uart16550 *uart =3D substream->rmidi->private_data;
> =20
>  	guard(spinlock_irqsave)(&uart->open_lock);
> -	uart->filemode &=3D ~SERIAL_MODE_OUTPUT_OPEN;
> +	uart->filemode &=3D ~(SERIAL_MODE_OUTPUT_OPEN | SERIAL_MODE_OUTPUT_TRIG=
GERED);
>  	uart->midi_output[substream->number] =3D NULL;
>  	if (uart->filemode =3D=3D SERIAL_MODE_NOT_OPENED)
>  		snd_uart16550_do_close(uart);

[Severity: Medium]
Does clearing the shared OPEN and TRIGGERED bits unconditionally on close
break concurrent substreams on multi-port adaptors such as
SNDRV_SERIAL_MS124W_MB (16 outputs) or SNDRV_SERIAL_GENERIC?

When two output substreams are open and substream 0 closes while substream
1 is actively triggered, clearing both SERIAL_MODE_OUTPUT_OPEN and
SERIAL_MODE_OUTPUT_TRIGGERED now drops uart->filemode to
SERIAL_MODE_NOT_OPENED and runs snd_uart16550_do_close().  That disables
UART interrupts, deasserts MCR lines, restores the old divisor/LCR, and
deletes buffer_timer while substream 1 is still active (previously the
remaining TRIGGERED bit kept filemode non-zero).

In polling mode (uart->irq < 0), the new check in
snd_uart16550_buffer_timer() also causes a regression: once substream 0
clears SERIAL_MODE_OUTPUT_OPEN, later writes on substream 1 only set
SERIAL_MODE_OUTPUT_TRIGGERED and arm buffer_timer, so the timer callback
returns early and tx_buff draining stalls permanently.

Clearing uart->midi_output[substream->number] (and midi_input[]) first and
only clearing the direction's OPEN and TRIGGERED bits when no other
substream in that direction remains open would avoid both regressions.

[ ... ]

> @@ -916,6 +925,11 @@ static int snd_serial_probe(struct platform_device *=
devptr)
>  	if (err < 0)
>  		return err;
> =20
> +	err =3D devm_add_action_or_reset(card->dev,
> +				       snd_uart16550_timer_shutdown, uart);
> +	if (err < 0)
> +		return err;
> +
>  	platform_set_drvdata(devptr, card);
>  	return 0;
>  }

[Severity: Medium]
Can uart->buffer_timer outlive uart if snd_card_register() fails after
exposing the rawmidi device?

Inside snd_card_register(), snd_device_register_all() publishes the rawmidi
device before snd_info_card_register() runs.  If a client opens and writes
to the device in polling mode (uart->irq < 0) during that window and
snd_info_card_register() then fails (for example returning -ENOMEM from
proc_symlink()), snd_serial_probe() returns before registering
snd_uart16550_timer_shutdown():

CPU0                                    CPU1
snd_serial_probe()
  snd_card_register()
    snd_device_register_all()
                                        open + write rawmidi (irq < 0)
                                          arms uart->buffer_timer
    snd_info_card_register() -> -ENOMEM
  return -ENOMEM (no timer_shutdown)
  devres unwind:
    trigger_card_free()
      snd_uart16550_do_close()
        timer_delete() (non-sync)
                                        snd_uart16550_buffer_timer()
                                          waits on uart->open_lock
    devm_kfree(uart)
                                          acquires uart->open_lock
                                            <-- use-after-free

Registering a devres action after snd_card_register() also breaks the
snd_devm_card_new() teardown ordering where trigger_card_free() is expected
to run first to disconnect live userspace files.

Registering devm_add_action_or_reset() right after timer_setup() in
snd_uart16550_create() covers snd_card_register() failures while letting
trigger_card_free() close substreams and clear the OPEN bits under
uart->open_lock before snd_uart16550_timer_shutdown() synchronizes the
timer and frees uart.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207123516.506-=
1-luob87709@gmail.com?part=3D1
