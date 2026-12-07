Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670525;
	b=ej0TFZMt0QK0gLCxVgy1KBDlgFVToETSKhHlvquF5uThKjO4GTTmjykf0jZjOW1RD50E
	 3fJWKq8L2DQee5Hha0zIkHsAtEOSQcRUemacbGV8ZSrWeLXcuas8C51OPlPtEVa6KpXNt
	 K8BojUsMToB6d+k+4T223Mu5RoX8lI0VFDRkHhFLGTq0Z/nxcbG7uL69ss45arv+QiIj6
	 R5RZxNSkNgrQUxf7W4aIiNydlBwlRkp458wzx0hGQqQvon9EQEvNMIeMgoQ+hsQR3avFo
	 8Tw52WtATwWc9Apk2E7usVVwD3Lb5fH+meEYzQfchRej8ghaa9LT1ttf9WlnhOXIRSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670525;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=/gCz2xL0NHDonN09DJb2JdvuxZzGHOZeZIB+UpcbEeU=;
	b=CmhOpHXVyYfD7Af8ES1YUjk+Vu/xzczLBwrQE5/2WRneWvEvzZYDGxtOlB8Zj1gPIKLM
	 eWnIgkFUKZggqiZwe+4jbmuKJCjqEG3N3araoY1W0UeyKvbyYKF3G0jQcFp56pn6G/TQS
	 w6zBVG2PnkDGzzQszVSU7mwxphpDn8V4+tDbIG8WhMRtWjz8YzBUe8YV/UWKtrOQU3L+U
	 1odbLBollP6TZAWRDAvXP/3131B/HD+a99dO+XZHG1/Qwn6/tx4h3Ov/8gD4Gxnb2/ror
	 riKUpjK+QyXkaVpj1BLyNxlwcucNUF1MFyPiLGXQqxSoEityN+xe9MfpOkk41KXOjnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PP4JPrFG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9AD9606A33A
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 19:08:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PP4JPrFG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E7A31F00A06;
	Mon,  7 Dec 2026 19:08:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796670525;
	bh=/gCz2xL0NHDonN09DJb2JdvuxZzGHOZeZIB+UpcbEeU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=PP4JPrFG/inuDc46EW+VJX2WV/k6pCyEr4RwYwBmK/8eeLik2cewuBCWMTKKCrYyA
	 pojuGldDFibjDaH9D7Y2ond+vJcVi+JFrbNGow38tV7tjPdfDdX05dY6P36Znza/hB
	 +9X5b8khtqpokMnO6fxYafWHBghSazneo3sZ1Sct4HfOmiBuF9n+ZkmzK3dYVzXWEf
	 km9dm5SSY9OFUZ22AOZbHnBlTVxa8kAxIRcqoEYv4Wx9QX2ob1HiaVYpsWree/N4ST
	 CnXqxjvP6WwwSouCqF4IlOrc7cWhs52tqdDdpaklp/o/6tgF3kHQgAHdWIHTtrKAHo
	 xegviueanLEIA==
Message-ID: <sashiko-outbox-254829@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 08/12] ALSA: pcm: oss: Unlock temporarily around
 schedule() in snd_pcm_oss_sync1()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takashi Iwai" <tiwai@suse.de>, linux-sound@vger.kernel.org
In-Reply-To: <20261207152546.2367344-9-tiwai@suse.de>
References: <20261207152546.2367344-1-tiwai@suse.de>
 <20261207152546.2367344-9-tiwai@suse.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:08:45 +0000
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
- [High] ALSA: pcm: oss: missing exclusive buffer lock in
  snd_pcm_oss_sync()
--

commit aa53de176de67dca7023ff35f2ea7e39251b6875
Author: Takashi Iwai <tiwai@suse.de>

ALSA: pcm: oss: Unlock temporarily around schedule() in snd_pcm_oss_sync1()

This commit unlocks runtime->oss.params_lock around schedule_timeout() in
snd_pcm_oss_sync1() so other tasks are not blocked while sync waits.

> diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
> index 2a70c90119f89..707d4ccb94bda 100644
> --- a/sound/core/oss/pcm_oss.c
> +++ b/sound/core/oss/pcm_oss.c
> @@ -1689,7 +1689,9 @@ static int snd_pcm_oss_sync1(struct snd_pcm_substre=
am *substream, size_t size)
>  			set_current_state(TASK_RUNNING);
>  			break;
>  		}
> +		mutex_unlock(&runtime->oss.params_lock);
>  		res =3D schedule_timeout(10 * HZ);
> +		mutex_lock(&runtime->oss.params_lock);
>  		if (signal_pending(current)) {
>  			result =3D -ERESTARTSYS;
>  			break;

[Severity: High]
Can dropping runtime->oss.params_lock here let a concurrent write() race
on runtime->oss.buffer and the OSS plugin buffers?

Unlike snd_pcm_oss_write1() and snd_pcm_oss_read1(), snd_pcm_oss_sync()
never calls take_exclusive_buffer_access().  On an O_NONBLOCK playback
stream with a full ring buffer, SNDCTL_DSP_SYNC reaches schedule_timeout()
with runtime->oss.buffer_busy still false:

CPU0 (SNDCTL_DSP_SYNC)             CPU1 (write)
snd_pcm_oss_sync()
  mutex_lock(&oss.params_lock)
  pad runtime->oss.buffer
  snd_pcm_oss_sync1()
    snd_pcm_oss_write2() -> -EAGAIN
    mutex_unlock(&oss.params_lock)
    schedule_timeout()
                                   snd_pcm_oss_write1()
                                     take_exclusive_buffer_access()
                                     mutex_lock(&oss.params_lock)
                                     write runtime->oss.buffer
                                     update buffer_used, period_ptr
                                     mutex_unlock(&oss.params_lock)
    mutex_lock(&oss.params_lock)
    snd_pcm_oss_write2()           <-- writes modified buffer
    oss.buffer_used =3D 0            <-- leaves period_ptr > 0

This corrupts buffered audio data, and if CPU1 drops params_lock in
snd_pcm_oss_write3(), both threads can race on the shared plugin buffers.
Clearing buffer_used while leaving period_ptr non-zero also underflows
buffer_used - period_ptr in snd_pcm_oss_write1() when partialfrag is set.

Acquiring exclusive buffer access in snd_pcm_oss_sync() with
take_exclusive_buffer_access() and release_exclusive_buffer_access() would
serialize runtime->oss.buffer and plugin state across the unlock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207152546.2367=
344-1-tiwai@suse.de?part=3D8
