Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631241;
	b=ENitHkwrqXooBFfgpsZT42y4o38CpcgU1w7ICRiptqW8DputGVSYsN6XP9s8Eej/eykB
	 cNkJBeGIowh+gsTzx3GekIRxQngfbifKFh41j5Mm7vrR1CH3pgC7K1tNr3rdzyFGAN16H
	 VK4ymjWVts4e5vCuBh6yypEukQJbpsTmfoaSMkd9htYqqI5pl7Qk//TrBPZsGeDuXcDt8
	 Ls2YcSIQ19yqi7sgHJ1l4/+VvZ/eHmTZLUquN3eiGsMli+x+GUrSyUZTf+uwyox2/Nxoi
	 QPToP0Nm7mAkUqDJ7COqHDyvY4OaAYy16j6ye8bccZnLzk+Nx2FKN5X0yMzN+fLOPPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631241;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=FzXPgqncDAuugzMFVXP/jTWgqsF6FUkyh3763kJKv5c=;
	b=3oDorIFz+bJvhP0vUCnuPuSWChwidmz2BzzyzB3ONL3p793soCxUrlB/wPfksuj0jXwT
	 QpFgBzrFJJVz5LIf62uIqEFywqZnA1OO8quiZG4uiCuy3qIzcaldKpiHeKce5w8e9OS0c
	 s2OYTGdNEUBbti727nsnmE34LoZl5adXO1PkXRc4wlDhPUyrQ1yF/T1IvUG5iATX4aTLj
	 WzG7wCbYlRl7DsYqO/GbwgmQdXfa5+yUHjWsbSwTHjDSo6v5pvxzdrDm+b6xl4+df+o/d
	 Hl6XfZg1c/Kbq5Aqt3R51VqDmZ3arHzJRo49a+YisMtyvBjrP8p+WzG92qe021LqJLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nP8e28SI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1821606A31D
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 08:14:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nP8e28SI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50A661F00936;
	Mon,  7 Dec 2026 08:14:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796631241;
	bh=FzXPgqncDAuugzMFVXP/jTWgqsF6FUkyh3763kJKv5c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nP8e28SIkNdSA13L5g2/2JnP1MrjW+C5O8oSux9Ti54v0EnWhFTgx9jJI4LPO8Qy5
	 nsU9LgQUpQ3uwyzqaIxuW22jAZdUaJyoX2v31N2YbA5LFHIDoM5qwVJjszNsf8hR81
	 H7rAp9uUajzvgn9Dk9Wel0MFkkjk6/2bL1qhWdwjyNmlqwesC5Xezvx5QHo1a2iv1V
	 a7reBAbRo+jUFoe1khN9LPB7gHdl2KoLMHmyGhQqxtFZlp37U1/+wY9SgXyR6qY1lB
	 9wmPLFqfQSO9ALbB7tolgWEpolZvv54kLpBXgcnH3MzrEqBdxnLe3NpjkJfRHe7pPY
	 jOQNokaa0IY0w==
Message-ID: <sashiko-outbox-253547@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: serial-u16550: shut down buffer_timer on teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Luo" <luob87709@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261207075443.378-1-luob87709@gmail.com>
References: <20261207075443.378-1-luob87709@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 08:14:00 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ALSA: serial-u16550: buffer_timer guard bypass allows rmidi
  UAF on unbind
--

commit cdac74d1d61fcd99b870838969db0ec2331853d4
Author: Bin Luo <luob87709@gmail.com>

ALSA: serial-u16550: shut down buffer_timer on teardown

This commit adds a SERIAL_MODE_NOT_OPENED check in
snd_uart16550_buffer_timer() and registers a devm action in
snd_uart16550_create() to call timer_shutdown_sync() on uart->buffer_timer
during teardown.

> diff --git a/sound/drivers/serial-u16550.c b/sound/drivers/serial-u16550.c
> index 8f8bcbcdc8796..fc0fb711847b7 100644
> --- a/sound/drivers/serial-u16550.c
> +++ b/sound/drivers/serial-u16550.c
> @@ -298,6 +298,8 @@ static void snd_uart16550_buffer_timer(struct timer_l=
ist *t)
>  	uart =3D timer_container_of(uart, t, buffer_timer);
>  	guard(spinlock_irqsave)(&uart->open_lock);
>  	snd_uart16550_del_timer(uart);
> +	if (uart->filemode =3D=3D SERIAL_MODE_NOT_OPENED)
> +		return;
>  	snd_uart16550_io_loop(uart);
>  }
[ ... ]
> @@ -780,6 +789,10 @@ static int snd_uart16550_create(struct snd_card *car=
d,
>  	memset(uart->prev_status, 0x80, sizeof(unsigned char) * SNDRV_SERIAL_MA=
X_OUTS);
>  	timer_setup(&uart->buffer_timer, snd_uart16550_buffer_timer, 0);
>  	uart->timer_running =3D 0;
> +	err =3D devm_add_action_or_reset(card->dev,
> +				       snd_uart16550_timer_shutdown, uart);
> +	if (err < 0)
> +		return err;

[Severity: Medium]
Can snd_uart16550_buffer_timer() still dereference a freed uart->rmidi
during unbind?

Because devm_add_action_or_reset() is called before snd_card_register(),
devres teardown runs trigger_card_free() first, which frees uart->rmidi
via snd_card_free() before snd_uart16550_timer_shutdown() runs.  Keeping
buffer_timer idle in that window relies on uart->filemode returning to
SERIAL_MODE_NOT_OPENED (0) once all substreams close.

However, snd_rawmidi_output_trigger() checks substream->disconnected
without locking against snd_rawmidi_dev_disconnect(), so a concurrent
write can set SERIAL_MODE_OUTPUT_TRIGGERED and arm buffer_timer after
disconnect has already called trigger(s, 0):

CPU0 (write/close)                    CPU1 (unbind)
snd_rawmidi_output_trigger(s, 1)
  checks !s->disconnected
                                      snd_rawmidi_dev_disconnect()
                                        s->disconnected =3D true
                                        ops->trigger(s, 0)
  snd_uart16550_output_trigger(s, 1)
    filemode |=3D OUTPUT_TRIGGERED
    arms uart->buffer_timer
close_substream()
  skips trigger(s, 0) (disconnected)
  snd_uart16550_output_close()
    filemode &=3D ~OUTPUT_OPEN
    /* filemode !=3D 0, skips do_close */
snd_card_do_free() -> kfree(rmidi)
                                      <softirq>
                                      snd_uart16550_buffer_timer()
                                        filemode !=3D NOT_OPENED
                                        snd_uart16550_io_loop()
                                          uart->rmidi->name
                                            <-- use-after-free
                                      snd_uart16550_timer_shutdown()

When the timer fires in that window, the SERIAL_MODE_NOT_OPENED check is
bypassed and snd_uart16550_io_loop() dereferences the freed
uart->rmidi->name if UART_LSR_OE is set.  The same race leaves
SERIAL_MODE_INPUT_TRIGGERED set in snd_uart16550_input_close().

Clearing the corresponding triggered bit in snd_uart16550_output_close()
and snd_uart16550_input_close() (and checking for the open bits in
snd_uart16550_buffer_timer() or shutting down the timer before rmidi is
freed) would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207075443.378-=
1-luob87709@gmail.com?part=3D1
