Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798687541;
	b=TeizeVrIAAW7eUURgARUX6f1ItGe9Fm9saWxCwFyzk2SrpRQ8eIhLqUgRElotdyaPrBC
	 a6awAEmCaPglND+Fner9NjJPwfq0AAYAuoJnXp0FSEKHv2RcqSVwPyO9x1aBOCCIjFNWk
	 aE7KhQyU5jaMgOoeNOFI5mGZBlRAMV0TmwxL+QyKi4dlqy6ou6rT87uhvIoo1Mhuik/OH
	 Jr1H/uG5ypJrDGbXn3bP7d2OMNOH01wesVMSfmFsFlLhjjIOlWfHLdUnt6c0upj08mUHQ
	 meTX8LiIO5ajDuKMfn186mBs9Fw488bTlAHgbON9oHNoot01K04PZiuDdqljnupx6IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798687541;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=W0dD7JQkEIzdFV16Hy9lLnPsjo+JUQ8xQbW1bNS+x1U=;
	b=NfavPCSNQzU+aKm8CVR+mn2x9dZ1ubbogHp4maFNsx2knkTq/9drrDOFubsZwYd4qwf2
	 pHzwckHLdgzWGkT8JJ6QT67nC2J6LWKAx2BFKM5zGCM7a6L2mCc0hbk4vAPvHCtYBbNFB
	 v1TwJEt95ecHBr3kEIOc0UpxB+Q4vYd6t9PPEQ8ZVauak8xwJYblwbnqoSVULQ0fLsIfq
	 A3FHlSLGGQcF5Czsb6EJk2G5HWY9bxR1hIwEkxvqVuhnKgm7xD/7guf/OxgYzBx5Gpg5a
	 dECUwcRv4XScYsHn1hZIhE7kkgWDMybatN9nk8ujdUl7gMssaC79nPeNU421i+D6s6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dyfP/j1T";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76525606A31F;
	Thu, 31 Dec 2026 03:25:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dyfP/j1T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEFCC1F000DA;
	Thu, 31 Dec 2026 03:25:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798687541;
	bh=W0dD7JQkEIzdFV16Hy9lLnPsjo+JUQ8xQbW1bNS+x1U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dyfP/j1TT6H39j7bq3tBHFJF/E4w8EkFWZQNE7iXnMG9kr/cjdamy4SBF2ul4RXRA
	 2Hu8xkmY7gHfv341J+cDGtALc2rdJx6IhmgFclM7Th7tOpvLsQPmRTypzqvQ6pZu4i
	 8h8E53K29saR2QcWfQpKX+FPQHM+JQyuI6FyH2sni+NUKwRkYAW1y6OfvrigB6QsgO
	 7tQmbH4CJicfaf504sV74pGmboGp2tJUIRifVDsSZnJ0l6sXjdbWhuU1STGGyZ4yKd
	 m+jkjKr3r/+TX2v3cOyGU1xJn1seEmL8XvXUKq2syjv14ejq0mfFG0fzVwrCd9bcpY
	 QuMJbGtmRhe+Q==
Message-ID: <sashiko-outbox-293531@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] ASoC: codecs: es8328: Allow arbitrary SYSCLK in
 consumer mode
Reply-To: sashiko-reviews@lists.linux.dev
To: phucduc.bui@gmail.com
Cc: devicetree@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231031705.261930-2-phucduc.bui@gmail.com>
References: <20261231031705.261930-1-phucduc.bui@gmail.com>
 <20261231031705.261930-2-phucduc.bui@gmail.com>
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
Date: Thu, 31 Dec 2026 03:25:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: es8328: es8328_set_sysclk() checks provider before
  es8328_set_dai_fmt()
--

commit fdde98343a6669c153500b6d8611ac3b61e3214d
Author: bui duc phuc <phucduc.bui@gmail.com>

ASoC: codecs: es8328: Allow arbitrary SYSCLK in consumer mode

This commit updates es8328_set_sysclk() to accept frequencies outside
the predefined MCLK tables when the codec is not in provider mode,
clearing sysclk_constraints and mclk_ratios instead of returning -EINVAL.

> diff --git a/sound/soc/codecs/es8328.c b/sound/soc/codecs/es8328.c
> index 554e0bd94d91a..91d69750d9109 100644
> --- a/sound/soc/codecs/es8328.c
> +++ b/sound/soc/codecs/es8328.c
> @@ -586,7 +586,11 @@ static int es8328_set_sysclk(struct snd_soc_dai *cod=
ec_dai,
>  		es8328->mclk_ratios =3D ratios_12288;
>  		break;
>  	default:
> -		return -EINVAL;
> +		if (es8328->provider)
> +			return -EINVAL;
> +		es8328->sysclk_constraints =3D NULL;
> +		es8328->mclk_ratios =3D NULL;
> +		break;
>  	}

[Severity: Medium]
Can es8328->provider still be false here when the link is actually in
provider mode?

During card init, snd_soc_card_init_pcm_runtime() calls
snd_soc_link_init() before snd_soc_runtime_set_dai_fmt().  Generic card
drivers invoke snd_soc_dai_set_sysclk() via simple_init_dai() in link
init, so es8328_set_sysclk() sees es8328->provider as false.

Because es8328_set_dai_fmt() does not re-validate the clock when enabling
provider mode, an unsupported SYSCLK is silently accepted with NULL
constraints.  Card init then succeeds and setup fails later in
es8328_hw_params() with a misleading "No MCLK configured" error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231031705.2619=
30-1-phucduc.bui@gmail.com?part=3D1
