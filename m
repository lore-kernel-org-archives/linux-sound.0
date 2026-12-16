Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797389170;
	b=kqWYnKxQA8W8MSLw2WowCX+Yrr2lAOtGyaXEbVXDCHurWC2uJLwHs2iWU3V1DYbhXDGL
	 WKG5QQo64s0KHs4/NC1LgDl/nO3t8m6l91vNP/4WLJi78TE2Zj0P48iIoNmOpeID03EYp
	 rWPGNIy/2Z6YCtOv2vsvYm3HOr5kga6VxyN7y5W4GHk54MlBTc1oWqP3BSBTWqPtLRgHb
	 P0d3I4GzMvwww0VkC7HKsdUlKRwbXjxS50mf/icJ1XcCyfObugzryu+bCb+zPp/yR8i/m
	 sEtv4J8rHGj9Dg87BcLgISsaj0PyXteaO//nuzgaCxsd7OghVdCWbnOECaX62RlRiXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797389170;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pGMmaUEhAjJbP3qiaWBIvvAMkLb9Xt9Uvv3ZzjwaHWQ=;
	b=r5jdEU00s+2K/c0lIa97GlvTSyB/VK8rvyDhFsEdEaC1S00XKYFAopzzEnFup6cDtvBw
	 6kDfYTZDZVNr7f055zsp9DMaspsC1G29f7JIp4us/AUX99BGXAdreSNt02quBz1A2F2O8
	 9ERtOyjF1fSHKzABYcWm6tgkN+tm+yiMbWhH+3z+dJfNFD6TFhVoOuQfGzEBWtxAc42Mg
	 RSTIbN67H28vSi1b4AWxNrLElEiHVfjRO4QI3Z9xP4mYSkDWrHizvc9VLaDznAb/TH0tu
	 puVwtnnMjFnMpT22lnk30zIbU6lwJ5cR4EvKB6d3EZbiXNqz09maFM9irANq8XwPi3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jmi18E3V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06BF0606A33B
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 02:46:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jmi18E3V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 880631F00936;
	Wed, 16 Dec 2026 02:46:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797389169;
	bh=pGMmaUEhAjJbP3qiaWBIvvAMkLb9Xt9Uvv3ZzjwaHWQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Jmi18E3VySbVctXFa38/Ro7uvqTJN4VRLM6hvPHidjpTdgGwQ1G7EucSYaXzfgPuX
	 8JZ3DL3h2FvtoJnURD1lqL/BWE5wii3CS0JQHoHAlqJ4dNwBrGf2+V/4q6aEplv0Pz
	 qUjIpZNrMxoUCM4InCmn+6a0AJEMNLRdHbtj7p4V5jyNqTlQYICZlFP7zrv65MQf33
	 r8zuPYUGnawBGFvBPSLw978ULVSejSaHsef2YvjmHMk18uaQrJK1X5DAEEUuZZl6Ff
	 IJYSpovWJkBgRakvJYgbdxu/cryqrnRgx9JiTUE4TkH8vTTRg6B4v//fz+hxYOEVqm
	 k1FuigL/XFprQ==
Message-ID: <sashiko-outbox-271908@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: firewire-motu: fix zero-size event cache for
 MIDI-only sessions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maoyi Xie" <maoyixie.tju@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261216-motu-midi-only-event-cache-v1-1-2e0d66e37a15@gmail.com>
References: <20261216-motu-midi-only-event-cache-v1-1-2e0d66e37a15@gmail.com>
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
Date: Wed, 16 Dec 2026 02:46:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ALSA: firewire-motu: order-4..8 kzalloc_objs() for CPU-only
  event cache
--

commit f9b44cdc937a4e08e8e38ddf87ea4d25956d5246
Author: Maoyi Xie <maoyixie.tju@gmail.com>

ALSA: firewire-motu: fix zero-size event cache for MIDI-only sessions

This commit falls back to the default buffer size of amdtp_domain_start()
when snd_motu_stream_reserve_duplex() receives a zero frames_per_buffer
from a MIDI-only open, avoiding a zero-sized motu->cache.event_offsets
allocation.

Link: https://github.com/takaswie/linux-firewire-dkms/issues/66

> diff --git a/sound/firewire/motu/motu-stream.c b/sound/firewire/motu/motu=
-stream.c
> index a8e67d12ff2c5..56b4dd62459bf 100644
> --- a/sound/firewire/motu/motu-stream.c
> +++ b/sound/firewire/motu/motu-stream.c
> @@ -185,6 +185,11 @@ int snd_motu_stream_reserve_duplex(struct snd_motu *=
motu, unsigned int rate,
>  			return err;
>  		}
> =20
> +		// A MIDI substream gives no buffer size. Use the same default as
> +		// amdtp_domain_start().
> +		if (frames_per_buffer =3D=3D 0)
> +			frames_per_buffer =3D rate / 100 * 3;
> +
>  		motu->cache.size =3D motu->tx_stream.syt_interval * frames_per_buffer;
>  		motu->cache.event_offsets =3D kzalloc_objs(*motu->cache.event_offsets,
>  							 motu->cache.size);

[Severity: Medium]
Can this kzalloc_objs() for motu->cache.event_offsets fail with -ENOMEM or
stall in compaction on fragmented systems?

With frames_per_buffer set to rate / 100 * 3, every supported MOTU rate
(44.1 kHz to 192 kHz, syt_interval 8 to 32) requests 42 KiB to 720 KiB of
physically contiguous memory (order 4 to 8, above PAGE_ALLOC_COSTLY_ORDER),
while midi_open() holds motu->mutex.

Since motu->cache.event_offsets is only accessed by the CPU and never used
for DMA, switching to kvzalloc_objs() with matching kvfree() would avoid
the high-order contiguous allocation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-motu-midi-=
only-event-cache-v1-1-2e0d66e37a15@gmail.com?part=3D1
