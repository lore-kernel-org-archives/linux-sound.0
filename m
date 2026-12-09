Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796791473;
	b=p9coSBiiYpUZ0ZdZscJoAQBhx+PB6MjrL87f3xbJHVzZRfdOG6uymxEnT5uWacGVDfmp
	 9TNeDjqv1cR/a0VYf9wA01g+XvO1w3swywPxlWSN3y1T6QhHKXZm8rJYJkpyRwzPfQ0ER
	 O7J7DenNRmGSgrWOPIKFB5W5N9yRneughcXTazKJzYqnEJ8Jo2uokippQ0/hh4clyYiJ8
	 Zcs7Y4HW90r7yrHfGrOHyNT7DXqrmrIp6feeKLbBi4RQ09kNd+Y8vGJ9JzzEZhr9FcElB
	 VjVPhJrX98aOhp3qpHdsYLXwhB1H2WCVMtiw6LUD1LcFyBCZvcSCOHNXyNmI3IOJUsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791473;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NBT4ABoXAifAeePBG+SvRY1fSvpfjtFuiV435ULT+Rk=;
	b=5OsMMEH3bJs3YbeyVc7cqm12QFMnWYWCdlqdb+CbfesGF8WvmtpEn14ZzQTevnxZKH1P
	 XP8OMv7tVrCLmGhR5O7h2atLifh3NMeCg5EjO9i8R5PuSZkPSh3v2CDPAEHht5asL5i9T
	 HesJ82Jcgv6FWQk+RN31nqTZdyGYbN8Wx8L+/90v8QvVVLI+FMQFNbBJDuIr7qqLG9vHe
	 oIb3meMvZivkucWLZjMRsJ5OpdQPaACE7FYMz4lIlwX/eX2ATONVwq3a6smp1fDrZLaH7
	 T8gtcC4hna7+p+V40svxbIdBCBDLBUa+dldpkCg5qcZXwGq3SvPUd7ICxIgyHUor2+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NgjovyFz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EA31606A320
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 04:44:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NgjovyFz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 869B51F00A04;
	Wed,  9 Dec 2026 04:44:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796791472;
	bh=NBT4ABoXAifAeePBG+SvRY1fSvpfjtFuiV435ULT+Rk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NgjovyFzw/AikQ0gNAhGQQTMHB9vhwZA/7YZqF9kAZWwVFRPw96SA0wJHoz387/bD
	 7KE4c+45seHqvVTFdYEWZFaXtorptOapdkYanEVltIJkosmXhVjUL6o6ozcgn0JgZw
	 JQzWiQ+R+2DbZeGSPM50c3ZhHKntm2kICA4RQA4Jc+csF2vLZ2TPsoqo3Trw5pzl4b
	 PKSwzhhJpPKB6GsgiXi92sHxuqMXiTTX6SkqE24YqWI1NW2MxQjr5lrimpeXSYTUf+
	 0FJuhg4o0uthuGQwYu4YkTwPVEk3GLUiBpXv6XLw8V28GbrTAgymMH1sFRDsUvPZ8h
	 huhWHYwDxCxHg==
Message-ID: <sashiko-outbox-258046@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 1/3] ALSA: usb-audio: report mixer resolution in
 procfs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cryolitia PukNgae" <cryolitia.pukngae@linux.dev>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261209-sound-rfc-v1-1-da82e842da35@linux.dev>
References: <20261209-sound-rfc-v1-0-da82e842da35@linux.dev>
 <20261209-sound-rfc-v1-1-da82e842da35@linux.dev>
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
Date: Wed, 09 Dec 2026 04:44:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ALSA: usb-audio: unlocked read of cval->res in
  snd_usb_mixer_dump_cval()
--

commit fbea00787eaa0d337b21d98c8076136d06994dd6
Author: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>

ALSA: usb-audio: report mixer resolution in procfs

This commit adds cval->res to the Volume line printed by
snd_usb_mixer_dump_cval() in the usbmixer procfs file.

> diff --git a/sound/usb/mixer.c b/sound/usb/mixer.c
> index bc1bdd5c43f5d..5cb16cf150bf2 100644
> --- a/sound/usb/mixer.c
> +++ b/sound/usb/mixer.c
> @@ -3731,8 +3731,10 @@ static void snd_usb_mixer_dump_cval(struct snd_inf=
o_buffer *buffer,
>  			    "channels=3D%i, type=3D\"%s\"\n", cval->head.id,
>  			    cval->control, cval->cmask, cval->channels,
>  			    val_types[cval->val_type]);
> -	snd_iprintf(buffer, "    Volume: min=3D%i, max=3D%i, dBmin=3D%i, dBmax=
=3D%i\n",
> -			    cval->min, cval->max, cval->dBmin, cval->dBmax);
> +	snd_iprintf(buffer,
> +		    "    Volume: min=3D%i, max=3D%i, dBmin=3D%i, dBmax=3D%i, res=3D%i\=
n",
> +			    cval->min, cval->max, cval->dBmin, cval->dBmax,
> +			    cval->res);
>  }

[Severity: Low]
Can this read of cval->res race with concurrent updates under
cval->head.mixer->lock?

snd_usb_mixer_proc_read() calls snd_usb_mixer_dump_cval() without holding
mixer->lock.  On lazily initialized controls (such as those from
snd_create_std_mono_ctl_offset()), a concurrent control info ioctl updates
cval->res across blocking USB transfers:

CPU0                              CPU1
                                  mixer_ctl_feature_info()
                                    guard(mutex)(&mixer->lock)
                                    get_min_max_with_quirks()
                                      get_ctl_range_v1()
                                        cval->res /=3D 2;
snd_usb_mixer_proc_read()
  snd_usb_mixer_dump_cval()
    snd_iprintf(..., cval->res)   <-- data race

This causes a data race on cval->res and can print transient mid-probe
resolution values or inconsistent min/max/dB/res tuples in procfs output.
Acquiring cval->head.mixer->lock in snd_usb_mixer_dump_cval() would
serialize the dump against concurrent updates.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-sound-rfc-=
v1-0-da82e842da35@linux.dev?part=3D1
