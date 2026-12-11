Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987649;
	b=tiRWcIOcXZLeTiUfibzBFQNUFJSp58VMZ/DE0NyLgJckjIKXEQDLMpbstRGF/2tLNdK8
	 fU8yakOxov3COUO4gcYTTbu4m9JkA5019dLVeLErLXQRBWWyA1c/nTZfYzXz2+sbBbJ9F
	 9QzasTd1JNl+ia6eB+zSqJJk7cPboD6KyPWxmNMFbNVJzc8qajR7Gv8J6PsLkF8orF+ZF
	 YHi6UMCVYqvj9CgeDnIt/96jzFJRTuRkSm8ek6Tu3jDhWDADYiOOO++1Li0uRZooq2Rzr
	 omT73mJEXev89Okhs6OhJnYlqGE/0uS/KyOGYafwES5wFloFA2iEVRJg7UkeiUtIpPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987649;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/8KbJwD5bN25UkoZcpT01RNWXeH4Q6mk8uh2dbK3t3U=;
	b=iEc56L58QWD/Knrts3MBeZ70NzaVOzoOM2RpPTYO9cPFqDVSqiqg/RzD+l3Kp1JA+UNv
	 2kn2zTZwhNe4LOUvRkRsrA92zUVJ4vUKV/pZH8xX1ENq87a2oo8oWAVLQ5eg3j3EfWiNA
	 bR4/gS4+3GDLLh4MwjAaPQWi4QpPzh+4FiPghlZOYvZal/i9wEiTd8xJgNT2ZBPN1osgx
	 Na9dJlyZStU2ruGjOpXfx2DpBa4sQsG2/ostCqz2SCwSZYTMHgyed5uj2453hdZ5cMml8
	 Hfz2UGIycI69c41nWyZ7uMfxxW1mIyXi139jHnG7ZZzO7EARj8UR7o5DbQyugtEGFLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SnWFbZ1y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68820606A32D
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 11:14:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SnWFbZ1y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F9391F00A04;
	Fri, 11 Dec 2026 11:14:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796987649;
	bh=/8KbJwD5bN25UkoZcpT01RNWXeH4Q6mk8uh2dbK3t3U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SnWFbZ1ymvz9QhwAPaSKBU4PX7xR7f5gfAIVH9jaCyjS35/qmQnrnn+iHg3Dkkef8
	 zGhlmpFTdMVkUeGS5Z6vYZv+g707qG+dNK14MSxxwqnDgY+9MZBvGiYH4omG5n66Gv
	 q8iaNZG6Jji3WM3lnoqZFd4CEXcuPWzvgFbwASHWBdNcH6VfX7qdqseY/o7NubIRrX
	 1OBKyHx1vY31bpxaQ2FHf/+XxOAAUvfxeR4gyhiW2cHtbwPNtj1/Z+cVUKLMsVdd+b
	 LMiqm5F37ovdc25BDdS6KwkEvBbojZ+GPapTXumsbUKgPvdF3nBxVBQo4utTowaGkd
	 Sutp9Cj0VF6og==
Message-ID: <sashiko-outbox-263238@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 06/15] ASoC: mediatek: mt8901: add channel merge support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Trevor Wu" <trevor.wu@mediatek.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261211100320.55882-7-trevor.wu@mediatek.com>
References: <20261211100320.55882-1-trevor.wu@mediatek.com>
 <20261211100320.55882-7-trevor.wu@mediatek.com>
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
Date: Fri, 11 Dec 2026 11:14:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: mediatek: mt8901: dead fields and triplicated layout in
  mt8901_afe_cm
--

commit bf4f7a55a092bc9fc09cd62ff569d30f312c7bc0
Author: Trevor Wu <trevor.wu@mediatek.com>

ASoC: mediatek: mt8901: add channel merge support

This commit starts the MT8901 AFE platform driver with sample rate timing
lookup and channel merge (CM) configuration and enable helpers for the
uplink memifs.

> diff --git a/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c b/sound/soc/media=
tek/mt8901/mt8901-afe-pcm.c
> new file mode 100644
> index 0000000000000..f82fa6ba233a2
> --- /dev/null
> +++ b/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c

[ ... ]

> +struct mt8901_afe_channel_merge {
> +	int id;
> +	int reg;
> +	unsigned int sel_shift;
> +	unsigned int sel_maskbit;
> +	unsigned int sel_default;
> +	unsigned int ch_num_shift;
> +	unsigned int ch_num_maskbit;
> +	unsigned int en_shift;
> +	unsigned int en_maskbit;
> +	unsigned int update_cnt_shift;
> +	unsigned int update_cnt_maskbit;
> +	unsigned int update_cnt_default;
> +	unsigned int domain_shift;
> +	unsigned int domain_maskbit;
> +	unsigned int fs_shift;
> +	unsigned int fs_maskbit;
> +	unsigned int output_mux_shift;
> +	unsigned int output_mux_maskbit;
> +};
> +
> +static const struct mt8901_afe_channel_merge
> +	mt8901_afe_cm[MT8901_AFE_CM_NUM] =3D {
> +	[MT8901_AFE_CM0] =3D {
> +		.id =3D MT8901_AFE_CM0,
> +		.reg =3D AFE_CM0_CON0,
> +		.sel_shift =3D 31,
> +		.sel_maskbit =3D 0x1,
> +		.sel_default =3D 0,
> +		.ch_num_shift =3D 2,
> +		.ch_num_maskbit =3D 0x1f,
> +		.en_shift =3D 0,
> +		.en_maskbit =3D 0x1,
> +		.update_cnt_shift =3D 16,
> +		.update_cnt_maskbit =3D 0x7fff,
> +		.update_cnt_default =3D 0x6,
> +		.domain_shift =3D 13,
> +		.domain_maskbit =3D 0x7,
> +		.fs_shift =3D 8,
> +		.fs_maskbit =3D 0x1f,
> +		.output_mux_shift =3D 7,
> +		.output_mux_maskbit =3D 0x1,
> +	},

[Severity: Low]
Does struct mt8901_afe_channel_merge need per-instance bitfield descriptors
and unused fields when all three CM blocks share the same register layout?

The id, update_cnt_default, output_mux_shift, and output_mux_maskbit fields
are never read anywhere (mt8901_afe_config_cm() derives update_cnt
dynamically).  All three mt8901_afe_cm[] entries also repeat the same
shift, maskbit, and default values and differ only in reg.

Shared register bitfield definitions with a register offset lookup (as in
mt8189 and mt8196) would remove the duplication, and mt8901_afe_config_cm()
could combine its five regmap_update_bits() calls to cm->reg into one.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211100320.5588=
2-1-trevor.wu@mediatek.com?part=3D6
