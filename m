Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829668;
	b=n+Rlhs+EY3aESOr8wjMZWeCeUmi5BcGm8JcUFc6xRj5RvwDeES89aPR72RDzkQ4mS+mM
	 uaYHUHJ6Ip6BGBlshD84kkwJRdF+JJ8Kt2rVGqOOwy/e31RWxQNVvtbeWJLJkJXE2ZwTD
	 ynMhcBI6fytopcA7xiy9YGtjolnDFXVsE93Vekb/m9dUwgvehkWiQZK6oR48JiTsqMvxH
	 LkPiK3GXF8e5Am2kwgH+9NCg5TnVmk3ZKbPD8PVrPVZNkiMozFlfoido4fSJU7IznGeMc
	 rwnKdBQgGSYtT8TwilMcE5SW4sHzv75mzYF1Or6mNnYeNvqmFwfrOeq0Qd65I7M53dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829668;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=fnwAbQ5tfwD47Lxx+F/veX9i8nn+j0w8aS02HCpwFuA=;
	b=Vr3ltuD7GL5Q5YH7kxM+isDi/W29WJGsYR+KsYLOrJewm7Td15tCRc+iIHGAvJphMXPw
	 w6pDUavQxlW/PC8QLMPjvA7rQnF4J1bp5LRSEA8vrRVKE74jnSEmFpUgJgJ8l2GsajDX4
	 nw/a3B1fSA4vxX89Oy6LIKlfS/gF6a8kNxXOOxFsbOTWHXFVTQH63/tKhTB6b4h8Ij6rD
	 S+oq41qWK636hLD4TR/hsMFAEUr3z3ZLSQ4NeR02q/fU/N1gzgMKfqigzHk1u6NL/weup
	 C2SIiBiVbb92lclzddo6mdcUWyysfpwOm5JevUqtZKJeNkEoUqtfCbfp93HDIQxbuCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RqR69NUe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32F3D606A339;
	Wed,  9 Dec 2026 15:21:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RqR69NUe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B72A1F00A13;
	Wed,  9 Dec 2026 15:21:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829667;
	bh=fnwAbQ5tfwD47Lxx+F/veX9i8nn+j0w8aS02HCpwFuA=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=RqR69NUekLuFvnylrkIo5vIFIs9VJhulTd761HoHHoOmnZIjclAfKsbv3OBnknk0K
	 4UnVBy2B7iDQAn7oN9D5yxw1YYvtlmQbvUDs8fdu7JycR+DHj8HneMlNn5xKRZeMK6
	 pJbIDNRaphVM0kS2V/ztYS/RKNwZ+ouv90/XvS0zFFbgBxxmKBUqxqQ8Pp+paVAKxF
	 kZaPR8cQBNqxnAMIl1Kw3DhnWFdIiLYOde8Z2ntkapBX0gmMh61SQXeHPKos2v3iXa
	 gnBWsh8ZDI8I9gJuMfHrLmfQVx4uw5umNBAGGwy0wZmcsjvXgxpHVEWwXuQFP5njU9
	 rj9uWvHjMHmJA==
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3] ASoC: codecs: nau8310: implement return value in
 nau8310_dsp_fw_load()
From: Mark Brown <broonie@kernel.org>
To: Manuel Ebner <manuelebnerli@mailbox.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Neo Chang <YLCHANG2@nuvoton.com>, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261209134109.2381324-2-manuelebnerli@mailbox.org>
References: <20261209134109.2381324-2-manuelebnerli@mailbox.org>
Date: Wed, 09 Dec 2026 15:21:02 +0000
Message-Id: <179682966267.65207.6077854770324339490.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=612; i=broonie@kernel.org;
 h=from:subject:message-id; bh=T1OMTrxQzFVOGXAF8jurWmUL0VHRoocfDh7cL7Hgnjs=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIlCx8UrD3vbPxueWeywMSM364GO88Wrp1hdbTyqLj4X
 RXFB0yHOkpZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCR47EMf8Xj3nJvf2E/1ZTv
 RaDk3I67v3seff38uNRbyeKm+Yw37scZ/sd4Fi61OCG9g/t2yYq1ajzu/8LPf8j3WPAwWfX62rz
 DtdwA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> Relay return value of snd_soc_component_set_sysclk() and
> regmap_update_bits(). Reported by coccicheck.

> --- a/sound/soc/codecs/nau8310.c
> +++ b/sound/soc/codecs/nau8310.c
> @@ -1313,11 +1313,15 @@ static int nau8310_dsp_fw_load(struct nau8310 *nau8310)
>  {
>  	struct snd_soc_component *cp = snd_soc_dapm_to_component(nau8310->dapm);
>  
> -	snd_soc_component_set_sysclk(cp, NAU8310_CLK_ID_INT, 0, 0,
> +	ret = snd_soc_component_set_sysclk(cp, NAU8310_CLK_ID_INT, 0, 0,
>  		SND_SOC_CLOCK_IN);
> +	if (ret)
> +		return ret;

This also won't build.

-- 
Mark Brown <broonie@kernel.org>
