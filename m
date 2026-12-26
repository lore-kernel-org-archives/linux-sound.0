Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798284775;
	b=wYbdJszR/x6eysKzUzaNWciTelrm4Pc/foM8jkeOz51kEl2daoJ137Bq60S23pJs9peE
	 Cm/CmPwiH5tuvZrPcTbX2akeUJx11URf++udElGikmckhHrTpxNldLrkpILpxMHyUKc8L
	 lRW/bp3ek2uKzaWow2CXupAI/ginDBsXfnmCRY2nGPwH0AabyFyvy5KISmXDeuKvotaOL
	 vxGiIXvA6ohnqrE7yT6czQtLftHTjKoen9PZV/JbE9ruyh870dl9ZvovEIRelfTtohAQZ
	 rOLv9A/6sgLfDLvHtEjr/udQJmVddFOBTSImsXARczRVzkajLWENVVRWIqrrIfmv9AA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798284775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:
	 In-Reply-To:References:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=J+0F0B/xMdOJiUDB9zXI3Pc+qhgbc6j/tS8rs9/lgyo=;
	b=g++NR6Uh0+4yYl8MlCKCz5iMO+LA6S+de/UfF+rJXkVDDcaQkK4IOELLQmbye4peAoAI
	 ywbV3gyVzjkoOrceiFUGe1xJabW+6ObN3XFlqNf18Ywk0InjrNyc+SA/fXe/gVIyAobGN
	 redTMzGXJZnMCW/5o5268a1kIbxpZlpLzchND9aZPE2qMk1lkUNKdvp52WrTrdCYGd5SY
	 xRl/H0/kgdMD5SDmEeJbQWI0DxOYTonw5lncOQ4rP3jYAVRgjgK16byBmzobZemaiGESb
	 2yjUTZk1RoXgt95jAb6+eI2xhrnLs19ps7mAwM/0W7GcQXjbCPJl3L6ISoGdb858FIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DIYKdvbV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.170
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com [209.85.221.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B8E4606A320
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 11:32:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B8E4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DIYKdvbV
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5f037541aefso1162793e0c.1
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 03:32:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798284774; cv=none;
        d=google.com; s=arc-20260327;
        b=h1kNIb3KgBThj/dRJvBxTkjlULo/WqObF1XEGLUYkgxDGjlLWzpCE7Xzyjc5dLAF2h
         b5be1mMp3oTnqxJFke1d9uArmH6aeGIACPiN+0T33MfRwhPJ6VeFDo4Su/7MUWTQkL3F
         BUeEFAhsClooMmlkUzRqfmA/YmyKlE+Is9DuMMPQfRf1EHXZfNXFpu0kU+OWAzNaOZFv
         KDTDBX24q5PGQysPO8g2i7A2eIR9LNN61G3bv1DbI3tL9LBIvBdh0d+NqRlJMBDStjX8
         HotD8IQfOx+EC81u7uaLthqJGEqZE/GpisZRpQDCI+zEFm2TZ8tkvYXV+MRf1fjdBSQD
         QciA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=J+0F0B/xMdOJiUDB9zXI3Pc+qhgbc6j/tS8rs9/lgyo=;
        fh=uEiphtSzkNhzt4Rj+cQQ1i1Po8j2kvJsdT/VmU3Q8YM=;
        b=CJ8vGCj6xhrPw+bFzq4D9cO28cE4KF8LeQ966zH1cJbnzUSI9H/R+Ec/VrCVgxHUQr
         Xyu3Ucl+J2NX80HPRQ0FeLTgKl+O8W8dNGEubN9m2IBSZDOfrJBeU3EAga3a8rA99/1H
         V4zUM2YleLqDnIA8giP9b6+Aptscjj3Beds6lphk2lwnYvoZb/ABGAjhFK24LojZkZvy
         QHILgq4ofyWON38Oxtr+/weR+PSgwPEgEVwTVqeysMvl9m+8fR294mwIQ6qnuTXa+6P4
         X6cyuUl/8fDTKnR09HUHqZUumMd9RELqAtu7X4Witdl1dy/gc/wts+60mckt9o2ObYZl
         jy5w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798284774; x=1798889574; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J+0F0B/xMdOJiUDB9zXI3Pc+qhgbc6j/tS8rs9/lgyo=;
        b=DIYKdvbVZai7yoMDQjbAKtae388maKkCLDoB3zmeIMEUifMuFB954G/fMjDedqlR5e
         RyldrA1D1L8W+j1Eovlsu5748h+0PwbIQ18y59kj2258PbQjd7fNtLBcObzDLEfN8W2X
         pV2LxejBvdha7r/uYZyU0U5Y2nDj0g9VavSafsMTawn2T2DcUOUM2Oqu0Hh6lzJRYECz
         x4e02T7NJqCVl6AcgP2IRnXmcrnlHODPyZB0B9C4+/eK26+1heD6mU9d0bhRmLx+C5qc
         vcOknGgUuAZMf6pFZbAd0VXbyab/oouJzCM4eXzkztB0bOMW76mpshvWGAw8XUSON+t4
         gnew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798284774; x=1798889574;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J+0F0B/xMdOJiUDB9zXI3Pc+qhgbc6j/tS8rs9/lgyo=;
        b=NFup6gzTbYDC6qXYmIXeFPdDwolH3ONA6ea8q4BuLn0sgGAFPgEVZG7QCNKidQSl09
         7Hdlv/cA3XJo9wejks2+Gd+jMI5Su/kY3jX2tEwX3H0clVjdb4Tme1t5TMMTH7sCirxX
         P8FF+OXIxX2Lz7dz+hYkRgGx2QN52FmVJKNgiowb1jKOPKi8HcjQr7boIBRLZ2rlDhfw
         3c/Gsh94kHhDNlGyXOKXZK6HQwG9pwb9BMS+lhccMBSZRqbmVMVCHLJ1IRUUA8IKT5+u
         ryTI23zT2FoffzTVSkoBElFzJDaz0Oc8s/5KBmUgiJBVkggX5yacNZKOKugD227GtPhL
         Syaw==
X-Gm-Message-State: AB4q+uGfWsi8AQ6DAe+CA0PzGtGktSpD5tRTExd+soyk8Njen6qqTGQb
	VIKDiMmrhukAGl3dMERkx8niq/jlAZKOLsT1zug+eTh5SFKvvyccRc/qfel9KAacp4seNDV3FUF
	W3Y1tueP/ATFcRPy53SAxUngkeSOhk2w=
X-Gm-Gg: AZFdTZe0x39Vcr3n/7NrOm5DVuBdxCIeP+jn4nSdOxnEpg8jk+dOdC9LIQUcoN3VTIp
	wGLPKT5LYx2w9D90DpgD+HjJP+Dp/p+g2JHCpdvnXN0RJcWBs9T9EQJ3A9FwBM94jXDABEBj6PV
	UAZk3thWua59W1pM8EOK4cqWa3DKLKXUKm+tzekalb9LF7K8ZBrpgW2EcvkAZgb86IalkZM/Qw3
	C2h6jwPPPabXdSdRyv4zn7Pi6CsqQR9oKqPPNGqoR2ESlc/8+SFWfftuqqouKWca2peb4IWuVU6
	+2bfsm9xnyLsxmKbg/2pfkNF0hOYzFpwj3R/kOCSqp/QvsaF8XHuQwcePAUulOChocXKdM0j/TN
	atBnjaptf+nhNm3/Dyik+Ib6+80WQ8UL68hjjZE2Z2T6eQQDrVZCj1CZUsrPOZnNE/i7AK2N9a1
	EbLIudZKaD+idK/EBp1ATVAxIkZXsX6ReCt9/00bzhw26ZjVTJWC2NIFM91sI=
X-Received: by 2002:a05:6102:2c1c:b0:7d2:d45e:5c9d with SMTP id
 ada2fe7eead31-7ddbffd7947mr3652092137.13.1798284774127; Sat, 26 Dec 2026
 03:32:54 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 26 Dec 2026 11:32:53 +0000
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
In-Reply-To: <567a7129-df2b-4b63-b823-7f44b0a8c394@web.de>
References: <20261226001341.211005-8-mauriziocasciano7@gmail.com>
 <584d94cf-05f0-4b78-b830-09f326eb5e15@web.de> <CAO7O_xj2BN4j-Ltr0-=zM=F3C9DFR99uzFA-DJxy0Dg5F6THnQ@mail.gmail.com>
 <567a7129-df2b-4b63-b823-7f44b0a8c394@web.de>
Date: Sat, 26 Dec 2026 11:32:53 +0000
X-Gm-Features: Aa3M54r1hYVW7mdeScvv_yjQRJM8lKLV48cDUeoxEtCDWJFO19mZS0X-23u7HGM
Message-ID: <CAO7O_xiGigStTvCLHFOHJbXjMR65TNSDDJ3w-h5nSMu9iX=C_g@mail.gmail.com>
Subject: Re: [v13 07/10] ASoC: rt5677: Provide a bias path for headset buttons
To: Markus.Elfring@web.de
Cc: linux-sound@vger.kernel.org, linux-gpio@vger.kernel.org, 
	broonie@kernel.org, linux-kernel@vger.kernel.org, 
	kernel-janitors@vger.kernel.org, yung-chuan.liao@linux.intel.com, 
	brgl@kernel.org, cezary.rojewski@intel.com, dmitry.torokhov@gmail.com, 
	perex@perex.cz, kai.vehmanen@linux.intel.com, lgirdwood@gmail.com, 
	linusw@kernel.org, oder_chiou@realtek.com, peter.ujfalusi@linux.intel.com, 
	pierre-louis.bossart@linux.dev, tiwai@suse.com, jekhor@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi Markus,

I don't see a need for another variant in this series. Both callers
pass a struct snd_soc_dapm_context * and use the runtime subclass.
The same local guard covers both. Neither caller needs the card
pointer form or the root subclass.

The firmware transfer deliberately drops the DAPM lock and takes
it again afterwards. I'd keep that handoff explicit.

With Best Regards,
Maurizio Casciano

On Sat, 26 Dec 2026 12:10:09 +0100, Markus Elfring
<Markus.Elfring@web.de> wrote:
> > Yes, a dedicated DAPM guard would let rt5677_set_dsp_vad() return
> > directly if snd_soc_dapm_sync_unlocked() fails.
> >
> > snd_soc_card_dapm_mutex_lock() uses mutex_lock_nested() with
> > SND_SOC_DAPM_CLASS_RUNTIME. I'll wrap snd_soc_dapm_mutex_lock()
> > and snd_soc_dapm_mutex_unlock() in a local DEFINE_GUARD() to
> > preserve that lockdep subclass, following the pattern used for
> > snd_soc_card_mutex in sound/soc/soc-pcm.c.
> Would there be a need to add further DEFINE_GUARD() calls for any more
> lock guard variations (to involved header files)?
>
> Regards,
> Markus
