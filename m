Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798332366;
	b=X485dbBwRDz1OOp2tlEfaxud8zcdMQSTwvzUsIFZjr0ie6kBUs2A8djvQwwOqlBZKoPw
	 GjmJVcpBvGxXtlWpcgyA9WRgJWZq0WQJKVOZXAgSyqCm/TeMKKqOwzYcBrx2Q7yORe4FR
	 +678Pznir+ZCpGMU7rKW3tVgYkYr+/oNz9mKtsu6GxgIiTZpGZQ6qm3etF44yfpURZ+qF
	 djjSCpRKoO8/zgB1ErGCxbQwz1qsXy7Qoqw1HmWK+8SDZGBzfCq90bmGbe8GmN0RDqdSl
	 f2xAm2f4hb3VpErQHfGZTe5D8VWEYeRKMxfLb0a7X81eliLkKWk5xNPB2SCHgVaqkEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798332366;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TOq6oipj3M7E17tSGtKlQG7HGtB146/YJ9Q8QrLwsQg=;
	b=yeRLalHrW556+uzh0dTK7f86xViHEp4ssbYB70hsbDwhtX4GTmhcf8us9xqDTS8GQ5+R
	 TZRG6RDK8f4iREhO+1PaPOucaaLkMecacRyFsNk/wg7a3P9eIyPahdiN/sGFI5QFgSDit
	 KyNPidYuLEZgeLBOs07BEhdrzUTIuMqzrOna33JCRy4qEHs9m0DhS2SUQfos9GBYkGEjD
	 6ovbRVocoWbOvzDGkwbkOTP0HKKUp/PbcSorO29pJl+P+KSC8dys4wtU7GRSIT708IBqV
	 Ha18ByNmv1P/JgCd8xpVhD6soVHb41rq7KUzsszfbFb7KuYNTSMor70t/7Apb9nm0KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SFt16XHt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7BC9606A31A
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 00:46:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SFt16XHt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A6601F000DA;
	Sun, 27 Dec 2026 00:46:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798332366;
	bh=TOq6oipj3M7E17tSGtKlQG7HGtB146/YJ9Q8QrLwsQg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SFt16XHt4V11gmyTrubQRHb+eHxMkFH8UhqKCPpYyG+kFHTR40BV58M90OegoF/v9
	 Ub17PRoebdWYOc0sOTKyRQI/mnIaLzQraWikf+Bi/vxkPrArCuYhjAdGq4qxd6s5un
	 dAmsbgGzCtH0jirIOmAeizv/4/InIJzXOnnQEK80VnbJzlh8bSGzf+TGDWloLezP7r
	 ji7YDroRJebcOpOS/plAmkzNwJjwYrY9LyZDI9rnbcI6H2F67qHrPNcVsW4WCCAhYD
	 tluatpGLWc6GIYOwsaxodKOZncYe0SNzO9CA7oj7JjiKuE8FGtqeZbFArGuB/Z6CB2
	 WLr9yNs2mFwRg==
Message-ID: <sashiko-outbox-289301@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: hda/realtek: Fix speakers and mute LED on HP ENVY
 13-ad1xx
Reply-To: sashiko-reviews@lists.linux.dev
To: Superboy188 <2704706375@qq.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <tencent_F19FDFB95AF76282312A257932571DCCEF05@qq.com>
References: <tencent_F19FDFB95AF76282312A257932571DCCEF05@qq.com>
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
Date: Sun, 27 Dec 2026 00:46:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ALSA: hda/realtek: duplicate speaker pin seq swaps Speaker and
  Bass Speaker
--

commit f44f564ba9f48c493e9d7e2024c725291e97e7c3
Author: Superboy188 <2704706375@qq.com>

ALSA: hda/realtek: Fix speakers and mute LED on HP ENVY 13-ad1xx

This commit adds a quirk for the HP ENVY 13-ad1xx (103c:83a8) that
enables pin 0x14 (0x90170110) and chains ALC295_FIXUP_HP_X360 to
configure the four internal speakers and mute LED.

> diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek=
/alc269.c
> index 4c0da98cfe426..637d1d251e3b1 100644
> --- a/sound/hda/codecs/realtek/alc269.c
> +++ b/sound/hda/codecs/realtek/alc269.c

[ ... ]

> @@ -6063,6 +6064,15 @@ static const struct hda_fixup alc269_fixups[] =3D {
>  		.chained =3D true,
>  		.chain_id =3D ALC269_FIXUP_HP_MUTE_LED_MIC3
>  	},
> +	[ALC295_FIXUP_HP_ENVY_13_AD1XX] =3D {
> +		.type =3D HDA_FIXUP_PINS,
> +		.v.pins =3D (const struct hda_pintbl[]) {
> +			{ 0x14, 0x90170110 },
> +			{ }
> +		},
> +		.chained =3D true,
> +		.chain_id =3D ALC295_FIXUP_HP_X360
> +	},

[Severity: Low]
Does setting pin 0x14 to 0x90170110 collide with pin 0x17 in the chained
ALC295_FIXUP_HP_X360 fixup?

alc295_fixup_hp_top_speakers() in sound/hda/codecs/helpers/hp_x360.c also
sets pin 0x17 (bottom speakers) to 0x90170110, giving both pins association
1 and sequence 0.  sort_pins_by_sequence() then runs kernel heapsort
(sort() -> __sort_r()), which swaps the two equal-key entries.

As a result, get_line_out_pfx() assigns pin 0x17 to "Speaker" and pin 0x14
to "Bass Speaker", inverting the individual mixer switches relative to the
physical layout and relying on an unstable sort tie-break.  Giving the two
pins distinct sequence numbers would make the speaker ordering explicit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_F19FDFB95AF=
76282312A257932571DCCEF05@qq.com?part=3D1
