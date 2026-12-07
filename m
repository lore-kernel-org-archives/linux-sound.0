Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669723;
	b=lexUNyWGC7t5Ju1NZTat90b5k2A7vwtWySMoMf/ddJp99gqsahGD/0UuAC5CjjE+B+7H
	 gWN55ESTg2EJt5xf0blm1k8cfdzDTx9jDgswPhpT9ol1UgwMm76DEI+ZgwRtbaPyqyr2y
	 nxq/UClqZ1l6oRB4hlD35kyqBG2jzgJ675QOWmI4NaIYQ61aZJ4tnANuytN9R6ZB7B605
	 0I2HCBA9tGiVDVtcKlppDswQrHRt9DAsqw+53wd6yCStsZmcRF1uRcYZqEIev/62nhar8
	 SBABq6nCEEi6ZrMeIHvzpKDIlFXNNEnM+5oi0rD1enUv+mlZYmL8DpJy+3FXDVDXeLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669723;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=OT/cCNfmC2FPd50xhYkFAwwXVNvfDgTCXUVSNcAgA5I=;
	b=5kkdVMDwrcYbAXRpUVHsHH1HgSC/avQiRPyPo5364eSyuE2dJjWuLrHoNljYDteXxrrZ
	 YKcsuNHqlpSJkmIq8frnBwHiNRLVVdjfEazGiMHWMAxiJsw+vBrvjk5QtWv/vbRKuiAqY
	 epIqn+VuwqR2du42W5WHo7+UWtsb+7z+bVMhJXymrLPJgF8M6KEeEdbzOVE0+YyhtUxi8
	 5BTnz+K6IoTgCWj8hThC85XgAfkjF32L4RJvPxyF77CXzGWqBKsG6o7Txp6+yxSyi+12l
	 Tivm+3zLDVLUuIRyEAaGGjkO6N0wXHPNhhnqD9wvPAS/UDmftnWkrMyGwTYX/CKFP5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AkRnOqTp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3B7E606A31D
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 18:55:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AkRnOqTp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EFF21F0093B;
	Mon,  7 Dec 2026 18:55:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669723;
	bh=OT/cCNfmC2FPd50xhYkFAwwXVNvfDgTCXUVSNcAgA5I=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=AkRnOqTpRYDYLqTDe9GenS3kZ+8SLVpcDT6mNPKrFNKb86iuN+N+5SUEhzcA6sBbI
	 gKwxoX3qLGbo6B0b2AcTXrNY1SA5UTPnkAn21+HGVioXJyeaw5hUZo4s/v2O5qvK+w
	 w4pJXPeNqpsJmO2pcDOjxjcEmsBEImn+XTJXpoHmQRIaAUyCc6qG70SvbQTorcc8wN
	 aZM9AfCIIYGTN8+XsjRIO3ONH6sI9QMsI6Dvns4+iFyxvJiGz8fsrJolHKEYWxk1Mj
	 YHJMbRf1fjwjNUqKMkDvx+hTmMS4/l9jSFneTAdUb1gGRajIbzgKH4xgP/YJZ3AUJu
	 7P1wmB6Jb91dQ==
Message-ID: <sashiko-outbox-254798@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/5] ALSA: hda: Use snd_device_free_sync()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takashi Iwai" <tiwai@suse.de>, linux-sound@vger.kernel.org
In-Reply-To: <20261207163534.2395807-5-tiwai@suse.de>
References: <20261207163534.2395807-1-tiwai@suse.de>
 <20261207163534.2395807-5-tiwai@suse.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:55:23 +0000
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
- [Low] ALSA: hda: redundant snd_device_free_sync() in
  codec_release_pcms()
--

commit 81e9033a995d0ed470975db129bb27e5fcb279f4
Author: Takashi Iwai <tiwai@suse.de>

ALSA: hda: Use snd_device_free_sync()

This commit replaces snd_device_free() with snd_device_free_sync() when
releasing codec PCM devices in codec_release_pcms().

> diff --git a/sound/hda/common/codec.c b/sound/hda/common/codec.c
> index 0470f4e085f7b..3e2f58f062ca7 100644
> --- a/sound/hda/common/codec.c
> +++ b/sound/hda/common/codec.c
> @@ -744,7 +744,7 @@ static void codec_release_pcms(struct hda_codec *code=
c)
>  	list_for_each_entry_safe(pcm, n, &codec->pcm_list_head, list) {
>  		list_del(&pcm->list);
>  		if (pcm->pcm)
> -			snd_device_free(pcm->codec->card, pcm->pcm);
> +			snd_device_free_sync(pcm->codec->card, pcm->pcm);
>  		clear_bit(pcm->device, pcm->codec->bus->pcm_dev_bits);
>  		kfree(pcm->name);
>  		kfree(pcm);

[Severity: Low]
Is snd_device_free_sync() redundant here after commit a52a60c0cea4
("ALSA: hda: Wait for the files of the codec PCMs before freeing them")?

codec_release_pcms() is only called from snd_hda_codec_cleanup_for_unbind().
hda_codec_driver_remove() and the hda_codec_driver_probe() error path alrea=
dy
disconnect and sync PCM files via hda_codec_sync_pcm_files(), and ASoC codec
removal runs after snd_card_disconnect_sync() in soc_cleanup_card_resources=
().

Syncing here also runs after driver->ops->remove() has already torn down
codec driver state, so it cannot replace hda_codec_sync_pcm_files().  If th=
is
is still wanted as defensive hardening, could the commit message be updated
so it does not state that codec unbind lacks synchronization?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207163534.2395=
807-1-tiwai@suse.de?part=3D4
