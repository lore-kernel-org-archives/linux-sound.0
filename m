Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798272618;
	b=VGxak1pqLWRDxnc7xyMPD/HgbHDEu5hToQUfF8D0jaHJDFP+1PSeeJ6hg8WzpnEnJNsi
	 4T8XgiSlXGRElv+sjBLv49xWtA9mI//WcPptv4hRfXBxpbNXxkmOPFcgafEfZ0wXyWhSx
	 T88KYQC0fptyp1EpPZjqukMljKQqoUxPyGv7AQ2wtZxOxeDy3ppSzYkVg7fjjZXCSaxOT
	 DbxJCozIuAACbqSZPkXn6U/ayeGm2GG1EZ9ujkGFFxuPUrt16VUM0NQI30ZG8qVYS+Br9
	 V6/kWFvqkiB4YUD2vH70a1RcPhJJvlybgdZdyMAY0SKgdjUs5eeSMjuj2Kqn5qAJJ6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798272618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=yF4+zoY7le4V5m/df7pc4F5PJAPKZID5Ly1NsvdD2rs=;
	b=0vYZ/bsTqEGUmXxGkWik9dWmoogFhQHoP7dDYSnUlZkkyOG+NhipM5TQXBOHqToMvDuv
	 JhKRYiC3jeRUs/72wGCg7hiKcg+b0q89dtxCvQIdV23j5yvd4Fw6mPiTMYI1VhTdRwl5e
	 ZfK1gIAfM/hijstXd1wL34RfI4ya7H0pky7XNQiXaJvT4v6K7kB/9L1gRX1h0TdzCd1iA
	 lhX9qM44D5TXYEjU0XS8LEOPG7OUEYBpqQeKPj881WONcwUnS8HZwrOXCt+dM5vKnIQSw
	 lWvLVjQtUxghQ2ZqIrn5BYIBCCHTQNM8RGic4bUFT+ZFslyWidtI6536LS0C4EWn19Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TCeuSSQE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEC8B606A31A
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 08:10:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEC8B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TCeuSSQE
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-5863053fbfdso2428234b6e.1
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 00:10:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798272616; cv=none;
        d=google.com; s=arc-20260327;
        b=SkG30HyP7aewdVn86LmCSKBPCqvduEpO0KVH5YNWrB8dS9PluXCy6IWzyz2ueI8rT2
         v/DVyl1w/Nlfw49H+25u6VR5yt2x19hFxb1NNu8ZpMfP0tv4YLYVjlF0aXtAlnemx9fr
         p7RhLAYwxQsGheB6pKn5eSOERDAFDGB8DHQwponlxF8GlQyd+sE+QXjpdsyuC/FXwn6Q
         3eiRC025BoLCRmZMdTFRuVT1FPsVTIMNoJkGNsPK1qbUd0mPtzpOVhj1Qsi+9MpRndV8
         4sjzXL7R8rnU3XqX2+wdUbluqW2Iyz7+A1o9x/b+gm6PutMdnnAioDMQDk+rX2RO38Bz
         VkRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=yF4+zoY7le4V5m/df7pc4F5PJAPKZID5Ly1NsvdD2rs=;
        fh=zNeoeM9Fr6l8PX6vdnhnkvOwvdNfIFGEQ9MuNbOErSQ=;
        b=Lk957BTheKuIFibrmVMoKnVrIo4KkLtNvGwzeAnLna4PQUnPO9XdGEpy3SMAYia5U3
         mA0VV10H6x/LMhs4Yks2VDvuxEsY4lcB0Ywvr67+3r8dKxhJ0vMNnlMmkA9eHMb2ASLW
         OyU+gwzFJzO0VqgSj6GpiuPJnuGbfUfzmCNvModMz3J5dAytDlnev/xLw1sHGyKChxSk
         pOaERfZy3YrT63+BKijVVk7FtN68ohyYjtTy3m28idVSTjNB7+f1wo7uNm4eAXGqPzxC
         lbUpGuPdGR8yObwIJLCqmKX6DDksu49ZJ6np6NFB0odNV5cwo9TbntB/4r/PPkJeXLia
         il3A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798272616; x=1798877416; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yF4+zoY7le4V5m/df7pc4F5PJAPKZID5Ly1NsvdD2rs=;
        b=TCeuSSQE0JO1ZApOscnMqQVyprdzmvi2M/Jg8HqvSzWS1es3zRm1i8CgCK8jD9xQfz
         4XUALdWirfDJRiP4J1GP9apTfjO9eXGHsVELPXWw0822vnIqlcen9LPg7A5TsQGvsKYK
         ewf3FSy4bOwKVibel4Q1udJrTV/6SO7hOkhjOE2FRBA95Mo0ES8M2ObsdKHIqbzqZCoL
         va96GRKoRaBfBLRfmvA9xYDbW4KZ7Lb1b/B6GsPMA1bx4z4U8/kDRDZXsIpB2sKnWVKT
         x02HCWEX2riLZzABpWoDWNYs18fncDRwSu65f8+jp5ArTzaPRHGzeK1jCUSgueBOsPRy
         6UzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798272616; x=1798877416;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yF4+zoY7le4V5m/df7pc4F5PJAPKZID5Ly1NsvdD2rs=;
        b=ohYGEGFjzQOcNOz8vRTKR04uzZjvguAq+Gx4xlXdwZUazoSNoSh7bqOUxthG0lK4VV
         zzP3/5GioZPWTGg8PRa1D9dLyYLLOsFimfxPwGflmkhdRFfyTDjXOmghYg5sai7kRVsb
         Ga7LBJsMHa1209vYvy7Ar1iyBAC4XBFP/3ik7PEhHuV1GIhX2cGO3GHtC4e9ia2aToVq
         EPpnKfUwYJaJvMBuUTbS+Au4neafyVHEFdHyaT1f1gBdpIlZPhsxA7T7e5n/3mPoKjXK
         GoBVzn9Q2t0JY2ZxSMCVUChEhWaZhiMEeWzdKuf9yJvpb1s/1QTtPqtdAMbQXUZB1QG1
         qmXw==
X-Gm-Message-State: AB4q+uE9zE42P/UC7AWG+gz1MmDAg+J8PiVpP5ZLpXv9YW4EDU2re0Mg
	i460tUSGdYnDCatov1qRTdP2H1/W5arz9I4eC6LDTAjLjAykeS6WR3GwZ7cj2d99TrEwbGsVaPK
	8Dk92UsjGAq7EBm6xSUX42opLYaAgY9reRZmp
X-Gm-Gg: AZFdTZenOIhd28izfBT2g1zPVR1xgaJXIq3mm6fEUBmUOPmoItZQMcEgvFsoRpxYyl1
	1sgYRFb4UyYGd7IPc38Gszj49iM9ShgdrBWTBmlkJEv1YSrv8pAQtrBI1Y1y+1HckQEOXNL4MEL
	6kXcQ4tAkGOWvYGEIDh/B6UVINHe+prcGE0t3iOZQXJHeQDPRhASoIENQf2KFwL+Rh7Zy2iufao
	OMXSL6lg0ZjwgznmhO64Agt1/DzLyqHBmiBrYwyTG61A8NlR4ZoWWyP3gncu16MMFyWR/YzY+FE
	PkxPtlkDu7sh4DorzpNQjmCMPYnMw7ZS8pV8bBVcG62OVSwHLVIBfGBF2K1IM5d3A+vhuhiKYr0
	GWDeMj6MuQkTdcjeF9Tp1Jt4DR5u3PCZyMMB96Sv+NY5jBDos+6JEnw0gpjY=
X-Received: by 2002:a05:6808:4f2c:b0:580:3703:485d with SMTP id
 5614622812f47-5899d8be2c2mr10548505b6e.62.1798272616597; Sat, 26 Dec 2026
 00:10:16 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: isaryEl <may17jun@gmail.com>
Date: Sat, 26 Dec 2026 02:10:05 -0600
X-Gm-Features: Aa3M54p9gTiWL5sbFKw_oDGQ_jCej0NZ7Vpm_SGU0xttjui6obJ5n-Fzd7NBGUE
Message-ID: <CAPF9gfyv6CMVc=2zGD1c+69dguAk3bPgLAa=xAdNV6S8YoPKBw@mail.gmail.com>
Subject: ALSA: hda/realtek: mute LED not working on HP Pavilion 15-eh0xxx (103c:87c5)
To: tiwai@suse.com, perex@perex.cz
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,
The mute key LED on my HP Pavilion 15-eh0xxx never worked on Linux.
My laptop is not in the quirk table in alc269.c.

Codec: Realtek ALC287
SSID: 103c:87c5
Kernel: 7.3.11 (Fedora)

It works if I use the quirk of a similar model:
options snd_hda_intel model=103c:87c8,103c:87c8

So I think 103c:87c5 needs ALC287_FIXUP_HP_GPIO_LED, like 87c8.
Could you please add it?

I found this with the help of an AI assistant (Claude Code), and I
tested it on my laptop. I have not tested a patched kernel.
I can run more tests if you need them.

Thanks,

Ismael Gaspar
