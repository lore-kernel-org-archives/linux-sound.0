Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738216;
	b=cy7bjxqpbKpT/gF3JcFy6BKO5Q0kYTAztdE94ramrBgoKQtVFV8koPHxVmpfMbRO9Kxt
	 JitCCBgUNUYyOFB9juKnoVzTJr/7LKWcCkYlUJQ6cp+x6ouWkieKsU1Zque8GS+GNLjTS
	 0bMyjDSBdOS/kuCaMBP36+23qjHC6Uz8PSEZqaKaOyGruwJE3aePIrpiXETJzkRygYm9V
	 eI2ntuzHAorYGSnaDj8OgwCcWbmEeGh1JanPW7hXEy52wDK20Nj8VRe7nl+ADCVrB3D2v
	 UL1IWnzgg0PIgBQ3dBQr5mEm/Npr6bHRDHCNXxwTrmNqoctLbhtWI/9+jO+wnINf3TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738216;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JP7C4oJ/MhLi6CZoZoIIskk+eLNZLblded+sclaMRQo=;
	b=TeEu2oUOn5OInBJz18fhUccuF9GzM3o/5SB/dBW2hvLpX0JoHvpQ/WrE9/S3AcwEDomk
	 taEmI0WU+6fgU2kZQJSpVDWL5w67vIWiZ7CHBOhD16praM7pC3oUAn/E7li2bvL0T7Dxk
	 JZqDOvM/zmtY75Pnqr42AE50EjMMcUL1kjCKSwT6zD3ziS3V3E1qa2FJLuzefIV2L0z9k
	 fq1QtjrRYdK1KfsokjxtsrAbhEc2kTMnWQEYO8iis8nh1l624NIQORJq5mRIqxSooN3ln
	 5VLMPGzF/qYNHWM9IEwPgv4SD3T8C9ShHwGqg7QkFPT1iI/X6f1PtpKsU1HQ7r/gZxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hf4wlKq4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 164E3606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 13:56:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hf4wlKq4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDFF61F00A04;
	Tue,  8 Dec 2026 13:56:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796738215;
	bh=JP7C4oJ/MhLi6CZoZoIIskk+eLNZLblded+sclaMRQo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Hf4wlKq4bOXgwKQhXs11vBcLqPjNpUkVSjw1QHWYd503sBP+WcF8gkx1fSkzLOKWb
	 wDWwLdD8qT5qfvm88Gb7K+V7ecdC7Mx4cLQmN6Mmw4ijDs7jxnWPmeleFa0V3RlZiS
	 goHZaZIe7Dq6hh3R9O/xqeAhqcaLP06bGzsJGINtMJCt6b+m7VGP9DOSlg25swKuXO
	 +gUc/7bRz5zOrMfpgGSjhBcjdb42WStRRMhglBvfzIVvbWqmmozIpgEzE0po5fhZR7
	 +e0XtnTRy2pg/vO5iL9UtCYtU4I2N2F+7dHqbuhRmV2F5PEVgKKqDb+Z7vZHTmDz7D
	 SXMNb8AYNMr0Q==
Message-ID: <sashiko-outbox-256686@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] ASoC: SDCA: add sdca_asoc_dai_is_pdm() helper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Srinivas Kandagatla" <srinivas.kandagatla@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261208134543.76920-2-srinivas.kandagatla@oss.qualcomm.com>
References: <20261208134543.76920-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261208134543.76920-2-srinivas.kandagatla@oss.qualcomm.com>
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
Date: Tue, 08 Dec 2026 13:56:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: SDCA: sdca_asoc.h uses bool without including
  linux/types.h
--

commit 8ddd7231b78c648f0a488e93195731883b140840
Author: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>

ASoC: SDCA: add sdca_asoc_dai_is_pdm() helper

This commit adds and exports sdca_asoc_dai_is_pdm() to check whether an ASoC
DAI is backed by a PDM SDCA terminal.

> diff --git a/include/sound/sdca_asoc.h b/include/sound/sdca_asoc.h
> index 599a72f335153..99c39b5944e3f 100644
> --- a/include/sound/sdca_asoc.h
> +++ b/include/sound/sdca_asoc.h
> @@ -112,4 +112,6 @@ int sdca_asoc_pde_poll_actual_ps(struct regmap *regma=
p,
>  				 int from_ps, int to_ps,
>  				 const struct sdca_pde_delay *pde_delays,
>  				 int num_delays);
> +bool sdca_asoc_dai_is_pdm(struct sdca_function_data *function,
> +			  struct snd_soc_dai *dai);
>  #endif // __SDCA_ASOC_H__

[Severity: Low]
Should include/sound/sdca_asoc.h include <linux/types.h> now that it uses
bool?  The header has no #include directives, and under -std=3Dgnu11 bool is
defined in linux/types.h, so standalone headercheck builds fail to compile.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208134543.7692=
0-1-srinivas.kandagatla@oss.qualcomm.com?part=3D1
