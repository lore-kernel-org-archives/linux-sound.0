Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796718520;
	b=Oy/Qs/1Ge3lLPNa7vo/jWmj4emybv/mMjUWjZxSD905r0HduQ6IYai+suUl0zGr2MszH
	 /yPy1n8ymLtXI16wO2OHB/2Aw5SZFrByaLE9rUQuxv/rubuE0Qfj5Ot5HCQ9TPkUZkLOA
	 NjqMhpd6k1+4q9fo+soI1aSdt4BBNuvc+/O8tY+/O0u5s8Z761IBjUQLeaqR/E+uL8kBG
	 pJH2XklWIom3CeRS+7WCOzYgWYFW/pMPI3m+5rsGEdprpK+oOkjVt1Ye6Bs1JWBsdm5gB
	 r2QIzl7Se31uvwAhKavwVNqdlMv+bZVoiPdqrPucPeLPpWyDlZ475u9XUK3HBaYwTzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718520;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=h6VEs1bw+0Sc9EPbccp6Llf2tSn4viwLAl1SmeCY3ow=;
	b=ifvizZwZXm+MTNypcEhh2oU4BOCQBT+3pLbxDbtNpkGgSAR6pw6rMbXjHm+E+tFfpNwi
	 ihg+PrKmSZ4l9LhEV2fpSK8Cg4301uhB6SNaY8JoF5m6VP1AyIuLIUc3oU0ufKfy77KfG
	 vrIzUTkB31kWl9mRsvrj0dRHxd4Q1+ix8utNV7sjXj2ZUf7yE1u9HNGOXcbGWIrFcsnd5
	 gkJNXd3kcG5Zh8aukaNaclS+SwsxkLQKZRb2fT4qikfGUW1WB3d1q2k6S5tYruHe1B9hq
	 7W5w8Q98TWWMIU51pNBzDDxV5/kg3GsyIC9owCuelhAb5Botc4Pu0ETgf5zpGj/SCRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="U9c9Yq/P";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD2CD606A32F
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 08:28:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U9c9Yq/P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56F841F00936;
	Tue,  8 Dec 2026 08:28:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796718520;
	bh=h6VEs1bw+0Sc9EPbccp6Llf2tSn4viwLAl1SmeCY3ow=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=U9c9Yq/PMmkjSOhWO2SzdAxTv1JJudErjnHqBkm2nI167kEMpZFTvygpV/MWlMKue
	 1pF9uD23etIu8sH+FLtp754hW78UoYSl2CMR4MkspnKwcmQKo5r3GhJ8y1QTzY34Z+
	 EamrufndniC2Cq2jt8ioJ9tPQ2/NFKXaI6xsm3pzqsN7mEfvf/fDR7rwQLOvFuprKi
	 0A/LRhWK/wTXlXBv/ToJW06prHMwfmNS/cIcLNGrEjTUS0ryegUuGAkdRbJjjTU2zd
	 WYS2uhL4Fjcqqa6jf0POj+0Le6SaGmz/ZLPfIi4WLhlWGnfww3d1di3OpFtA383pZ0
	 xiFiagMi70McA==
Message-ID: <sashiko-outbox-255980@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 06/10] ALSA: pcm: oss: Change runtime->access
 properly on mmapping
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takashi Iwai" <tiwai@suse.de>, linux-sound@vger.kernel.org
In-Reply-To: <20261208080939.2483722-7-tiwai@suse.de>
References: <20261208080939.2483722-1-tiwai@suse.de>
 <20261208080939.2483722-7-tiwai@suse.de>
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
Date: Tue, 08 Dec 2026 08:28:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ALSA: pcm: oss: inverted params/plugin_first check in
  snd_pcm_oss_mmap()
--

commit c9c93019779db66db58aa9ffb0f26bc47eb370a6
Author: Takashi Iwai <tiwai@suse.de>

ALSA: pcm: oss: Change runtime->access properly on mmapping

This commit passes an explicit in_mmap flag to
snd_pcm_oss_change_params_locked() and reconfigures parameters through it in
snd_pcm_oss_mmap() instead of overwriting runtime->access directly.

> diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
> index f03f408e5e424..77c3e25c27c55 100644
> --- a/sound/core/oss/pcm_oss.c
> +++ b/sound/core/oss/pcm_oss.c

[ ... ]

> @@ -2961,25 +2962,28 @@ static int snd_pcm_oss_mmap(struct file *file, st=
ruct vm_area_struct *area)
>  		goto unlock;
>  	}
> =20
> -	if (runtime->oss.params) {
> -		err =3D snd_pcm_oss_change_params_locked(substream);
> -		if (err < 0)
> -			goto unlock;
> -	}
>  #ifdef CONFIG_SND_PCM_OSS_PLUGINS
> -	if (runtime->oss.plugin_first !=3D NULL) {
> +	if (runtime->oss.params && runtime->oss.plugin_first !=3D NULL) {
>  		err =3D -EIO;
>  		goto unlock;
>  	}
>  #endif
> =20
> +	/* re-setup params: access is changed to MMAP */
> +	runtime->oss.params =3D 1;
> +	err =3D snd_pcm_oss_change_params_locked(substream, true);
> +	if (err < 0)
> +		goto unlock;

[Severity: High]
Is the runtime->oss.params check inverted here?

runtime->oss.params is a dirty flag that snd_pcm_oss_change_params_locked()
clears to 0 once parameters and plugins are applied.  When an application
configures non-native parameters and then calls mmap(), runtime->oss.params
is 0 while runtime->oss.plugin_first is non-NULL, so this check skips -EIO.

Execution then calls snd_pcm_oss_change_params_locked(substream, true), whi=
ch
forces direct =3D 1, silently substitutes hardware-native format, channels,=
 and
rate, and overwrites runtime->oss.{format,channels,rate}, letting mmap()
succeed with altered stream parameters.

Conversely, this check only fires when runtime->oss.params is 1 with a stale
plugin chain from an earlier setup, which can spuriously reject pending
hardware-native parameters with -EIO.

Simply negating runtime->oss.params still misses incompatible parameters wh=
en
runtime->oss.params is 1 on entry (for example after SNDCTL_DSP_SETFRAGMENT=
),
as direct =3D 1 silently coerces them; resolving pending parameters with
in_mmap =3D false before testing plugin_first avoids both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208080939.2483=
722-1-tiwai@suse.de?part=3D6
