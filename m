Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839887;
	b=tnoNOXrTpyeBUTb0ucPypbfYvYO8ZNq0RTtyFMs97hag3DwaUcWoV9L3lEU4f+zLLKHb
	 5iETcVThrTthKsrQwZ3M5jHV5ub6g8l4vPQ1HvXnhJ7oqERsXJu3miVwvduxEtdnndVVW
	 /EocqlbIM682vNlTjLdIle4eLmcttCqoP+AJlvz+Mi2K7KOiEFjg9o9tLHvCIPNhLuFnC
	 /Tr7Odu6jOpIcYuKofpW64Zuhlp6E8i7n3iHLDDjWd0IC8iaVgFlttVCEqaITf8v9V0CX
	 EcFjJHzIuFJ1FWQUo2tCj1vxOlcF3exbik8wPLnkCaudkJpvkaN9SwriEzWfsb6VHJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839887;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ez6Vm1NklnY2ol/az+2ueWUfnPffcAfOwy3G5W7982c=;
	b=MFVntCkSKMY7lzEPL34YuxCfPtWQwT/b/FS5JymPDBgc/55ffym/nCFgJ1QyPfsDtFKD
	 j8L3XGp+jEkbhRH0GX1RG5UT3d3RE6GyJ5rfWqDgu5A2C4WZGroc9jYK21reSY4pq0SVZ
	 eNAqco29YU+1m7BIMZDqda10mCoWmuKcLGMOuChnAvBNHkxCk301MSFu8L963wU9ruugy
	 CbsCiLTudHnqgpBlik8xtAGc0NJQ6Y+1Kk5ibENoWRII4pLhmzJRR3Z5L7TDwKm1woJ8Y
	 JW6nw9q3xORBe/ZepoJXtvatCKFQVr7aGjd8IwqHiGB4NjRLPrJxkOCvgy9RLVYP/3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ActmW2Z+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61010606A32D;
	Wed,  9 Dec 2026 18:11:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ActmW2Z+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE1751F00A07;
	Wed,  9 Dec 2026 18:11:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796839887;
	bh=ez6Vm1NklnY2ol/az+2ueWUfnPffcAfOwy3G5W7982c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ActmW2Z+SZTs5txboKEYAlcRkyeiUyBNjfCLVkRqyXN7LuNFneMDtH98X0/XHQ62j
	 aV8B86uJyG+qmJ0vfvvN3N/ZiRDePAfdfB+59W7r3hTbf9xx+22UnsTCmb1Jj1X9yq
	 ZK6t7S7xUiiU1KITxEZnsPaS9F1mCRGPt6jn0dpRBnmYteteiFFifOZtj4q2e8DwHy
	 6uL4mZQR0OFLCET8LJjIjrLQ0+0Tpb3Amj3Ve5D6Uuh/zbCv34r7qyDeyEnr47XiYz
	 84MoDJ8XvY2gNHtIshw9wJH9END2fKoh0zdIWXudBpfqECMXSJeTi1fSmgRus2AfZC
	 2HlJaO9oEYyXA==
Message-ID: <sashiko-outbox-259332@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 5/8] ALSA: usb: babyfacepro: add S3 suspend/resume
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SXNtYcOvbCBCYWhsb3Vs?= <ismail@ismailbahloul.com>, linux-sound@vger.kernel.org
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261209172901.61994-6-ismail@ismailbahloul.com>
References: <20261209172901.61994-1-ismail@ismailbahloul.com>
 <20261209172901.61994-6-ismail@ismailbahloul.com>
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
Date: Wed, 09 Dec 2026 18:11:26 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ALSA: usb: babyfacepro: babyface_restore_state() wipes stereo
  width on resume
- [Medium] ALSA: usb: babyfacepro: bf_apply_masters() ignores DIM on
  resume
--

commit 468ca2e648fa8e18f67cc0a2d327b6f3bf0b8ad4
Author: Isma=C3=AFl Bahloul <ismail@ismailbahloul.com>

ALSA: usb: babyfacepro: add S3 suspend/resume

This commit adds S3 suspend, resume, and reset_resume callbacks to the
Babyface Pro driver, killing active stream URBs on suspend and re-running
cold init plus cached mixer state restoration on resume.

> diff --git a/sound/usb/babyfacepro/babyfacepro.c b/sound/usb/babyfacepro/=
babyfacepro.c
> index a7c33ebb4e71b..ccc8b6d53ce0d 100644
> --- a/sound/usb/babyfacepro/babyfacepro.c
> +++ b/sound/usb/babyfacepro/babyfacepro.c

[ ... ]

> +/* The register state of a resumed device.  Caller holds chip->mutex. */
> +static int bf_resume_locked(struct snd_usb_babyface *chip)
> +{
> +	int err;
> +
> +	err =3D usb_set_interface(chip->dev, BF_IFACE, chip->alt);
> +	if (err < 0)
> +		return err;
> +	err =3D bf_cold_init(chip);
> +	if (err < 0)
> +		return err;
> +	err =3D babyface_restore_state(chip);

[Severity: Medium]
Does babyface_restore_state() wipe out stereo width settings on resume?

For each output pair, babyface_restore_state() programs all four stereo
cells via bf_xpoint_write() using chip->xwidth[src], then calls
bf_crosspoint_clear_cross().  That zeroes all 20 cross-channel registers
per pair (120 redundant USB writes) while leaving chip->xwidth[src] intact.

A stereo source at width -100 relies solely on those cross-channel terms
and is silenced after resume, and re-writing the same width through
bf_xwidth_put() is a no-op because the cache still matches.

Since bf_xpoint_write() already writes zero to the cross-channel registers
at width 100, dropping bf_crosspoint_clear_cross() from
babyface_restore_state() avoids both the state corruption and the redundant
transfers.

> +	if (err < 0)
> +		return err;
> +	return bf_state_apply_flags(chip);
> +}

[Severity: Medium]
Does this leave the Phones output un-dimmed during resume when chip->dim is
set?

babyface_restore_state() calls bf_apply_masters() before restoring the
crosspoints, and unlike bf_master_put() and bf_mute_put(),
bf_apply_masters() only checks chip->muted[out] instead of computing the
wire values with bf_out_reg8() and bf_out_reg16() for out =3D=3D 1 && chip-=
>dim.

Once the Phones crosspoints are restored, live input monitoring runs 20 dB
louder across hundreds of USB writes until bf_state_apply_flags() calls
bf_dim_apply().  If an intermediate USB write fails, babyface_resume()
still moves the card to SNDRV_CTL_POWER_D0 with Phones un-dimmed.

Computing the wire values with bf_out_reg8() and bf_out_reg16() in
bf_apply_masters() keeps Phones dimmed throughout resume.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209172901.6199=
4-1-ismail@ismailbahloul.com?part=3D5
