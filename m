Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797519897;
	b=CJHQcb+hgiIE+t9xAopKFNIwulIc/B0TyJ80iBvUzQoJq/KsaJ8RoJnnCALAVzceYfnx
	 sCym/uO0SdNcSjVFsx1oUDqGNdewmcU3Iywdvuui5WkMwwxZsu8gKYWjSRpvxBpI+vKkN
	 GJrE4OWcScx1dFZ2/C5/zKTePhhyVLYx+QRN1h2EObtDRF9AjZw0fQPyfD2hcaU8OXP3x
	 20GmRsjT593QCUJ/VJXoGAw4IdjdOoUTC9EqgcFedkpwo3FrlnIwse+acVTIrfpRM8gpz
	 RAbPCft4IsiBPpx9UFHcIBhsgUP+1DSQbE/HDTIonHAhir/ECJy/K2QpoYURCcUWnTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=mQCiijbo0eQBHz++aJvJKFTp0qfQjc7dl/lKA2v1++Q=;
	b=Sza80AtFQel2EirHp3WN4Ue4Q+smO96C0X23dW+TGQ6FlpVOg4zlioAW8ABDju5TCSKF
	 iS9XqRGvNQfzzH3aa2gOM7UVbEb1fPuqBqnJTZu2LICVIAs/DwiboB31YC2PePflkWHfv
	 uoZ9HWuTPZQmFWGouymgye4KZg9jVzUTbqm/wJwb/bwGe2xHLEt7cGvsZ99P/8B7OGkaP
	 uZ5r9oeHAGBGOSBrZv0ElPLfyDRiAwhvZL5ysr1OhMdEHt0VyQUkkP5abduhvOixCTOUn
	 Qkel5bro8+csQiRWkUXW1PEa3J2xoaHDobJIte8twUpfs6VO3syisVIc+91hnAJ6FPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=04nxGNzg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BE58606A31D
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 15:04:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BE58606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=04nxGNzg
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c516a574bffso160508366b.3
        for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 07:04:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797519895; cv=none;
        d=google.com; s=arc-20260327;
        b=Z+Hilk/UM6YR4b1PEknyDiZS9KS3q8dzwmlVAlTadnWmFn5ZNGP/jUcwbz0rB9Vp8A
         QyxcYxGH6PortKFxgcUf2sZdZ5ChJAZYDNz+53ID0vhwSWonY18hXatmJ0CHc/XOiaMr
         7jnzAQ/dw4hpMhrUVmnFKJPfiaIMyDZDEVnmUCdsDEfE6cMJgTLXmyO6d96lAUnLt+86
         jtP+wvr0nmCtzp2U5v/QnMp5vwckkJL+A23X3sgqQOitGV4yGAZxVcLvOB0id7FC5Mkd
         pRqePxknWmCd4RB87wXAPCp9p2sbD7ajkFLqUv/N+LndquHx3saNZbOgjd9+u6O49/xq
         JdRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=mQCiijbo0eQBHz++aJvJKFTp0qfQjc7dl/lKA2v1++Q=;
        fh=x98TD0WH4ZP+lx7/md+0bafUm7Dk9on/0Uz5W2Um4qw=;
        b=Z4b0WRfjdEUWHecRokGZkBzWglWEut3rVjEJRSfz100ZR+B2ByhktVNYT4h8FsibFq
         CcR6r0/nwCOgazhMKQGaVEv+nNt2wvX3uuEfJJemTGHO9x7sxiKH4RnegI1LmX9nvhxj
         AVhZZ79G64ruBUDneboz4p5LjZbl1mPFzAVgY5oMr3CwaG9wu94RlbGPqWJ8Vu6ZU7O9
         1ai+uUQ7CuZVm7RzSHDX4L/k54K3Uzlr+WiBAzzpkQcQ7vUJ+W5zpyTBrKFNqoBRYkEV
         kvxD8FVTfeGJLOPSIJQvXpPb/bfZSljlGB1Dvb76BGFFLb/vUoOLi2RUqk0MD1iyHXOu
         nMGw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797519895; x=1798124695; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mQCiijbo0eQBHz++aJvJKFTp0qfQjc7dl/lKA2v1++Q=;
        b=04nxGNzgMghjVO6SBfJYglPhYqRhHjJp+5UNrVuC/BLnPAnq6R6yEXY41WN5uXf4e5
         GXZiqxgbS8HjOoti7VR/KebheyX77NtlSKP179NaLeAJ/OJqMnMRFytsOTCc15YHw0yE
         KmRtUpo6ASZrbnnr2a2vGpjl8xfiqHc7gvwPvTuWmmpJTJur2AoMaK5udW3O/m8AcgF/
         y9V5JLBChfHiMIFv1fMetDFaan9gJfHl3jSgbGX3o7/unEEziVC67oghn3Moq9Ag2G08
         hbZ0EOCBEUwZmDK8ImZFROFl8iU4eqyw7JUmaUyV6GVoivdAnxLoxIvnWjHWAhKlBkjM
         RyBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797519895; x=1798124695;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mQCiijbo0eQBHz++aJvJKFTp0qfQjc7dl/lKA2v1++Q=;
        b=I5Lnaz4Zj6p7UW9i0VVWltS+LP2wBrvqKH/2rArH+gK4Bp4kz/MvLAp9lvq9TPVu9P
         A6Ef1oDu6i2mrM3FW92KwKW60tQaIM4S/ZDa88ty1oWbJ0JNhJzaKe0XE/lT9LqpcBwh
         gDlCgEIHiAQIX57HpUZaO6vB6/lrAKm+24c4F7O7UI8czXQSCWU3acaA7YanlCOQ+P1H
         NU18Fyl5SQc6xHB0BbOBXQAhILpt+KA0sbP2TPpblrLcRkDMe1qTtsFE+z3ggb6IEpLN
         HMsXZ/AMLAESeVsg1XaVYhOSsaW4GB2Al804LSGVBlGohZDbN+Zt1QXj8DPN8l9b+SsT
         ELiA==
X-Forwarded-Encrypted: i=1; AL+hErGG6LOgsc0Tv1WT78tvQ1o1OYI64Xh+p7/YQJxQqFPpYLbVt0It8ryHIitzIjVJKJg+CxTa11k0OCCukQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uH+Zxjfbked0tu51B3lR6m2vIk5t2MmbVVSwwQ9gXkxpj/PDKnr
	mrodlcA9mAvAfZlTdKhM+o3rsie8e8JxfpQBYfuFuLjAJtj1yibTmyCwAM2ddiAJPxDFk6RHIsC
	3TFHnOyIyADAzH5ai5DoABqGvEEDRWx8fZRCW99Q=
X-Gm-Gg: AZFdTZdflhycdHPPMdUKZ8P5RH+fpdUpTY4NxHDsve9FZ8oi8AVwkMZ+RlyRQEa3yMc
	UG8JYYOww54qF9f4mJrxlyL4Q+dHY3hrazeQQVvVmQ8SK232ozzfev0hGM8iU8t2Z92bu8O7kHC
	YYVG+jBStaij8dvIZADdcNiE3d61pZ9T7vIK2od75vur320mpQMVKC0jELtUTf3xm++KBThais4
	Zof/04h1gLUAgUPvHJLu+dvxbnuCw+SoEUhqskMKX2WuiKTEjRcFdQj7RKCdquYpBpJeNk2q70i
	4ixarnXZpIPvpnFGvOK+P2DOUsFu4zg/cC2XQ+U5xGnEm6Kz2mjAe6KwRDp6xeWHtxW4co8l73t
	uKqIPE57+Jc5/fuyL+74TvQNcuWTzv8DASvEQL97hVs/aeTudUu5CNwM8CQ==
X-Received: by 2002:a17:907:94c3:b0:c55:93b8:9de5 with SMTP id
 a640c23a62f3a-c56a3279777mr147838766b.1.1797519895311; Thu, 17 Dec 2026
 07:04:55 -0800 (PST)
Received: from 351440826816 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 09:04:54 -0600
From: German Pacenza <germanp1982@gmail.com>
In-Reply-To: <20261217-sound-autosuspend-fix-v1-1-b1ff6cbdc36e@kernel.org>
References: <20261217-sound-autosuspend-fix-v1-1-b1ff6cbdc36e@kernel.org>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 09:04:54 -0600
X-Gm-Features: Aa3M54ojIbLSCUWpo62j1Qr8Q3w0O1pXGctgvLW-lC5CiJAYeM2WemOzMLd2drw
Message-ID: <CAMkDn1nu7V5oib=vb8yV5hsXdLRZF3QTtME878m3YcOogyRaNw@mail.gmail.com>
Subject: Re: [PATCH] ALSA: hda: ensure PM runtime autosuspend is enabled on rebind
To: Joshua Crofts <crofts@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, Joshua Crofts <joshua.crofts1@gmail.com>
Cc: linux-pm@vger.kernel.org, linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Joshua Crofts <crofts@kernel.org> writes:

> Since commit d1706f9da9f4 ("PM: runtime: call
> pm_runtime_dont_use_autosuspend() on reinit()"), driver core disables
> autosuspend on driver exit (unbind or probe failure).
>
> For HD-audio codecs, autosuspend is configured by the controller via
> snd_hda_codec_set_power_save(), not in the codec driver's probe() callback.
> When a codec driver is independently unbound and rebound (for example via
> sysfs reconfig), snd_hda_codec_cleanup_for_unbind() calls
> pm_runtime_disable() so pm_runtime_reinit() clears use_autosuspend, and
> snd_hda_codec_register() later re-enables runtime PM without re-enabling
> autosuspend.
>
> As a result, pm_runtime_put_autosuspend() suspends the codec immediately
> on every PCM close instead of waiting for the configured autosuspend
> delay, causing repeated resume delays during PCM probing (e.g. ~10 s
> PipeWire/WirePlumber startup delays).
>
> Track whether autosuspend was enabled via snd_hda_codec_set_power_save()
> and restore pm_runtime_use_autosuspend() in snd_had_codec_register().
>
> Fixes: d1706f9da9f4 ("PM: runtime: call pm_runtime_dont_use_autosuspend() on reinit()")
> Reported-by: German Pacenza <germanp1982@gmail.com>
> Closes: https://lore.kernel.org/all/CAMkDn1mSpwRn8Aggg-rbDh+Ck8YC72g8LvkuMF5738nJBHurGA@mail.gmail.com/
> Signed-off-by: Joshua Crofts <crofts@kernel.org>
> ---
>  include/sound/hda_codec.h | 1 +
>  sound/hda/common/codec.c  | 6 ++++++
>  2 files changed, 7 insertions(+)
>
> diff --git a/include/sound/hda_codec.h b/include/sound/hda_codec.h
> index c7f29ad64e02..1a609683950c 100644
> --- a/include/sound/hda_codec.h
> +++ b/include/sound/hda_codec.h
> @@ -253,6 +253,7 @@ struct hda_codec {
>  	unsigned int dump_coef:1; /* dump processing coefs in codec proc file */
>  	unsigned int power_save_node:1; /* advanced PM for each widget */
>  	unsigned int auto_runtime_pm:1; /* enable automatic codec runtime pm */
> +	unsigned int use_autosuspend:1; /* restore autosuspend on rebind */
>  	unsigned int force_pin_prefix:1; /* Add location prefix */
>  	unsigned int link_down_at_suspend:1; /* link down at runtime suspend */
>  	unsigned int relaxed_resume:1;	/* don't resume forcibly for jack */
> diff --git a/sound/hda/common/codec.c b/sound/hda/common/codec.c
> index e367cc1c6e78..296e923fa34f 100644
> --- a/sound/hda/common/codec.c
> +++ b/sound/hda/common/codec.c
> @@ -818,6 +818,10 @@ void snd_hda_codec_register(struct hda_codec *codec)
>  		return;
>  	if (device_is_registered(hda_codec_dev(codec))) {
>  		snd_hda_codec_display_power(codec, true);
> +
> +		if (codec->use_autosuspend)
> +			pm_runtime_use_autosuspend(hda_codec_dev(codec));
> +
>  		pm_runtime_enable(hda_codec_dev(codec));
>  		/* it was powered up in snd_hda_codec_new(), now all done */
>  		snd_hda_power_down(codec);
> @@ -3447,12 +3451,14 @@ void snd_hda_codec_set_power_save(struct hda_codec *codec, int delay)
>  		delay = 3000;
>
>  	if (delay > 0) {
> +		codec->use_autosuspend = 1;
>  		pm_runtime_set_autosuspend_delay(dev, delay);
>  		pm_runtime_use_autosuspend(dev);
>  		pm_runtime_allow(dev);
>  		if (!pm_runtime_suspended(dev))
>  			pm_runtime_mark_last_busy(dev);
>  	} else {
> +		codec->use_autosuspend = 0;
>  		pm_runtime_dont_use_autosuspend(dev);
>  		pm_runtime_forbid(dev);
>  	}
>
> ---
> base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
> change-id: 20261217-sound-autosuspend-fix-012ddcbf7381
>
> Best regards,
> --
> Joshua Crofts <crofts@kernel.org>
>
Applied this patch and fixed the issue.

Tested-by: German Pacenza <germanp1982@gmail.com>

-- 
German Pacenza
