Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796237799;
	b=Lmsp9yfELAi04dUWfcnLR7pbhBXLXOMAnTHzt/V03FZNz782OZ3kIPeJUaetlNSTxLYX
	 NzYmNyHX/TfH//pWgPElobnOjFeR/55Tb1PBjlAx2W4y6y/G9bZoGzHUKCDv3Csfbi+Yj
	 P0uP1kcdNyEMAZRD/E3lqhVH/KOhqRO0n9jgd5kGi70Kzqh0LVbelzRCPSuvgzX3SKg8d
	 N6KyeGg3tUlHFXH2Gopgk/FWmM9RHvAZgRLUA2ZM8Cs6yu76t110WWsyk2b551zAh2atO
	 PXMz/IWHikLZuIBBFhShXh3dmpvq9AA6vKqr1lkXPKn2mrbGnspl+BBQ9CDM6qT2gEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796237799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=x1mSlSaWUT03M+cZlRtQADI36XDU3F0vBPsdS8oY+aU=;
	b=ergEhPNtDGGogk4nBD6rppv/04N3Umv+qyJz7Svyg6iL5WYtRwABcZm/jPPVvipclJ5p
	 5bNItXoADYnh3WQEKTHWd+nr/MfR9a/MNSqEMRzX5mH7ykK3/CIjwi/f+dYHrBRSKVhZ9
	 p2D/JReSAIs/lZtH7z2a9xHHoO9tBkozDLBqnPdioD0pSlfD+EZIhd2vogrwqJeCZAI7R
	 wVxBj570lgwyO8Yc7YyqTRIg4QWUdBe81XhcidctXQ30VQpVkejAo0Xnq8+XS+/BficwF
	 H1kvP3EOYZicAU6/hx5hSfCiKj+/nGFqs1hpK/7VqZpsm8Wci16M5MJpY2elMQlyGYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fVwfWeeB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27EAF606A334
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 18:56:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27EAF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fVwfWeeB
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67c58f18765so10704355d50.1
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 10:56:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796237798; cv=none;
        d=google.com; s=arc-20260327;
        b=IUPrwGVLJH06biKY6mMJr5uL1PgcX4fk2Cn0iA3kUlFaVa8t1vrm0t2HVL9Zm65IRA
         pVTr5n/S8oub2FufMhuzKgf9Z6RzDgY0tLwnnOz2uwWrcc8nLF6tdtrGJJcM5laAN9K3
         i6TyuJgtRjmA+qOy+9Jvk2lHIx/dJQr9NsItG5aet+d5fwrcD8F/ts03Rx5g1DWLlhIV
         PsOuyZZIPDSpfLKyLkjTmhkrWlH8kV3pzNL/yxwV5qHFNAYwu8nuu5es322LKWqC5Vte
         9cXlcydLLLfnISVZB1yl4DK13NG0heZakFWs5MHAqNb3w/JKomwQ53LiogcFtbnK7V2R
         502w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=x1mSlSaWUT03M+cZlRtQADI36XDU3F0vBPsdS8oY+aU=;
        fh=HB2SoQejOGTobgfIlL+nlOiEa5zB1cDsIehwVXXcP80=;
        b=EP8TR7FiLJgnczrW2269SUYEmbKyk5uRMHIgQTepzSb6kW0lHE4+XGIaN9/1uAs8N/
         5fkX4wWPkN0vKdA8Rg15uBfo7L0Yg4tuBRVi2stgyjMR9gf3WaLpNJoZpgzqK48abNen
         nksam1KH4CzMqiQzLOLDx9MvmptkZOfwvd4ZrXTHsE1wMCZDoQEKLBLEpRYjPpJ2Z30b
         tlsdGeGnhLQe0/iOmDvxr0ybVFtm3beuRIgNpjG1/e8huJ52DLV+EiWSwlNkpc5LT9OK
         tNwta+x+9RqaBVRVjinqS8X0/jZK0MqcHtyBFX2Ig+MBgfGkdd16arjwf4KRD/CoeE1y
         Pf1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796237798; x=1796842598; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x1mSlSaWUT03M+cZlRtQADI36XDU3F0vBPsdS8oY+aU=;
        b=fVwfWeeBCT8eKp1Gsuy42DxlnjxLaSH0oWHuFj+FP29zKxOjf7LUPnrd7R+0a8tVR/
         4/0MVfw1lcqSLeNap8I893Hd67i5BQaJPvH52aZJNdl5ZZbnYmTem9IpyqxGQlXDroTw
         YIM6zyYrCJGKBS45ekWenSy5utp4mCqwlfO+1khIjtD1sekDDTxwfIYMLbaouDTpv1Ch
         RH7NmKYm6fCVAERroedxC0edOg0hgqbDuK5BfhiCnpCPJ/BUX65WTO3o7sbeK7Rt8ZzI
         HLtuEboZb+E8cxEldI7xQlP41resIxEdEqq8EwZC2GPLhvkR8wtYNf6EJa+4+LVtbJLn
         15YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796237798; x=1796842598;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=x1mSlSaWUT03M+cZlRtQADI36XDU3F0vBPsdS8oY+aU=;
        b=in+hyb+6OTD4LHwKiwNuBg/eqXLqTOU8iLFQaOb+mgxHyeDmVgYl/YNzRHrsGxIjT8
         +MU3tzqmP6ztO/WHAUgf3L/t0VjFpP8B7jGV8hLZ5uhZlHPIcOIr3n9ivzu+bbfELtoM
         gr5f1iDp/1kf2Rf2ZK7gaZgvDZWktTCw3Ocb8Iy4lR0wHeZ3hHzCOOI+6v10xX7qeIPy
         FqnkiYgS5cp3pSZCtrGZOK0gq/4GltxZKb+V6WlYAxyGsDYd9Tzm7SL/L3PgS3ylRPeW
         DIcolGjabwCjjGt77OtCONnXqdgmZwK6x+odLrtSA4TGgZOOh+2GeoobEtV8gkVJY9zW
         WMUg==
X-Forwarded-Encrypted: i=1; AL+hErGuFHWo7BXvNhzGN8A2W0Ayyuf3lcRISMb18FrWwb5psMvel6i/PAya64lMSm3GCi6Brs0htv5gCKq9cg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9VkQyc02lCqVzeh4pUCE36wb887HAA+U0ypXc61ko9yIrZ40S3
	U79vI7Y77TGBvkc5GfQlGnSSQ3x8xttgo2U6PVrFrf0OZwuTv14LS1r58Zd2WOGQ6x0epLY3Y86
	LOeiecSY0MR10jW0cmO1eVBGGBDk56nY=
X-Gm-Gg: AZFdTZcyCWQ6sDcOshABqI0pHDFUDnTt1BPJZO/k9jX6A23ui1bM1XRrsEMkU22AxEZ
	3yTUX54FOk2zp9J43E0S8/8K3kBIdaC3hXUGzzEQFelxhgouJPd7HWqCkbMiw4bEO8IY633vCbJ
	rwsY9LknuKIj27oJgjfd3y6CwXCzzseKK6i/JXRR6YmePeoiBMksDc1k3+XNTC7SzNfYEoYAhG0
	Kub3P2IGa+7OJPGMFZ1VBFVg+okTWuDXfSVC0xBQohhwXb1gm7VyCcpUc02QaPp2ZVpUiqV1VgE
	nVUFsC9y2ZfOzJqWxkkfiBqmMmhzQIF0myzEKnnc2ercRlxqwWpJLaeTtNqpI6Pe3NBtpGzN8AO
	xtVOBZwIZ9XSmSaqPQ7clj3Wl64TRl/3jCL5FlRstXFawcNzVKV7FDnUZI6OIG7zm8simEg==
X-Received: by 2002:a05:690e:4011:b0:67d:ab26:f8d6 with SMTP id
 956f58d0204a3-67eca0d97d9mr365428d50.57.1796237797999; Wed, 02 Dec 2026
 10:56:37 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130124434.474178-1-ericcurtin17@gmail.com> <87cxrjwttc.wl-tiwai@suse.de>
In-Reply-To: <87cxrjwttc.wl-tiwai@suse.de>
From: Eric Curtin <ericcurtin17@gmail.com>
Date: Wed, 2 Dec 2026 18:56:26 +0000
X-Gm-Features: Aa3M54rBMbfGlytbRFgnHoDPiNg2TTM3Lbz7Vu12_-a0JIT3WchGd4JgVlW8GSk
Message-ID: <CANpvso5nZcZdG5a9j6ZLMPinZ1YnwB5k1Zz-+=83sPGSL_0ZVw@mail.gmail.com>
Subject: Re: [PATCH] ALSA: virtio: report device xruns from the pointer callbacks
To: Takashi Iwai <tiwai@suse.de>
Cc: Anton Yakovlev <anton.yakovlev@opensynergy.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
	Jaroslav Kysela <perex@perex.cz>, virtualization@lists.linux.dev, 
	linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

No problem, this patch "ALSA: virtio: report an xrun when a whole
buffer passed unseen" is probably the more important one. That bug was
actually encountered. This was just a follow on from the sashiko-bot
review.

Is mise le meas/Regards,

Eric Curtin


On Wed, 2 Dec 2026 at 17:29, Takashi Iwai <tiwai@suse.de> wrote:
>
> On Mon, 30 Nov 2026 13:44:33 +0100,
> Eric Curtin wrote:
> >
> > The pointer callbacks stopped checking xfer_xrun when the ack callback
> > was introduced, so an xrun event from the device was never reported.
> > Return SNDRV_PCM_POS_XRUN when it is set.
> >
> > Fixes: fe981e67568c ("ALSA: virtio: use ack callback")
> > Signed-off-by: Eric Curtin <ericcurtin17@gmail.com>
>
> Applied to for-next branch.  Thanks.
>
>
> Takashi
