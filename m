Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798281817;
	b=ByzJHstn+x0TlPxCeEJRO/xNB+hCAGoLIveG1GDhyhKjXTH81tWtXYqxJs7CAg83wHYa
	 O3MiEHgZOkrrOSoqYxiDtn++w32+bz5RQ0z8cNKaxrjRQ25gtPXPSKrI39mmVMHRSme5r
	 izMUEe4iVyx5LL/dbfiYTicWJ/sW9CbEi2f7PRvPMTedp58v6LyBGO1QxL2cqgQo2+pWN
	 DCesBfxBJ1O+cl487c8+fNLYvxdx4TxD9PVBNl4KtrnTMDe0J5i0Cgr761XWSD+HE7tD9
	 TxtiICo9NejUJmpwIF4756BjW9vxq8hkkwTl2IPw2N2Kbu67TZNOmTFOJWNugu2NOQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798281817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:
	 In-Reply-To:References:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=EJ43RB6w3O5umiZd6eByf9kOptVcLPxyT1dggzHwbHQ=;
	b=lkSUxuAjyxHu2h5gLkIhm0IwCGzgZWyhUldblFLZunWrOU5ZhCwoFB/oYGMahAgs5Sc8
	 SYapG613U5XvexYZ/A/dNm4GvJCN/euzY3pEmHQUWVyqXHyKHn9JEmw9/UlpSsWR63J0a
	 OTwKvsIoiNywctR3xMPa4IV/beT+r/bXx24hRRJgk5u94Kv3WrEoMAzzfnXEqgmHUjJRA
	 D9ibEsmPymHpEeEwTcoGIQ1SShYjy+WxcTB1fxg9kpaQ6RjtXxd1Fu3CLuXJswe5Hk/0B
	 7AagqIg6EuaIK+XJHgn52Slwolke8mSM+t7uaqiKxVuMN856VCjjGDvEYr/2JebTsYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qU0CWQ0+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.49
Received: from mail-vs1-f49.google.com (mail-vs1-f49.google.com [209.85.217.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C9D3606A321
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 10:43:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C9D3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qU0CWQ0+
Received: by mail-vs1-f49.google.com with SMTP id ada2fe7eead31-7db7f87b82aso998241137.0
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 02:43:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798281816; cv=none;
        d=google.com; s=arc-20260327;
        b=MfhgaL7soB7oATeBqw69LCiwmtrVzi7JZLRkUy0l2f5LnK2HjIqb4BYDHZfKp9+hhR
         guhu/DxVdrCaKCsxHkk2wq+IKMYMtypkIlM+tiG0kduDrKcG1vQOrFilLNsDlOII44s+
         qMRz8tMQQx5XE1lrs6e7BSvMLBU9ZrGYT8BViPp1BgQNdC23Ir/lcw5kzj1aVCGGmiGx
         FCMAHmOLf16PB1UZfylpTFWmxrUp3wJsikkjwCXsV1hVxxpv+qa4l05ksOycu6mvcfbq
         ShJRtvOCuhIxMVxsSIG47K3TwQzLRLP04nBhSRYMS353s7hNO5MN3JGm8SD0hU6hXMiM
         twOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=EJ43RB6w3O5umiZd6eByf9kOptVcLPxyT1dggzHwbHQ=;
        fh=uEiphtSzkNhzt4Rj+cQQ1i1Po8j2kvJsdT/VmU3Q8YM=;
        b=GhWms68ZxrzbJVrF1nkGxhnsz6q9JsLHNF+1Ulm2Zc6ZmOiLaY3daVOMdkUnEMSrMA
         kmKFH8JxhKIdum79hJd9Rn4rjmVKA3Je+FC8MdFkm1iD862QHiUaZP6kEZacszUvNhzo
         3iQa4NcoM73xRd6U5SKwvUd+R2tS1zpwutmuFrm9fkjnjkBTG76v2iS8L9qWBH0bwIqs
         uzLoOh2VKJOK3jf/Xeeyy0luuY+SscP3QZH8nZbVXm9RH/B5KfFq5Gvvi2DcwzKg+fCp
         S97LDvgiBdVFBtjmKBm2E99vdkVcGtrdBTR7ph80F3p+ak6XD1/shT54jnhCG9TNuN/R
         bPew==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798281816; x=1798886616; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EJ43RB6w3O5umiZd6eByf9kOptVcLPxyT1dggzHwbHQ=;
        b=qU0CWQ0+M2R1htb1cMnzU2TF+4Ma6YD5pJCS6E8yrTsnJoO4VkDpNk+e4a9EBOL4eh
         VSQ195fmDuB9u7KVhMZz7WZ4YQwktiivp8FDM9P+H0DJ8C4t7e24W44kyaNDziSgO5xw
         voKm6N+3hgp38Rfd56hsLCXTitYlLzBN/rHe9dvkYq0AxGxN8PoLaPtQ61cTjLx9+su+
         X5ijMntKqgoPPNPSFd+vb3ixbDxUSRr3k63oiikcbAoJawdCLs2hL7nYTMh1tebRLmo0
         gPIF33zz4k9w2EYh6AkOeyN8qTVWy+OFzuuuIqlRhqYV8ZIQx00DgC1QXjXAGMMrHpVT
         ZyrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798281816; x=1798886616;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EJ43RB6w3O5umiZd6eByf9kOptVcLPxyT1dggzHwbHQ=;
        b=LateQu1BuJMO1kVfBzu2xnUQf52ZKXfNSUqMKaL9VEO8kXWvP4zfLKgq1JLHkcbE5C
         2bWGxrCwrYzt2+bF6aPeXdpTIMVHj8rKIrufRh71FyPSYMa7BmMGZPDyfe9e7RLApVD3
         w89O7Nhf2dfMy6xxsFeytdrg9KfY7DnZFG3JU08m6v1y16pBeUpreOvD+/TOx48PMiDy
         ze1c243NObW6Rjgobg6DExi/23ZJCBKGTWItqo5hHe+IdCILtH3GqoG0uk8hinykaTEL
         0BJJn0LP0ga3345mLn3FS1C4GpFitHWuHdOiZVMEB+T5csA7/51FeVb2gTKgAR8OBwDj
         ouPw==
X-Gm-Message-State: AB4q+uGcuzrw828ldO0btRlZZ4wC1OTwozxX0zjXE9Plxwn8wccfp0W3
	bSljuVqoqjBmZSOyT0rHUZZmdSQYAMYi5NqFTsmTKrWI93PPsO1q/Uu6UEDbR8gw/TDk358K/wM
	fyy3u8pBtzTMmGm/88LwH1Zq2SwxI+E4=
X-Gm-Gg: AZFdTZdDjCXyXUVuVgmDIdP0+PD5ObyLloRFoRIMvir4qlkAVPk/vhJf7FfJyIGLikL
	to5RcCraCucOPXgIz30TV88ZH4f+N0DiAbNKesZ3gl5+mWuRucxKYOZTwKjpWTprQsv+SVNfAbs
	XrD/jhd/2VwC7F5wtz+bMWtDR5rRi3C6bwQYtWFs3j4pQgxDDsOzPgfADisioRPQ7PvPbzca/ZA
	GutS5k/IWHHCWku222uyRKhhkTONYqTWR1ukH3BY2P5+8SINiLfttuoSUJFA86Cpbxt576tO0/H
	71KxvfrSWD/ksJzqUekUtkLx/+upwSxTXPS0hZkvwSLWrjOFVPUMd+HrIBlmn66g1RHiJrLGlMi
	p9V9Eg3Lsv8d/h1G4l4YH+V05E3En8oSyWuwLO7TYHvF8KyczmBxAaDUhyfKPOqMHdhlCS+Xjir
	eglLn4bykQGH9ZTd7+VdvsTmc4L47oiIm3IYLY
X-Received: by 2002:a05:6102:b10:b0:7a1:f980:e934 with SMTP id
 ada2fe7eead31-7ddc000cf69mr4031611137.16.1798281815903; Sat, 26 Dec 2026
 02:43:35 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 26 Dec 2026 10:43:35 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
In-Reply-To: <584d94cf-05f0-4b78-b830-09f326eb5e15@web.de>
References: <20261226001341.211005-8-mauriziocasciano7@gmail.com> <584d94cf-05f0-4b78-b830-09f326eb5e15@web.de>
Date: Sat, 26 Dec 2026 10:43:35 +0000
X-Gm-Features: Aa3M54raqdillVV3euSYp9SxNebOd_QPVaUKCc-NEb9u74M4FDqSISilwklszKM
Message-ID: <CAO7O_xj2BN4j-Ltr0-=zM=F3C9DFR99uzFA-DJxy0Dg5F6THnQ@mail.gmail.com>
Subject: Re: [PATCH v13 07/10] ASoC: rt5677: Provide a bias path for headset buttons
To: Markus.Elfring@web.de
Cc: linux-sound@vger.kernel.org, linux-gpio@vger.kernel.org, 
	broonie@kernel.org, linux-kernel@vger.kernel.org, 
	kernel-janitors@vger.kernel.org, yung-chuan.liao@linux.intel.com, 
	brgl@kernel.org, cezary.rojewski@intel.com, dmitry.torokhov@gmail.com, 
	perex@perex.cz, kai.vehmanen@linux.intel.com, lgirdwood@gmail.com, 
	linusw@kernel.org, oder_chiou@realtek.com, peter.ujfalusi@linux.intel.com, 
	pierre-louis.bossart@linux.dev, tiwai@suse.com, jekhor@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Markus,

Yes, a dedicated DAPM guard would let rt5677_set_dsp_vad() return
directly if snd_soc_dapm_sync_unlocked() fails.

snd_soc_card_dapm_mutex_lock() uses mutex_lock_nested() with
SND_SOC_DAPM_CLASS_RUNTIME. I'll wrap snd_soc_dapm_mutex_lock()
and snd_soc_dapm_mutex_unlock() in a local DEFINE_GUARD() to
preserve that lockdep subclass, following the pattern used for
snd_soc_card_mutex in sound/soc/soc-pcm.c.

I'll keep dsp_mode_lock inside the DAPM guard and acquire it only
after the sync, since the PREPARE callback also takes that lock.

Thanks for the suggestion.

With Best Regards,
Maurizio Casciano

On Sat, 26 Dec 2026 11:30:16 +0100, Markus Elfring
<Markus.Elfring@web.de> wrote:
> =E2=80=A6
> > +++ b/sound/soc/codecs/rt5677.c
> =E2=80=A6
> > +static int rt5677_set_dsp_vad(struct snd_soc_component *component, boo=
l on)
> >  {
> =E2=80=A6
> > +	/* Complete outstanding DAPM changes before requesting VAD. */
> > +	snd_soc_dapm_mutex_lock(dapm);
> > +	if (on) {
> =E2=80=A6
> > +	}
> > +	scoped_guard(mutex, &rt5677->dsp_mode_lock) {
> > +		rt5677->dsp_vad_en_request =3D on;
> > +		rt5677->dsp_vad_en =3D on;
> > +		mod_delayed_work(system_percpu_wq, &rt5677->dsp_work, 0);
> > +	}
> > +	snd_soc_dapm_mutex_unlock(dapm);
> > +	return 0;
> > +}
> =E2=80=A6
>
> Can another lock guard become relevant for such a function (or macro) cal=
l pair?
> https://elixir.bootlin.com/linux/v7.4/source/include/sound/soc.h#L1476-L1=
481
>
> Regards,
> Markus
