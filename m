Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796417198;
	b=gymQIX0U93DVT/kSyup96vtaZ+gzrJTuPNG+l52YmrZseeCnXJRNkKZZMTA/IFc/nbtT
	 MlanpYqyym5rfDvq66XJ495nPN7A0iBXC9kmULFwrl8KE+hkB+dwW4ou+m3SzQrkQ8AWF
	 pVOjSgLTupoiTWF3CIxSolWl5SUKA1XyjH4iw5qW0uLiK7/Wipv0X3L244nq9RXarmJOH
	 Gy7c894WG5p92+5yLg6TCSyAgAMO3xe0eSwABD/Vs7dR9Bsd9ZkFT9IGsgdyyqp9nc/xM
	 sarBB60UWnuR2O6XpupjS6LY1GAmMmAOW/lKzbyomvDOTrJjoWADTAi0B2l1Q0ZgsAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796417198;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=OP5wNz3+v1lWDz2YqlE5eQyNG9rPpFhlfN3oYvcUHR4=;
	b=azLPaf2nI94qFMDVEz/lSGupWeXeL7OasGDwg/pC5LUhZhebSxCbhkqQwNYMefTUB0cd
	 +jmhGowwsEL2Z6com3hxQaov6yNvGosn14yqUcZcpKqR57dSW+e0VTWB1au0T8ycxOTRc
	 htWZKuXHLi0xMtU7qZWAC+sb6OY/3GRDB8ZmGxUeT3JbkEKR12wbcPDG0/ZUNjF6NPOIn
	 U0fJRitV5RvErGmA/H0Ci1Hpq8NvJYAMA6Jknmpif9DZH2nu0cxBIehxwgqmmItPBCxPQ
	 XPusDPMIVkRcz1osml+Fw/T+cJVlWCSVgcNZtYuyoXQffx7r81Z1iePsX7XxsoyXwZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AiCI+cvx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D37D606A322
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 20:46:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AiCI+cvx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABF531F00936;
	Fri,  4 Dec 2026 20:46:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796417197;
	bh=OP5wNz3+v1lWDz2YqlE5eQyNG9rPpFhlfN3oYvcUHR4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AiCI+cvxLlzjfFQYdeyFyGlj1xuYzpXAUafKAYOTyYlIbFgylOqIN8KVHCDgFczvl
	 HvzU2IS8ewsfi9gUVZzJk3SLM7r2xeNxwJ5gQEqCr2pLVXvOLVX/IojAmNiM2eeu3H
	 RTBU9Z4UvfI0eYbVLlRoZPIYrYKz6WxjhF8HQ3T1YOAxwyuyFeaRVCy6NUrPgxtBx1
	 lGToi1jA5iZS7d+qe+O+WoADFaYCINfNHXtd6s/TUMa5D7ohk/5Xf4MPqoAfykr1BD
	 vKSwuem9QU8W7M2L3gJ5/Cq2b2U/ivXZi97KMeaSWovBEuzJ60eraB9QclmFM6FMD0
	 GQRFMm8Cli5lQ==
Message-ID: <sashiko-outbox-250638@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: hda/realtek: Fix woofers on Dell Inspiron 16 7640
 2-in-1
Reply-To: sashiko-reviews@lists.linux.dev
To: GitMcSwig <GitMcSwig@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261204-dell-7640-woofers-v1-1-4366d1074041@gmail.com>
References: <20261204-dell-7640-woofers-v1-1-4366d1074041@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 20:46:37 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ALSA: hda/realtek: Reused top-speaker quirk misroutes HP DAC
  and 4ch PCM
--

commit 97466209d0b2257a62e593e89931a383b174df4f
Author: GitMcSwig <GitMcSwig@gmail.com>

ALSA: hda/realtek: Fix woofers on Dell Inspiron 16 7640 2-in-1

This commit adds ALC295_FIXUP_DELL_TAS2781_I2C_TOP_SPK chaining
tas2781_fixup_tias_i2c() to ALC295_FIXUP_DELL_INSPIRON_TOP_SPEAKERS, and
switches the Dell Inspiron 16 7640 2-in-1 (1028:0c96) quirk to use it.

> diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek=
/alc269.c
> index a4b4333878896..f2d6fdd64630f 100644
> --- a/sound/hda/codecs/realtek/alc269.c
> +++ b/sound/hda/codecs/realtek/alc269.c

[ ... ]

> @@ -6312,6 +6313,12 @@ static const struct hda_fixup alc269_fixups[] =3D {
>  		.chained =3D true,
>  		.chain_id =3D ALC289_FIXUP_DUAL_SPK
>  	},
> +	[ALC295_FIXUP_DELL_TAS2781_I2C_TOP_SPK] =3D {
> +		.type =3D HDA_FIXUP_FUNC,
> +		.v.func =3D tas2781_fixup_tias_i2c,
> +		.chained =3D true,
> +		.chain_id =3D ALC295_FIXUP_DELL_INSPIRON_TOP_SPEAKERS
> +	},

[Severity: Medium]
Does chaining to ALC295_FIXUP_DELL_INSPIRON_TOP_SPEAKERS regress headphone
volume control and 4-channel playback routing?

alc295_fixup_dell_inspiron_top_speakers() puts woofer pin 0x17 (DAC 0x03)
at sequence 0 and main speaker pin 0x14 (DAC 0x02, shared with headphone
pin 0x21) at sequence 1:

sound/hda/codecs/realtek/alc269.c:alc295_fixup_dell_inspiron_top_speakers()=
 {
	static const struct hda_pintbl pincfgs[] =3D {
		{ 0x14, 0x90170151 },
		{ 0x17, 0x90170150 },
		{ }
	};
	static const hda_nid_t conn[] =3D { 0x02, 0x03 };
	static const hda_nid_t preferred_pairs[] =3D {
		0x14, 0x02,
		0x17, 0x03,
		0x21, 0x02,
		0
	};
    ...
}

In get_line_out_pfx(), the generic parser assumes a headphone pin without
its own volume control shares channel 0's DAC.  That exposes woofer DAC
0x03 as Front Playback Volume and the shared speaker/headphone DAC 0x02 as
Bass Speaker Playback Volume.

Standard PulseAudio and PipeWire headphone profiles disable Bass Speaker
volume while adjusting Front Playback Volume, muting headphones on DAC
0x02 (the same mismatch noted in alc285_fixup_thinkpad_x1_gen7()).

On 4-channel playback, snd_hda_multi_out_analog_prepare() sets up
hp_out_nid[0] (DAC 0x02) at channel offset 0, then the surrounds loop
overwrites nids[1] (also DAC 0x02) to offset 2, sending front channels to
the woofers and rear/LFE channels to both main speakers and headphones.

A dedicated fixup assigning pin 0x14 to sequence 0 (0x90170150) and pin
0x17 to sequence 1 (0x90170151) with the same preferred_dacs aligns main
speakers and headphones on primary DAC 0x02 and puts woofers on secondary
DAC 0x03.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-dell-7640-=
woofers-v1-1-4366d1074041@gmail.com?part=3D1
