Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798447195;
	b=k9CQPWe/xCOwRqIx7Pm7+AbzWaqWn0Tn7jLODUfl5/AioDYH777Up5L6S/OQAirlaMiO
	 oC5sbLd81303Eq9WMvq3bhs7iqiVyknl5YvTEy3Yq45Yu4/+E35oHF6txFFt2S7JueSQ4
	 J8TFrXCI2xFpOV4mHY67Jd/UnuXd98F/S0k3isJKbVmiAYHKLrueh+0/PSBm79deBD1fY
	 djXyNyuJLfp/DabKPWrMmhjce3nwsMVkXXr0RNUxH4/UDdviL7uiU5Djp3MJGGnMBTYmr
	 K/LwGGz1FyU09z3AuG/pOnLcdGazyyJZC5DUj9ZXDksmDr/oXk29WZRgdhvF9oUsLsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4CzQbdUfs4YXURF4c2uT1FjYe+gsaem1NGI8gSasjPM=;
	b=rFinFF6nfY6IG7Zg7cXx8VVXvQPIt3gGSV73q2nxrrbcZ9J9XAYye4SE1bAWvChWzm5X
	 LTJwdQSOo8L13mQVC6uv2CP1XrdKxsKyqbHg3E2k2X0Xge8Ql6JN8gi3Ed+0Tw45i414M
	 khlyR9gqw9sfcmUj5SDw3PSZ1TMVFk+x59JuM/+mqgQy8ts94XAcsoJ9Il4xihle04WWW
	 6MA9kOjqm6yi4LSkO3SUlErnDSBuk9gzNeEssVoG2ijrKF6RXFgndSUgq6W3yAzdkkY/s
	 O4NS9Igkjk8Cq8tBfTJjTx7Auqc2ln+osDoBBoR7gcpv8VVvG+KFBsDh99HW8LD27yw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DB+GdeWy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B40C5606A683
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 08:39:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B40C5606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DB+GdeWy
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b90fc39805so46794517b3.1
        for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 00:39:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798447194; cv=none;
        d=google.com; s=arc-20260327;
        b=jlSB1ILuO2Bmy/2JjHZ2hNyLsb+wKIlTSj5bUNvLSRpc9+3JHk7tPuw1zo0bSUrPME
         30gYuy5P3BhA15IiDoWOdaQgze41sZ6SHKp8E24+F+yU1gn4XKn0z/sj0W2bDDD40Joj
         ozpBuQIwgx0x7WmUFLgHZU7RX985fI45HQ12AUsUpniIZBhZKdSEtHk7jNUqhO5yj679
         ZBWrZgBuLj4xMeA0eMaecf6gzUZ0qDGIFZ/FR9m1uomk87FZV+DxFurbY4DcFzbWFEAF
         ZwxJH3hB64kxU5DMYKiGm+h3mt/9fO5dhCGOVYXGdRktnFpqWZlmvU9fyDxRsEDTaJ/p
         CU1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4CzQbdUfs4YXURF4c2uT1FjYe+gsaem1NGI8gSasjPM=;
        fh=d4pQycjtz5z0eq3Scp8dAW/jkOvOEzIRoTHa+yB+IBE=;
        b=J1x4RUOrbTZtf1tT0YXuN7ySX4Na4Ns6qE7ZkRfs00ZmDH6rlXqRYebqTIsTJ/4FUv
         XLVK3Sax0FaCL0STF5Uju34lSFTVwy7ym32lN0xmZflK8c5m9u3jOgha8ELHfkDbCgg2
         IHHLoo00qRgsLLQovajv7XGxllsc9sYH5wLhBLY+jq65ZR0uh1N4OqqffvKMq/0eyiW0
         nghJNZyEQB73TGqTYCZUDyMGfqz0U1UZ4FFxC75r5Fq1HShrrAbcKnDGe9WhYXi3qJRy
         mdcztZ6JlLEgoejyYqexBgT4LSK/qLzZG8XVT7JqG2FLm5CdcFsLJFjwgYjKAs16m0BB
         xWrw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798447194; x=1799051994; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4CzQbdUfs4YXURF4c2uT1FjYe+gsaem1NGI8gSasjPM=;
        b=DB+GdeWyoWrA4HXzZri40R2WGVvNEzGsrxoGcq8bpo0hMqXfQ+eyc3cSFEoXWlRs5k
         vLeHcN4MIzbS+/LTwrmpPmaHKcSKd7Js1aK7v+AcNX9AwVbzLCVEWq4O2FmFATuabgPG
         2VHqu37fiT813ZbFN0CsOX4ntrJjtUxiE2PQ2sW+SCyminZgaoNxlSpgvZdyBQhSrgt4
         9ItSLW5mTGtZL9tWJjxOl+9TKsoRb+ngE4/LhUf4Mq6uTerIIXOSedPvonZrIPgxQNKl
         nQBxXooMyXejGkCDg6w7KrtbYkqLkrg02tKp9mIichqhOfkiOJcxyg0rVbWKbQlcgpMT
         MW4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798447194; x=1799051994;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4CzQbdUfs4YXURF4c2uT1FjYe+gsaem1NGI8gSasjPM=;
        b=n0/9cLgjBKS5kiB9jYfobHTezGyE8B9hTVeXXIdpvxz8hqckhfTb8fyPS+I5X+XMrS
         tmYPKefZi7aRnZ3eK4RL4zo4+grml+ks8Vvk08Mp66gx1/XJYfZPF9r6X6T+MPL+56WM
         Syd7b/oKd/RHvMH4AI0H/2XhYW3cIaKvh7pimLwHLXTGLBvTWVkv1R4kuplUwC3pCFMz
         s865tUPaycoh1FVcAUuYAz0SnyVzkm+9CEJbkFil9hDnEE1DeULqhSr5W/+wvhVdu3XC
         EJ7/0ZdfxKfpeBH8TBuAdMgege7e/ey216LZn20nBIVSQMQ8RDWXQpzkycpqvpYFEyVy
         7tYQ==
X-Forwarded-Encrypted: i=1; AL+hErGhNUHQqkC4X3pOlQ0Gz4+2rXt1N4h7eVouPrxH/CpB5L5EaMffG5FTNpO854x/d+E9Sa6Rfqwr0WZEHQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFsxl6GLERed0QM3eg2nyZvryNVyTQhtYkHMsm2AvhFbK58OHjr
	byqwYiQVbqdvAZvRVEJNPEsYbOaDBCE6hInXTBS5cPLQhyfJaIf23WoxVoAsoJQaKBymovq6f5g
	ZD8f9w5uCoyHwCcmQkjL8ixEgtZp0zbY=
X-Gm-Gg: AZFdTZduRs5SrWMDD3FNv+f3lE3togTOa81ttLq3b7vZrMydua0J81HUj8m1AON+hti
	aDqzgoI8HBj/UccMohMVu4WQ06QY3V7XGgaZSxM8HmxjRUWqiX8nY8NIobvE8MUaAP5d2LgyxHt
	R1bJDOgITARiYW55DGNEjoK92XYtTYvJb3QSsJk5NifngnHBcUJxVL8eIcc+w1MVBZb5/Re1aZE
	RUv6C8JVfmCWQ58ZBhjkrpPhIY1maAb12iIBkM5/q41z/+5ZJYDjRp1dQumdM+RYKZrCFeO7VPE
	JUkGyjcfNRB37V9FNCw/s8MVBaNkaxEF6jt3ErigcejGME4COGVw2kDWDbStZeMDEzyMr9KcTo2
	NvF2JwbcxsECFwebSDIpV8kQL0u+ESBTxAiz01S4YYLTMYb4yjC8F5N62wb20Kw6FfU8T2E+tlg
	A4hol6P/5yN83I5kw=
X-Received: by 2002:a05:690c:13:b0:8b5:f48f:5d6d with SMTP id
 00721157ae682-8b9193a83f1mr60945077b3.56.1798447193746; Mon, 28 Dec 2026
 00:39:53 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227171446.1873479-3-bestswngs@gmail.com> <sashiko-outbox-289699@kernel.org>
In-Reply-To: <sashiko-outbox-289699@kernel.org>
From: Weiming Shi <bestswngs@gmail.com>
Date: Mon, 28 Dec 2026 16:39:17 +0800
X-Gm-Features: Aa3M54qNWdiQA5AN8gODoXWHEUr-FUrvFp6RenCKilvKuSyuyZs_BABve46tMLc
Message-ID: <CANgPUi2AvLVABpDM=_sa5QaicHDzqgkCVYtCMrp1UM-gtb0u8g@mail.gmail.com>
Subject: Re: [PATCH] ALSA: virtio: skip PCM-less entries in virtsnd_pcm_build_devs()
To: sashiko-reviews@lists.linux.dev
Cc: virtualization@lists.linux.dev, linux-sound@vger.kernel.org, 
	"Michael S. Tsirkin" <mst@redhat.com>, Eugenio Perez <eperezma@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 1:23=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] ALSA: virtio: malformed Signed-off-by trailer missing closing
>   angle bracket
> --
>
> commit f2ad3db9e16c268d435d51e87b34bec71df177f5
> Author: Weiming Shi <bestswngs@gmail.com>
>
> > ALSA: virtio: skip PCM-less entries in virtsnd_pcm_build_devs()
> >
> > virtsnd_chmap_parse_cfg() calls virtsnd_pcm_find_or_create() for each
> > channel map's hda_fn_nid. When a device reports at least one PCM
> > substream on one functional group node ID and a channel map on another
> > node ID without PCM substreams, snd->pcm_list contains a virtio_pcm
> > entry with zero substreams.
> >
> > The first loop of virtsnd_pcm_build_devs() skips entries with no
> > substreams and leaves vpcm->pcm NULL, but the final loop lacks that
> > check and passes vpcm->pcm to snd_pcm_set_managed_buffer_all(), causing
> > a NULL pointer dereference in preallocate_pages_for_all() during
> > virtsnd_probe():
> >
> >   KASAN: null-ptr-deref in range [0x00000000000000d0-0x00000000000000d7=
]
> >   RIP: 0010:snd_pcm_set_managed_buffer_all (sound/core/pcm_memory.c:404=
)
> >   Call Trace:
> >    virtsnd_pcm_build_devs (sound/virtio/virtio_pcm.c:489)
> >    virtsnd_probe (sound/virtio/virtio_card.c:244)
> >    virtio_dev_probe (drivers/virtio/virtio.c:349)
> >    really_probe (drivers/base/dd.c:637 drivers/base/dd.c:715)
> >
> > Skip entries with a NULL vpcm->pcm in the final loop of
> > virtsnd_pcm_build_devs(), matching virtsnd_chmap_build_devs().
> >
> > Found with an LLM-assisted code review and reproduced in QEMU; fix and
> > changelog drafted with AI assistance and build-tested.
> >
> > Fixes: 29b96bf50ba9 ("ALSA: virtio: build PCM devices and substream har=
dware descriptors")
> > Cc: stable@vger.kernel.org
> > Reported-by: <co+705c4b84e2357b9d@bugs.sh>
> > Signed-off-by: Weiming Shi <bestswngs@gmail.com
>
> [Severity: High]
> The Signed-off-by trailer is missing the closing '>' on the email address=
,
> which fails Developer Certificate of Origin trailer validation.  It shoul=
d
> be:
>
>   Signed-off-by: Weiming Shi <bestswngs@gmail.com>
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227171446.18=
73479-3-bestswngs@gmail.com?part=3D1


Sorry for missing the closing '>'.
I'll fix the Signed-off-by trailer and send v2.

Best regards,
Weiming Shi
