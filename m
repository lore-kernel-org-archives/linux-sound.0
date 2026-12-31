Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798700025;
	b=uWY0wBSPCeOVH0576Hg8wlOBLbXqqSZH5DqSupw+EpDn34lyWvphN8ctSxaZEiXwsZsc
	 yqaNn19VX+K9YciRd7ASdY6EJwpuIyfCyisn9HEIVIMTWZY7KoH7I7K+kkqMtuW8aVjTh
	 rC47fTc/wjNGDZgRSPP9HvdsJEIDL3ZkgCpF5ryGZY5sU9y9ivfvFEzuGU8GnZUD9fu0R
	 AjAN/2ajUcjeXwYTRdk9P/zt4zixEd2uilxbzaIeKRQ0awRM/mZwkAyZGu2+s6dCzAXN7
	 xv1RFvz2E5xRB2FE3GjV3nJC0g7AI/UCFoIcCM8PrxoqgLJ2FiHNKGoEWbG6ot1z+Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798700025;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TOHg+r3l21/HVbNP0qZbqfvRw5PILEySWOhlOffaQeU=;
	b=i9/jcW5w1ssXGF9Y3EINkIMAf3ucGNN2AMaIuYli2jH/vbNDu84vV9DcpFgluRunA/Vr
	 JR2xbLVLXryMZDiEniQqVlpd0kzf0ZHzhq7hvnhYTxptFT2N2mfPDoqEO9oE3NS1bFM7e
	 f0uxcrvqU8ugSmcpqXwttxh6tdgnH9E1tkQttuZR8a9aB7tk3rgLMJFX2oXs5OvE2/ZY9
	 J/u8HYozWXQVznaiyzl8KZ/hl1a9cx3L3K/lvb66dQivGDS/zp86rGxpgpyNc5fXknJKh
	 M+2vkExQWg8bP8G6QwC5U0+u5rmtX9ZOcWGOauBk5ak1YuszIAyZjqZ37eoJi0afG0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KvNhjgVn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D101606A31F
	for <linux-sound@vger.kernel.org>; Thu, 31 Dec 2026 06:53:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KvNhjgVn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE44E1F000DA;
	Thu, 31 Dec 2026 06:53:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798700025;
	bh=TOHg+r3l21/HVbNP0qZbqfvRw5PILEySWOhlOffaQeU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KvNhjgVn7GjKdlBBLEAI1qXkEOABX/VHzpwSOE1m6MIf4KhENeYbmjgJLDCvLfyC6
	 Zzqv+2E3OhgnihlpxKcvbNO/BqX2nmUt9Kk3eOUphDG1KMxfVNOxa2FkVY9yBnXuxL
	 76VkGN+JzEf+PmjdYBu8ofOL5mfR+N2F8e22rIhrM/RzeoOnyMS6EbtmhY6wqavlAk
	 /CNFCmTQ7gHiQfbOcX/5YIu+8kWQGqXMdo1BGK6xVGHP7Zhhfgow7T8Wf0lnmiFfg1
	 2fCB+AFBzxmtYcjUUQWjVlbQB0Q/KMAbBKqNPUeJYKuxcc6fdmJ8G9/UUHFIIdhGS7
	 xUmIng0vRS9bw==
Message-ID: <sashiko-outbox-293650@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: Speaker no sound on  HP Pavilion platform
Reply-To: sashiko-reviews@lists.linux.dev
To: Kailang <kailang@realtek.com>
Cc: =?utf-8?b?bGludXgtc291bmRAdmdlci5rZXJuZWwub3Jn?= <linux-sound@vger.kernel.org>
In-Reply-To: <1d649bdcca8a44d592668e49299e098b@realtek.com>
References: <1d649bdcca8a44d592668e49299e098b@realtek.com>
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
Date: Thu, 31 Dec 2026 06:53:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ALSA: hda/realtek: alc225_init() unconditionally clears COEF
  0x0d globally
--

commit 428970a330b578caf1cab0169cd83202ce01c246
Author: Kailang <kailang@realtek.com>

Speaker no sound on HP Pavilion platform

This patch adds a write clearing bits 3:2 of vendor COEF 0x0d at the end
of alc225_init() to unmute speakers on two HP Pavilion ALC295 platforms.

> diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek=
/alc269.c
> index 4c0da98cfe426..c7a93799dc582 100644
> --- a/sound/hda/codecs/realtek/alc269.c
> +++ b/sound/hda/codecs/realtek/alc269.c
> @@ -658,6 +658,7 @@ static void alc225_init(struct hda_codec *codec)
>  		alc_update_coef_idx(codec, 0x4a, 3 << 10, 0);
>  		alc_update_coefex_idx(codec, 0x57, 0x04, 0x0007, 0x4); /* Hight power =
*/
>  	}
> +	alc_update_coef_idx(codec, 0x0d, 3<<2, 0); /* speaker unmute */
>  }

[Severity: Medium]
Should clearing COEF 0x0d bits 3:2 be scoped to the affected HP Pavilion
machines rather than applied unconditionally in alc225_init()?

alc269_probe() uses alc225_init() for eight codec IDs across four families
(ALC215, ALC225, ALC245, and ALC287), and alc_init() runs it on probe and
resume on all OEM platforms.  ALC269_TYPE_ALC287 and ALC269_TYPE_ALC245
already diverge here by skipping alc285_hp_init().

Existing HP Pavilion ALC295 fixes for COEF 0x0d (such as
ALC295_FIXUP_HP_PAVILION_X360) use per-machine quirks in alc269_fixup_tbl.
Clearing these bits globally risks affecting other codec families or
non-HP boards, while the commit message only mentions two HP models.

If this global change is intentional and safe across all eight codecs, the
commit message should state that; otherwise, consider scoping it to quirk
entries in alc269_fixup_tbl or gating it by codec variant.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/1d649bdcca8a44d5926=
68e49299e098b@realtek.com?part=3D1
