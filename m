Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796019520;
	b=1+eM1YFP3PsDEsuD3GXa+C8AjAvrqaxXYDd6aBZTFRGWER57YwiNgJmnZBJaJLOR9DHF
	 yzKEDVttl7v2pqe0UyfqMUxHUdZ7fGSthHUcXuGFDPf8UkXguIQm1gZtOYgyrrwxegik5
	 VtLmI6sREmcZCXoWeR9git2jU5FC780H1HO7GA594RFDQpTZM+D1GmBpk36dI4AOQxhxb
	 gMUCBrIhkkHOamop78tE8vbfiI36w5v+E/ogX0OCvdulDycqWpovGWGDDvv6lmm0aE+tO
	 mfoOXrDokus1roTPutKzXLsbKaLQvFvBLMu/5UlF+uOAAfqb1Ak2DMoEl35kMKAT1RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019520;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=2Bwb58OhXWT3+chx/E2vxe2PcbCshGbIzv9s92KHSz8=;
	b=Y6n1MbHQbG7659VuerHKrHRvIiW3p4uXTMZpmqpwKgneSRytk1PbXuUemi9NwU9Dl1NC
	 PDPO7gDGMTnIdAP7T79IOs3cLR7AcojuKJB6kLwVP/VrQvAC43W4TUTwDtHWs+S1I8Zdl
	 v26HXMzz9wBn3ZZj28tvExqOKdYlQOaxIK2xYNo1aCcHPda/XeHBimRY93MdM4myPrXv0
	 CKEoT3lTNiLojS1yZKiCsjsWvGc1yx+fLfhu5B6MaWBFa5cZi8/F+XPKt2lwuV1qNvfNf
	 X9v/xv3sqptZp+GU/wksaUXjQqoq8v4MP0c9xv6DyBTsmnetaSnWt6UsiIUQVlxRonw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOWdANYR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6660606A31C
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 06:18:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOWdANYR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BFDD1F00897;
	Mon, 30 Nov 2026 06:18:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796019520;
	bh=2Bwb58OhXWT3+chx/E2vxe2PcbCshGbIzv9s92KHSz8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cOWdANYRQV1sSj5gKx26hdNv2ceUKKOcmzBcnFJ8rU6FwXtx1d6HqMSiNvHxY5hLe
	 TcNEdIPTMXSi4SiBE/bATXM4ELpvX017EokfYZ/tQ4hk9iD5Uc9yEMhoLrVrmxmtvL
	 /nnhYlqGObQ/9MG41vb3xmp0eFqEEl6j5Pb6WH662lzmYy2541vciwARk43clXNrue
	 RbwUjuT7KMmiD03UqYVP1pPYNdxsRSzc0Ds96ow7ZnfddXjcCP3r8NTRb4swFsXTS5
	 vGTaZutH2Jg1AGb6rhXVZfJEryXnNcM9VW1Q+NjDZYc8Hei25/Yof+z4+oM30r/onm
	 Y/scEfPbOuNkg==
Message-ID: <sashiko-outbox-240437@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ASoC: tas2781: read TAS2573 status registers by
 entry length
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shenghao Ding" <shenghao-ding@ti.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261130060944.760-1-shenghao-ding@ti.com>
References: <20261130060944.760-1-shenghao-ding@ti.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 06:18:39 +0000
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
- [Medium] ASoC: tas2781: wrong 1-byte value offset in
  tas2573_status_get_common()
--

commit b7312ae4413018d2f0f76879de67e7c18a9d032d
Author: Shenghao Ding <shenghao-ding@ti.com>

ASoC: tas2781: read TAS2573 status registers by entry length

This commit replaces the plain register address arrays for TAS2573 status
controls with entry descriptors that specify each register's access width.

> diff --git a/sound/soc/codecs/tas2781-i2c.c b/sound/soc/codecs/tas2781-i2=
c.c
> index 2dbbd13f5e814..f59be9d7ac313 100644
> --- a/sound/soc/codecs/tas2781-i2c.c
> +++ b/sound/soc/codecs/tas2781-i2c.c
[ ... ]
> @@ -1565,40 +1566,45 @@ static int tas2573_status_get_common(struct snd_k=
control *kcontrol,
[ ... ]
>  	for (j =3D 0; j < priv->ndev; j++) {
>  		dst[i++] =3D j;
> -		dst[i++] =3D 0;
> -		dst[i++] =3D 0;
> -		dst[i++] =3D 0;
> -
> -		rc =3D tasdevice_dev_read(priv, j, map->regs[0], &val);
> -		if (rc < 0)
> -			dev_err(priv->dev,
> -				"chn %d %s[0] rd err =3D %d\n",
> -				j, map->tag, rc);
> -		else
> -			dst[i++] =3D val;
> -
> -		for (k =3D 1; k < map->nregs; k++, i +=3D 4) {
> -			rc =3D tasdevice_dev_bulk_read(priv, j, map->regs[k],
> -						     &dst[i], 4);
> -			if (rc < 0)
> -				dev_err(priv->dev,
> -					"chn %d %s[%u] bulk_rd err =3D %d\n",
> -					j, map->tag, k, rc);
> +		for (k =3D 0; k < map->nentries; k++, i +=3D 4) {
> +			dst[i] =3D 0;
> +			dst[i + 1] =3D 0;
> +			dst[i + 2] =3D 0;
> +			dst[i + 3] =3D 0;
> +
> +			if (map->entries[k].val_len =3D=3D 4) {
> +				rc =3D tasdevice_dev_bulk_read(priv, j,
> +					map->entries[k].reg,  &dst[i], 4);
> +				if (rc < 0)
> +					dev_err(priv->dev,
> +						"chn %d %s[%u] bulk_read err =3D %d\n",
> +						j, map->tag, k, rc);
> +			} else {
> +				rc =3D tasdevice_dev_read(priv, j,
> +					map->entries[k].reg, &val);
> +				if (!rc)
> +					dst[i] =3D val;

[Severity: Medium]
Should the single-byte read branch write to dst[i + 3] instead of dst[i]?
Previously i was post-incremented three times while zeroing the leading
bytes, so val was placed in the fourth byte ({0, 0, 0, val}); writing
dst[i] =3D val changes the 4-byte slot layout returned to userspace to
{val, 0, 0, 0}.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130060944.760-=
1-shenghao-ding@ti.com?part=3D1
