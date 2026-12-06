Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577795;
	b=HGrj1s2YW/ZPjc8fDsJZkHullj+cR9r1Y/lzwGEElXI2dlh3NnRUU4Au5EEr6ipNVfrP
	 7xOAoQH0qyS5m/PDfl9WZ4KztU8BnhMCSerJKnrUdq0ZGrdgi4Y3aZEPTkJaWbG4DNshB
	 ylxglRXGORQhRk7Ccsvd4W3saHL7VmaoK8/XAHT/YNq+B4SFvxfgQ5JQDxkMOnoy/EaI7
	 q+HZgIz1eVcJT6mvDrLCmFN0diz+qEnbwEiinpwBS06S3HKi1i3swBRtVfqi1+y2k8NG/
	 RJ1scATY/7fVzPKwHoF17YEIog/E4XcUVTStalMWtJWHElgxXHmQGrweKS76X2us8Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577795;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=54543w10qPqCE0BnuShGjPeddL1PeilA0isV6yCX2ok=;
	b=PtQgDnAgzMI/HNAdHSic7ISrLi+PxrSKXS7Ea6q2V0tRiRXk/a+G8biYYxCyZosfUnCW
	 5oqNB7Sy7eMCXtn/Yd08AD3LhRKHSc+dLMlI6zE71/LBPV081W2tM5ZfhDWREo5gbegM1
	 mRBeazNa+t8ha/DHz3lRNej88yFbN7Ucx2oRJ0pl+zOSQ9kdLPbs3KidmFMUCrjUXDSHi
	 dK9MFczVC9om0On1zZUYF2Wc53lueNmEjBsd35d4zDvoRlpfyA9OxOs9i3t4zDSi4Hs+H
	 xvOc9HVPw9OiLa3QiVZtvlc16LSVGmwvO5bz2tvYErz6aSV3Ps2675DbWAO4x/0/G2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KChVy6my;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CA01606A321
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 17:23:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KChVy6my
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0712D1F0092B;
	Sun,  6 Dec 2026 17:23:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796577795;
	bh=54543w10qPqCE0BnuShGjPeddL1PeilA0isV6yCX2ok=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KChVy6myMNJJ3DkykPS7A0bDwDBUQqAETq0TfJOrMZiaA0zGlOFaaSKpbiwJd0wiM
	 RUVqUTQK4hW6RFBRWG8V9IkZXzhf6KAuoi3CfgsasUQ0ZJiuQSBXxv7JYiFoKmjeIl
	 n9VqPVdlv3SuUYhExAeo3dLWiOnSF8m53ZW2iisvob1nObKDT8mu4RhY1k42ZlxG/P
	 XyAp1etsp5xHPME0r9bHINV4fUw7MIREPXRICcpv72hfnXRbacGpENGXpGYqF2dwy6
	 6K431Upfb7fJAgtw+OcWnpjMpge1QO2mvkTgqx2tvC3W6IjzBXmOfN3rJ8SvQmiOEd
	 Gln2dpLZzDcpw==
Message-ID: <sashiko-outbox-252631@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 15/21] ALSA: mixer_audient: Create matrix
 programmatically
Reply-To: sashiko-reviews@lists.linux.dev
To: "Will Porter" <mrwillporter@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261206164605.3509988-16-mrwillporter@gmail.com>
References: <20261206164605.3509988-1-mrwillporter@gmail.com>
 <20261206164605.3509988-16-mrwillporter@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 17:23:14 +0000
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
- [Medium] ALSA: mixer_audient: missing resume handler for cached mixer
  controls
--

commit c969cf87cf6d0c9790a172704bba7bad7acb1790
Author: Christian Ruppert <arc@gmx.li>

ALSA: mixer_audient: Create matrix programmatically

This commit moves the Audient EVO4 mixer matrix controls out of the static
controls table and creates them in a loop in snd_audient_controls_create()
using per-device matrix names and channel counts.

> diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
> index 6c625b4734c47..56a9b9c04b369 100644
> --- a/sound/usb/mixer_audient.c
> +++ b/sound/usb/mixer_audient.c

[ ... ]

> @@ -659,5 +633,22 @@ int snd_audient_controls_create(struct usb_mixer_int=
erface *mixer)
>  			return ret;
>  	}
> =20
> +	if (info->matrix_names) {
> +		for (i =3D 0; info->matrix_names[i]; i++) {
> +			const struct snd_audient_ctrl c =3D {
> +				.name =3D info->matrix_names[i],
> +				.type =3D SND_AUDIENT_TYPE_MIXER,
> +				.channels =3D info->matrix_channels,
> +				.hwchannels =3D info->matrix_channels,
> +				.val_offs =3D i * info->matrix_channels,
> +			};
> +
> +			const int ret =3D snd_audient_add_ctrl(mixer, &c);
> +
> +			if (ret < 0)
> +				return ret;
> +		}
> +	}
> +
>  	return 0;
>  }

[Severity: Medium]
Can cached controls created here become out of sync with the hardware after
USB suspend/resume or reset-resume?

SND_AUDIENT_TYPE_MIXER enables SND_AUDIENT_CTYPE_FLAGS_CACHE, but
snd_audient_add_ctrl() registers each element with snd_usb_mixer_add_contro=
l()
without setting elem->head.resume (and neither mixer->private_resume nor
snd_usb_mixer_resume_quirk() handles Audient mixers).

After a USB reset-resume or bus power loss during suspend,
usb_audio_resume() -> snd_usb_mixer_resume() leaves elem->cached and
elem->cache_val holding pre-suspend values while the device resets to its
power-on defaults.

Later reads then return the stale cached values.  Writing back the
pre-suspend value also skips snd_audient_set_cur() in
snd_audient_raw_set_one() because val !=3D value is false, leaving the devi=
ce
at its reset default until a different value is written first.

Setting elem->head.resume in snd_audient_add_ctrl() to restore cached values
(or invalidate elem->cached) would keep the cache and hardware in sync acro=
ss
resume.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206164605.3509=
988-1-mrwillporter@gmail.com?part=3D15
