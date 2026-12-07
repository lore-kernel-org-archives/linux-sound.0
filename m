Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668327;
	b=s8KjYPBaHB5Fh6s4GpRGKq0/iMXIAvbJhz6b7P+q2dFivH46ZwGsUGcTJzyQ0j4eaAhw
	 oCg2c0C82+5wJpkuK/PFXKNqMcVsVSHVkO3PExaBXeZyRKGYaxT4bl7dzu5r1buvGdeGo
	 goTIeppKOFoYWKvcNz6Dg66iXJw/8iY/UTFKXhG20XhVDvJmS7wCre9oMtxNnKKxrZHad
	 jlYS7AfrZz6WqRzRFeSGI0sI+ydVEwTYabNtW7oUOs8UVzNc5T4hV9gcJ5n6q/0Tg6nhG
	 LtxFSBmjLcOgRhYxK865xTdUxEmYl9TvLjXDoHy2QiDTYYGnIS+xMq3VHYtvbk+KxBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668327;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=LDFaK/QZZsnUlQjgK+q/3h7IuaHVHGlTIekfHSx4ehE=;
	b=5kzGd9cV0hdec1v06vQBmvDkGcz10s6zbDsq1DhHAaHMURPitfatwjCjG3b7SyLtuVPH
	 fKhxHe0Fc2MpwAvuqmRl6adzrCGp6ReQll3AKTtnOjr+4lJSTDzAGXmah4pHt4PEl8VZG
	 DRsX60sWP2T0VQDfKBtJUDLzuZ1DLEcHWjA4QEmtyezCO5630D8c+tasYPZhLCBvW3THJ
	 W3U2+cMOirauOd72DPUZvDaob4hKqF7zlYDQMLNDqLtAVcHp6SMoPRiE94x7hm/VkCS/v
	 NwdhnqAzvQQ4d09KoY0AdzSjaNqNxUT8HrNJVxLcswJnrJc1IGGY2dHI6o86lOXnPgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XrwTyIzL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C47460A2637
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 18:32:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XrwTyIzL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A7071F00A10;
	Mon,  7 Dec 2026 18:32:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796668327;
	bh=LDFaK/QZZsnUlQjgK+q/3h7IuaHVHGlTIekfHSx4ehE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=XrwTyIzLQi8qNu0UyhuZ3HAqvun370JY0IGlqI0Nbzj2vHzyO9xaDC/G0LB6QzOwx
	 upqVaumDbNYs+TFmFnFxKtjeSoR0lHKGo5ORdBw9cmhjP/nRseCLk3jO529nos4oZW
	 E1Oky87bxK4hgQDyN/bg/Im+m0GhoNF0MOdf3pnXDIcorIVMSzWATrPtv8Om+bGFx0
	 NVKF990ajjd19kIW7sfV4sq4l50aAMSmGJE+7kokGN3vuVFM3niCC3EZezBkmnmedU
	 Lfd7gVUP1T/tk1nVRosMT3m7HXI20IYGiYvQ/0Avu0/XV7r6UqvSAk4iQEU4t3rXhk
	 2RqezONG93CVw==
Message-ID: <sashiko-outbox-254740@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/5] ALSA: emux: Fix potential UAF at unbinding
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takashi Iwai" <tiwai@suse.de>, linux-sound@vger.kernel.org
In-Reply-To: <20261207163534.2395807-4-tiwai@suse.de>
References: <20261207163534.2395807-1-tiwai@suse.de>
 <20261207163534.2395807-4-tiwai@suse.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:32:06 +0000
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
- [High] ALSA: emux: snd_device_free_sync() is a no-op for hwdep and
  virmidi
- [High] ALSA: emux: snd_device_free_sync() cannot sync OSS sequencer
  synth
--

commit b654f01e5e1dc8404af7c143f289ad4316c5db8a
Author: Takashi Iwai <tiwai@suse.de>

ALSA: emux: Fix potential UAF at unbinding

This commit replaces snd_device_free() with snd_device_free_sync() when
tearing down emux hwdep, OSS sequencer synth, and virmidi devices.

> diff --git a/sound/synth/emux/emux_hwdep.c b/sound/synth/emux/emux_hwdep.c
> index 14b990cf3b223..739f8af549bb8 100644
> --- a/sound/synth/emux/emux_hwdep.c
> +++ b/sound/synth/emux/emux_hwdep.c
> @@ -144,7 +144,7 @@ void
>  snd_emux_delete_hwdep(struct snd_emux *emu)
>  {
>  	if (emu->hwdep) {
> -		snd_device_free(emu->card, emu->hwdep);
> +		snd_device_free_sync(emu->card, emu->hwdep);
>  		emu->hwdep =3D NULL;
>  	}
>  }

[Severity: High]
Does snd_device_free_sync() actually wait for open hwdep or rawmidi files
here?

snd_card_file_sync() waits only for entries in card->files_list whose
mfile->data matches device_data.  In sound/core/hwdep.c, snd_hwdep_open()
still uses snd_lookup_minor_data() / snd_lookup_oss_minor_data() and
registers files with snd_card_file_add(), which sets mfile->data to NULL.

Because mfile->data is always NULL, snd_card_file_sync(emu->card, emu->hwde=
p)
returns immediately on unbind while a hwdep descriptor is open, freeing
emu->hwdep and emu and leaving userspace with a use-after-free.

The same applies to snd_emux_delete_virmidi() on emu->vmidi[i], since
snd_rawmidi_open() in sound/core/rawmidi.c also uses snd_card_file_add().
Unbinding while a rawmidi file is open frees the substreams and
snd_virmidi_dev while open files and vmidi->output_work still reference the=
m.

sound/core/hwdep.c and sound/core/rawmidi.c need to be converted to
snd_lookup_minor_data_file() and snd_lookup_oss_minor_data_file() first so
mfile->data is populated and lookup-to-open races are closed.

> diff --git a/sound/synth/emux/emux_oss.c b/sound/synth/emux/emux_oss.c
> index 30e353e7323d1..71f8508425b67 100644
> --- a/sound/synth/emux/emux_oss.c
> +++ b/sound/synth/emux/emux_oss.c
> @@ -80,7 +80,7 @@ void
>  snd_emux_detach_seq_oss(struct snd_emux *emu)
>  {
>  	if (emu->oss_synth) {
> -		snd_device_free(emu->card, emu->oss_synth);
> +		snd_device_free_sync(emu->card, emu->oss_synth);
>  		emu->oss_synth =3D NULL;
>  	}
>  }

[Severity: High]
Can snd_device_free_sync() synchronize emu->oss_synth at all?

emu->oss_synth is a struct snd_seq_device created via snd_seq_device_new(),
not a card character device minor.  The OSS sequencer minors are global
card-less devices registered with NULL card and NULL private_data, so open
/dev/sequencer files are never tracked in emu->card->files_list.

As a result, snd_card_file_sync(emu->card, emu->oss_synth) is always a no-op
and unbinding while /dev/sequencer is open still frees rec and
struct snd_emux_port immediately.  When /dev/sequencer later closes, this
leaks module references because snd_seq_oss_synth_cleanup() sees a NULL slo=
t.

If a synth rebinds into the freed synth_devs slot before reset or close,
snd_seq_oss_synth_reset() also invokes the new synth's reset callback with
the stale freed info->arg.private_data, causing a use-after-free.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207163534.2395=
807-1-tiwai@suse.de?part=3D3
