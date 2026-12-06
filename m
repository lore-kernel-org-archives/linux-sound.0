Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577421;
	b=4CwcPetRpjpM8uU/rtbfVBwFYtqVreHCjmYX8aRDien4J15rGIKroHxY4wKi5XVyOE6O
	 LPQpgNszhDvLw7Jx3Z3EdiG8PPNdVTpT3h2Vx3V0INJi5ZwxJi+PzJ4L1FGl9GCbcaYXw
	 uEM3ws/ouA5jnrGdKQ3xLiRvWWZWsywNwESVN/qSHOKS5DwuJE+xbvlbgEqCto/Kir454
	 wHxRvZl5Ntysz4Qi1F+7/vZgRdh3Iiqx9SiKzQRFqHP7UKy+w8DaAoh7lIf1PX9F3TwZv
	 qkqAAZBO0O17h01O/opICvbJ96ikmkJkTZyvzyU1NUOY/ruz4bJD4LxCRpsEo5iLfsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577421;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=mwQx5+GKzOrq2r55+gAWCX+oSeCYn140cRbNnRvPfqo=;
	b=5ePaJkoVp0Ibe5tDkwNdgnGuMH6MalmCvcJgMtEizOVWrKLQr2hVYJ5lEOTbcWQnNo+X
	 siyIkcZvXSUgtaaJEG0BTj2mnSsXBzXM3UZtIbNW0q4ZzZliwWDjtMxzVIJmMywJ6vDys
	 M6grcgCAx2pN/5rv0Zda0+mVhCiQ6/TuynCUaYqZd7Bqt20SwYNeiEyFHkat2UHjXeyA1
	 cvmNe1xX/fAG2LpsOjCK3AGtAugzjEIvpj9qioCieoseVDQfjMhiHVSS03Kv2ZnNyWqz0
	 aIMla37rL+nrlTmPBD9bpfsMOBpEd9lsHvQ8mAob014tkARB2kaDPHLn/UFjNEbDVSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n4GqdtKR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31095606A31F
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 17:17:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n4GqdtKR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD97A1F0092B;
	Sun,  6 Dec 2026 17:17:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796577420;
	bh=mwQx5+GKzOrq2r55+gAWCX+oSeCYn140cRbNnRvPfqo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n4GqdtKR0i/BSrQ4taOwiZIccTnXN21Tt8yDrQWLLCDc+OA0jmVp4EGLwb2/GE3fa
	 ADV88UGxR5clbElhZErgGZZpaRBvqS631StS0Tth8MM1HU2+gJiy0Xcq3OjTC6MRVe
	 eSDMGHJRSmslAExbcyRdObvUlTyCnm23GvDcPMAQttehvGoSPTZ/xHFtMWOn56Ec2j
	 i70mvq/cSdsel1jMPAeGGCmhdJFiD5Hs+F/ajBNXgiNp2mpvXpvFaEMmQjzGMhLY96
	 OYnsEx67C4AhZWVhDCpKoRiDxWA2vUiVHX+K0QbG8duY+EOchWUgKe3LUdTm9foU0i
	 Ai9EaWV+z/Qag==
Message-ID: <sashiko-outbox-252619@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 12/21] ALSA: mixer_audient: Add control
 initialization at probe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Will Porter" <mrwillporter@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261206164605.3509988-13-mrwillporter@gmail.com>
References: <20261206164605.3509988-1-mrwillporter@gmail.com>
 <20261206164605.3509988-13-mrwillporter@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 17:17:00 +0000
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
- [Medium] ALSA: mixer_audient: missing resume hook for INIT_HW controls
--

commit b5dcbd87ca2374ca459e14562c80ade5d5801f39
Author: Christian Ruppert <arc@gmx.li>

ALSA: mixer_audient: Add control initialization at probe

This commit adds a SND_AUDIENT_CTYPE_FLAGS_INIT_HW flag and an init
field to struct snd_audient_ctrl_type so that snd_audient_add_ctrl()
writes initial hardware values for flagged controls during probe.

> diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
> index 433bb5479d8ef..70ec3274a5e4c 100644
> --- a/sound/usb/mixer_audient.c
> +++ b/sound/usb/mixer_audient.c

[ ... ]

> @@ -533,6 +535,20 @@ static int snd_audient_add_ctrl(struct usb_mixer_int=
erface *mixer,
>  		return -EINVAL;
>  	}
> =20
> +	if (ctype->flags & SND_AUDIENT_CTYPE_FLAGS_INIT_HW) {
> +		int i;
> +
> +		for (i =3D 0; i < ctrl->hwchannels; i++) {
> +			int ret =3D snd_audient_raw_set_one(mixer, ctype,
> +							  ctrl->val_offs + i,
> +							  ctype->init);
> +			if (ret < 0)
> +				usb_audio_warn(mixer->chip,
> +					       "%s: cannot set channel %d (%d)\n",
> +					       ctrl->name, i, ret);
> +		}
> +	}
> +
>  	elem =3D kzalloc_obj(*elem);
>  	if (!elem)
>  		return -ENOMEM;

[Severity: Medium]
Should controls with SND_AUDIENT_CTYPE_FLAGS_INIT_HW also be restored on
resume?

When USB bus power is lost or the port resets during suspend/resume,
usb_audio_driver.reset_resume invokes usb_audio_resume() ->
snd_usb_mixer_resume() instead of re-probing.

Because elem->head.resume, mixer->private_resume, and
snd_usb_mixer_resume_quirk() are unset for Audient controls, flagged
controls revert to their power-on defaults and stay uninitialized.

Setting elem->head.resume (or mixer->private_resume) would re-initialize
or restore them across reset-resume.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206164605.3509=
988-1-mrwillporter@gmail.com?part=3D12
