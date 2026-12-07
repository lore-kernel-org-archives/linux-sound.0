Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667413;
	b=X+Ct5pPm1gDK2urrETWiHyejgtFFLz8R8Ie+8VSFkaAFHOSqXr+gxlG1f3PEAP76GygF
	 EM6c/Ofiug5/qqVWJhq+odhRURPiy0njnAoICN/8rHbtpnKf+04D6JR3q9i0GwLgy5pzh
	 jIy+3Xzh39y8YsQNDY60eHPv6Iben0UC69tiRjaqbs0EtmcCh/0Tiozv00WiscaKImaeh
	 WwwA05kvqN08hyt/oHWT7McChuh4CkHm2vLMLodPiJXY3x+7zu9dg2k0nzEaBM/Y/KG3B
	 WYhm9sxX5UQmhxRk2vqjVs8EHt4uymsEh5qWgRWtU7iabuLTOW/fk1opM3jpnPItySg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667413;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=LMxWtVIi2gSK8EVKu5QnCoJn0qzVscSig4tg2mA6rWc=;
	b=JqtTIP8F3rqHBScCKO0yJDyJQlt6mdChhjQHgKTeSevbk9nWS0LegnRdzWtaUY+d8oWm
	 KNU2wFZZr47ioaMTBP/13UQ6YPfAgufKbBu7wnmgmqrPgykCnqr+UqHbHz5vhVzuNUi0F
	 vra5COSrsgQPEPqW4Rrf0MgZJM2CblmFjhWcWoHkqaB1uTC9/VBcjJ7fs8Tqk75/CCgCe
	 EL3t+h0EK/AgKAd1fhyToy83wH3Pubk8463G+wGihrwUAyRd0dGLw2zy+XtzFFDcX5Ic2
	 Hx923s6ERBdM9U65Em++R47Ht3E+vKHUMxpPV2miIjD19rJHn+ZEaoV0NPdtlifu3EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RLJD/D0L";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B60E606A31D
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 18:16:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RLJD/D0L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B45701F00936;
	Mon,  7 Dec 2026 18:16:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796667412;
	bh=LMxWtVIi2gSK8EVKu5QnCoJn0qzVscSig4tg2mA6rWc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=RLJD/D0LMDg4JgWEVWZl3xV1A6C3eOBUzvfSSh2/V9C9IbpEruYjpqPfX1w3QSe3O
	 FFwZfSPLHuTOGuI6kPCKf6j86XhwmZQONuk5vCGUN0u+nkEmof3xIQPCouglE7XaFo
	 wTaVFjO3peb4iSQIZRzGX91icwQh5S7hydOF/rtKqpyNw2n/7tFGJS1++1DS1Dz7D8
	 3lx9iaOs6So4A6kPuM18L9bshwK9vE4ere6AYDY5KUKW+zRZwUYYrj6/+jP9e6jiHU
	 lYIBhsZST2O0hVQvHdxs0Rm0J4+9aYbbCL5p6TS+uVYhH/BwSLV+rq4wEui5Q5MMWo
	 E9HD/v1h76jXg==
Message-ID: <sashiko-outbox-254708@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/5] ALSA: emu8000: Fix potential UAF at unbinding
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takashi Iwai" <tiwai@suse.de>, linux-sound@vger.kernel.org
In-Reply-To: <20261207163534.2395807-3-tiwai@suse.de>
References: <20261207163534.2395807-1-tiwai@suse.de>
 <20261207163534.2395807-3-tiwai@suse.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:16:52 +0000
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
- [High] ALSA: emu8000: snd_device_free_sync() deadlocks
  snd_card_disconnect()
- [Medium] ALSA: core: misleading sync contract and doc errors in
  snd_device_free_sync()
--

commit e5e83386c45aac3aa38ed389c1a0bfafcc06ec93
Author: Takashi Iwai <tiwai@suse.de>

ALSA: emu8000: Fix potential UAF at unbinding

This commit switches snd_emu8000_remove() from snd_device_free() to
snd_device_free_sync() when releasing hw->pcm, so that open synth PCM
files are closed before the driver tears down the synth state.

> diff --git a/sound/isa/sb/emu8000_synth.c b/sound/isa/sb/emu8000_synth.c
> index 3414c6d0695f5..fbbc3589bc137 100644
> --- a/sound/isa/sb/emu8000_synth.c
> +++ b/sound/isa/sb/emu8000_synth.c
> @@ -89,7 +89,7 @@ static void snd_emu8000_remove(struct snd_seq_device *d=
ev)
> =20
>  	hw =3D dev->driver_data;
>  	if (hw->pcm)
> -		snd_device_free(dev->card, hw->pcm);
> +		snd_device_free_sync(dev->card, hw->pcm);

[Severity: High]
Can calling snd_device_free_sync() from snd_emu8000_remove() deadlock
snd_card_disconnect()?

snd_seq_device_dev_disconnect() calls device_del() -> snd_emu8000_remove()
synchronously during snd_card_disconnect() -> snd_device_disconnect_all().
Because snd_device_disconnect_all() traverses card->devices in reverse
snd_device_type order, it runs SNDRV_DEV_SEQUENCER before lower-order
devices on the same SB AWE card such as MPU-401 rawmidi (SNDRV_DEV_RAWMIDI)
and SB16 DSP PCM 0 (SNDRV_DEV_PCM).

If a process holds hw->pcm open while blocked in snd_rawmidi_read(),
snd_card_file_sync() sleeps uninterruptibly waiting for hw->pcm to close,
preventing snd_rawmidi_dev_disconnect() from ever running to wake it:

CPU0 (card removal)               CPU1 (userspace)
snd_card_disconnect()             holds hw->pcm open
  snd_device_disconnect_all()     snd_rawmidi_read()
    SNDRV_DEV_SEQUENCER:            sleeps on runtime->sleep
    snd_seq_device_dev_disconnect()
      snd_emu8000_remove()
        snd_device_free_sync()
          snd_card_file_sync()    <-- deadlocks waiting for hw->pcm close
    SNDRV_DEV_RAWMIDI:            (never reached to wake CPU1)

This hangs card removal or unbind permanently in uninterruptible sleep and
breaks the non-blocking contract of snd_card_disconnect() and
snd_card_free_when_closed().  Should snd_device_free_sync() skip waiting
when card->shutdown is set, or should sequencer device_del() be deferred
until dev_free?

[Severity: Medium]
Is the kernel-doc contract for snd_device_free_sync() (added in commit
"ALSA: core: Add snd_device_free_sync() helper") accurate about which
devices it synchronizes?

sound/core/device.c:snd_device_free_sync()
 * Note that, as snd_card_free_sync() is performed to the given @device_dat=
a,
 * the synchronization works only when @device_data is the actual device, t=
hat
 * is, the key used for @snd_device_register().
  */

snd_card_file_sync() only waits for card->files_list entries whose
mfile->data matches data, which is only set by open paths using
snd_lookup_minor_data_file() or snd_lookup_oss_minor_data_file() (the
private_data from snd_register_device(), not snd_device_register()).
Today only ALSA PCM and OSS PCM do that; hwdep and rawmidi still call
snd_card_file_add() with mfile->data =3D NULL.

While hw->pcm here is a PCM device, this comment misleads callers on
non-PCM devices into calling snd_device_free_sync() and silently skipping
file synchronization, leaving use-after-free bugs on unbind.  The comment
also misspells snd_card_file_sync() as snd_card_free_sync(), uses
@snd_device_register() parameter markup on a function name, has an extra
leading space before */, and does not document that the helper sleeps
uninterruptibly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207163534.2395=
807-1-tiwai@suse.de?part=3D2
