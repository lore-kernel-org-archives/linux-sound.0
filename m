Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247677;
	b=wq/Ayl7fSD+BUZC0/sApUBgTF+AmDNHdhXbCKZ+mWcjuxezXuQXOFvx3D/j6Z7Ule+M6
	 oqBP/JxvLukKcyTHM+ZVOXdLdgVBXMDYxl3A17oK3vUYU3y3UWbGmM0yfKuOYicHk5hAd
	 kctCsQM0pTO2P4h2f7Qt6KGb3+ot9pOzrZ6pwqKz+V4HnxTz5ewVJdFXV1dXzbHMy7SF/
	 0GXv9qhabBXkGJKOCt58OPJ/WFIwqyUMM/zxJPb1dY6vI8MIzQTn0ezd/oIrIg4cYVlvF
	 3FEA8b9nIG0UHHTwolTbBVYLSSPP5/TaD5f+zkAC/HWU3Dv8q2ALdE26rqn2aTjjJQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247677;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=445eikvTOVBBDsjv28LflowMNLACpJwMG0FNQhDlr2k=;
	b=iTe3vx8KLczQxO/mCqsUKsyHEJkGktUfBu+QlgWWfqRRGBkq92JEnXpROXjgzJ4tlTon
	 20z38ObYpRJxzUKo475hnQvZ8fLtiKEPe7Ck4E1piyCUvKkXR1ztP+nIJTYmhf5882jkf
	 fmZ2BlU2Nt1xxSZ5JSKkpNsbSmGEKFsL9Chj8Pz7uB37ibQVZdcI16uVD5/2a/ceQSmaX
	 UiCQIwibbjCkAVmfacxbP6a3YEtNy5llQye+O1bkUmaDjH5cCR5BSCmERbd3vGA8Vwzlh
	 2IElY7gVQQ+Tv1bYCHan4yak0CyQAnuX+35elmbli3K5oxnaRvzWNIhJdGQI64Syiag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GPMHBehz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FFBB606A695
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 11:27:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GPMHBehz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE4C31F01563;
	Mon, 14 Dec 2026 11:27:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797247677;
	bh=445eikvTOVBBDsjv28LflowMNLACpJwMG0FNQhDlr2k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GPMHBehziqTd23nsmXloKiP8t/zfrMX9MAaSpuluapOIyvnyJxVB6G9TSL6VRW3nh
	 YDb70aXPpr28vfKE/B1KzPur5y7+1o0QZpdTAXfTmz5/h9IVkCNLMPi4CgQ1UIaWcf
	 aCe7P6b76Px6EjnK03maPY5KT4gfQzm5Vlck06tQ2xLfdFD0ERG+fWhAXlCZxKKigv
	 VntPdeFnLWUh6rA1xOPz34KciQ3mBeBYIOO/p1ijYDKlBfCPWvJY9Ueh2s8rw1R7qR
	 bZnhjEJUX+qNE9vPjiSfNwDhiRL4wYUBsWVgqmp8mb7NobTc0hj4230gmzA2X0nNjy
	 grGI0ycLeVM3w==
Message-ID: <sashiko-outbox-268437@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: usx2y: Submit the playback URB in hwdep PCM mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maoyi Xie" <maoyixie.tju@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261214-usx2y-hwdep-play-submit-v1-1-d0d465a4a1f2@gmail.com>
References: <20261214-usx2y-hwdep-play-submit-v1-1-d0d465a4a1f2@gmail.com>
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
Date: Mon, 14 Dec 2026 11:27:56 +0000

Thank you for your contribution! Sashiko AI review found no new issues
in this patch, but noticed 1 related pre-existing issue it does not
introduce:
- [High] ALSA: usx2y: unbounded hwptr_done wrap in
  usx2y_usbpcm_urb_capt_retire() [1]
--

commit 4df8c212c36b29e29084564d48995678e906ffa9
Author: Maoyi Xie <maoyixie.tju@gmail.com>

ALSA: usx2y: Submit the playback URB in hwdep PCM mode

This commit replaces the duplicate usx2y_hwdep_urb_play_prepare() call in
usx2y_usbpcm_usbframe_complete() with usx2y_urb_submit(), restoring playback
URB submission in hwdep PCM mode.

> diff --git a/sound/usb/usx2y/usx2yhwdeppcm.c b/sound/usb/usx2y/usx2yhwdep=
pcm.c
> index d6f688377951e..8bc4b5cac4080 100644
> --- a/sound/usb/usx2y/usx2yhwdeppcm.c
> +++ b/sound/usb/usx2y/usx2yhwdeppcm.c
> @@ -202,7 +202,7 @@ static int usx2y_usbpcm_usbframe_complete(struct snd_=
usx2y_substream *capsubs,
>  		err =3D usx2y_hwdep_urb_play_prepare(playbacksubs, urb);
>  		if (err)
>  			return err;
> -		err =3D usx2y_hwdep_urb_play_prepare(playbacksubs, urb);
> +		err =3D usx2y_urb_submit(playbacksubs, urb, frame);
>  		if (err)
>  			return err;
>  	}

[Severity: High]
This problem wasn't introduced by this patch, but in the capture retire
helper usx2y_usbpcm_urb_capt_retire() [1] called from
usx2y_usbpcm_usbframe_complete(), can subs->hwptr_done remain at or above
runtime->buffer_size?

sound/usb/usx2y/usx2yhwdeppcm.c:usx2y_usbpcm_urb_capt_retire() {
    ...
	hwptr_done +=3D lens;
	if (hwptr_done >=3D runtime->buffer_size)
		hwptr_done -=3D runtime->buffer_size;
	subs->hwptr_done =3D hwptr_done;
    ...
}

When a capture stream uses a small ring buffer and a completed URB delivers
at least runtime->buffer_size frames, subtracting runtime->buffer_size once
leaves subs->hwptr_done out of range.

snd_pcm_period_elapsed() then calls snd_usx2y_pcm_pointer(), which returns
that out-of-range position, triggering WARN_ON(pos >=3D runtime->buffer_siz=
e)
in snd_pcm_update_hw_ptr0() and aborting the capture stream with -EPIPE.

[1] https://sashiko.dev/#/bug/linux-152a99df-aa88-4f6e-bc7a-c2cc9582825d

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-usx2y-hwde=
p-play-submit-v1-1-d0d465a4a1f2@gmail.com?part=3D1
