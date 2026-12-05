Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796508133;
	b=s+BLfDO+GNFa6CGxmr9EstweazXcaN0AjOsrAf07Z611Uzh+OszSUjVwCXAdwyYypAgP
	 qTPBE/tIKQdk6pi5pIQi2lUcVBx3NHLZ02eYg/pLXF2Qyjkpdhkx2hwcqWOjBdHISTuFs
	 2hvobP+GHgc8/vpkssSJfmxulbk3e18dZclDsCGDNFaSdfQi5WE6nOyf+MtMiCau4l6NY
	 Z29U1PYslhoMBFGSja/Ub0L5e4CBYtE+OPhsu0UvFtQjWRxUBOXT3I8nnGa3ptvL/4Mzv
	 +zllfRFV3Wqx3AFMADZMcehk8aA/G5QX4Jc4JLX2SWr/Bkqwahzzxj6Uwp7F0P5Ngxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796508133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=niQe8BYixYRiAY2J9PKB8sngvcYDr2CvLAwLMZr7ks8=;
	b=grpFmZGPkhm8Y6ijCqzrxpk13oLyX7PlDG8sAxslp1g9IVAlYUo4/1bWxTZ9OI2XaKeA
	 LE1EOgnAjAjDuzs/1osFe/jG3LQYHAcFGR+wa7TVc1KqX4EcTCKzSyf+CkwyfjJGPmCVj
	 VVT2OkKUtf4NG064TFzk+n5alxXJUyPpI9eGgbhaZvA/DQZ2XSvWSWnu0z0ZSuN9OYjYS
	 6NkZo9Vsht9nw6I6vTbjSc40ysoV0KkenFusodSAPEo+wk2uR7flXNbV2OHwNEXlasd+l
	 HKmw6nx4Wa64+ZWFvdo1diIrgZojj8A/VBSbn4OSOxQNeGNJSX9q+zKzE2JaWwLBw/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QA2Pleer;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E208606A322
	for <linux-sound@vger.kernel.org>; Sat,  5 Dec 2026 22:02:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E208606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QA2Pleer
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so3020697a12.1
        for <linux-sound@vger.kernel.org>; Sat, 05 Dec 2026 14:02:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796508132; cv=none;
        d=google.com; s=arc-20260327;
        b=FYhuUAse5+Limqnqcs6OKatdpbA3SJJGrzp/nibi2TNdP6VorZZt6LZDF7uNeGcQCS
         GeIkNE3rMlvZ8ZIhFmkLga29QbLJj3wL7ap9i9F3HtJFwD519iI3NRQ70FXj791Hy05M
         pDZiGTDzr8QSDiiQl49aoMdpaeUWhGs1DMtscndoQXmWZcYQoKZHtSgtz/tGh7UAwWM5
         5l8SJXso7hXPwPodD09Nx8qmxzWkOuoIFC/1ixlLLBqXdSIhHlNAWo7NzjFnTncHOII9
         ResvUqS03FvCJePwyoBE9/MhUgKDrccbU9MGWPEzJPpDKRVd/zSEDZ/H8C3NGDYD4+M3
         7+5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=niQe8BYixYRiAY2J9PKB8sngvcYDr2CvLAwLMZr7ks8=;
        fh=+Z/CI/t26DIATtL1czIKpok0bk8guh9qiYHSR13tqpM=;
        b=L5nn4trx1n0IlPczzg4yZjLloAZeoErs4FBUuyvV8GqgoHB+Fm+2WkmDa14UP/rICO
         o7ytrdhiiFgzdjdCIiUISSNEOUR8UBp3MVn3g4bDxM4w7OoEsLEPUZFAo3D9KJGol6br
         0E0tSVYlr2hyTf7KX0ZRJPRWZaQYXBz4rhU6rAy+IH0W+EWUA3PsL1xQxOn+yH7Nn1o6
         6jo5LJtyQrWufSkDwy+QA3toptJ5/hMhtAg0ktiVnZZ6VIuvQ2nL0SC2ycAW+QeP/TLS
         Ymi/heyiSVrbwZ1uDWmqn+E7JxowGl+e9LmVC18VNRo99xUrNdfUsLxFE2x8IV/ZxaIx
         QnvQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796508132; x=1797112932; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=niQe8BYixYRiAY2J9PKB8sngvcYDr2CvLAwLMZr7ks8=;
        b=QA2PleerkhK6mPTK15kQrGfEdqGE2kGd+f7xWJkeT2x05DfHT0DcINFgk657KRw/Zt
         Ri9yqhuxKZ7rDM83uVjrz7VrsQ9usl1tzW6dZz9Gp15iag8DWLe6AVBm4gePf+narbm7
         zE9rbvH7e8O7s/k7iGH1pgkUJCe0kM/Qgo41s8yVFR5aznn9IniJqdLsQxSLtedh3fcJ
         GNETatTS1j12/SFgzwPSwJIHqd96UkEc/yEyiR9w7zP4dxNTntAagFvou0Ke+zUGHH8s
         zd+cU63fUV4+vhJiczW/hefcMLAXJIY8lfv3K2c/qDGxzbWkymf9GtUAX5Zou2TtxU46
         CCAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796508132; x=1797112932;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=niQe8BYixYRiAY2J9PKB8sngvcYDr2CvLAwLMZr7ks8=;
        b=JGkbfn/MamN86VkYwQrew8KVfbD+dR0io9FXuNIk2trVZwk6bMSfKljq3OlXhaLNEX
         +TwUIbQ82B9RtBZPqRKkYKsxX2QEXVSLY+3BMInGQJjH6vBdN77MpN2HddXP8Pi7g0iw
         OPdVpn4g2b/8S9KWh1F+/AEUduDxpTQQH9Cx6DD7G/IJOrAd+5K3WVd+X6bwus+eHr2k
         5BD0E2mDXOMAGAm0e4aDMnbeqJIAfYt8Ur0ZEgEkyLIbP+x++16Au4GGTpQrQEb18Dhj
         3VZa5yNbTZjrgpmjz5bpD+MhBWPC++RP4OoiAwQGxdywY0du/lG5UDSV1AC56+2Wr73a
         bAog==
X-Gm-Message-State: AB4q+uFKfWQThlFedUi+MhqB59rcjE3Wnbl7bQ0JtLfrnNoshsGSss/L
	a4dfp4erplsGDWot9oeTT0eaZicE1nbvO5qg+m6DiyJ0L7ryUIwRGZxYSClA5IH70BRj+vq0271
	NcqotPBQDhcT0L3qYmrfOHm0JXornl4A=
X-Gm-Gg: AZFdTZeWzTUheBeWyjkGHaJjKT7+wqBK6rOko0ivE8ffh3BekHJTF96cmlV30xh8gkC
	OrYQyKlhczyAVqQxdvXsjsmLqvh561HhLJz56dUevX1EJ3NYO8Wd8KrJoNFxT6Zzov/lAlbcMET
	eSjfFNimviBNVgNiRfuKxsWbXywnXLODBLFWH9oEOPF2CjPouvjkMUimw3N/GWFCwC0EsK0hFSF
	s5qxdZZGW1EhuqdD1EIk+Wad+EgiMWh3rC2l4/oAJgCBs3iEUrNERN0/ea6NJvs3c9j2SnxoNYL
	q3Qo3azkY0mNAxzyI/XHtSq6ZQW45zlLCDqAuW96kqiuIjoEBYKTpi4A34e0Qd2otzRkfSw6ryb
	6HUtquTdKz2NYaahudEbH5HNuSBSo4tM8zbqJqeHGrXZjj8i9TTBT8TX8aSxYtHXImt2qq6FP4M
	FIuv/KpE60hEJ7SoGdcg0=
X-Received: by 2002:a05:6402:1941:b0:6bb:1f5f:fe2b with SMTP id
 4fb4d7f45d1cf-6bc997f11e0mr5660362a12.2.1796508131587; Sat, 05 Dec 2026
 14:02:11 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205213840.62481-1-suzu1dev@gmail.com> <20261205213840.62481-2-suzu1dev@gmail.com>
 <sashiko-outbox-251930@kernel.org>
In-Reply-To: <sashiko-outbox-251930@kernel.org>
From: Hsinyi Chien <suzu1dev@gmail.com>
Date: Sun, 6 Dec 2026 06:01:34 +0800
X-Gm-Features: Aa3M54o5tu55ZfA6AOI6KshEGavVXfRRuShp0FWZTJV7b-jSn52sBez7iGczcnU
Message-ID: <CAOK8ZzC6JtaoZ1uaH+29Ypb4TUzgYZn51aqTA88ip2tbdoHdDA@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] ALSA: hda/realtek: Honor no_shutup_pins in alc225_shutup()
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, tiwai@suse.com
Content-Type: text/plain; charset="UTF-8"

> This fixes an omission from the commit that introduced spec->no_shutup_pins
> and guarded the other shutup callbacks, leaving the headphone pin control
> writes in alc225_shutup() unguarded. Should this include:
>
>   Fixes: c0ca5eced222 ("ALSA: hda/realtek - Reduce click noise on Dell Precision 5820 headphone")

I checked, and the history is as described. c0ca5eced222 added
no_shutup_pins and guarded the write in alc282_shutup(),
alc283_shutup(), alc256_shutup() and alc_default_shutup().
alc225_shutup() already had both headphone pin control writes at
that point, and that commit only changed its final call to
alc_shutup_pins().

Before that commit, alc_fixup_no_shutup() replaced the whole shutup
callback with an empty one. Machines with this fixup and a codec
that uses alc225_shutup() did not clear the headphone pin control at
all then. Patch 1 brings that part back.

I left the tag out of v2 because I had not checked the history.

Takashi, do you want the Fixes tag on patch 1? It would send the
change to stable for machines I could not test. I can add it in a
v3, or you can add it when applying, whichever you prefer.

Hsinyi Chien
