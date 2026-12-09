Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817123;
	b=kTV6sq+vho3n93T5li2gDkUHixkAhd/QlEce2m3aRd/zO94G1o79vB61WgjE3t76VO3d
	 M0SFLCMQrpG+eqsG58KvdBGOMzZg/qFENY4org4aX4mjKiX0Cjjzah3OGaWYvWc0fDQsI
	 B9YEAjwGiGGOXAIloNp7+GcKuZ/I6ACyXMeGmnpmUm1toOeHjwpfAh5S55FQOjfvZXxSc
	 ZjtZfWsACMAcXD0e2yirdjAf4Gz+cMaSoDlraibOMhTHft3YBu6yIRLxNLsMb1VKDqIH8
	 WIyJQ7su0tUyzIGxn30YtCM+wnigsLGeksDsHD7hWT59oUAl3sQXy9bwQyVNE6t/Vpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817123;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=cnrtAuGNR2CBdl46PVOUG6EZ0axN6a+7/weNPEzFc0o=;
	b=5NMDdSng1y1sYGnQTR8Sv6oOB5LLHGmc23XeZ//7/ZKMGPEyZgxrz/qZYpFoZSlIEYGT
	 V6sIkX/rzdtBkcOni8SLQE1w4Dn5Q0RCCyi3b4fzHly6K2T+XQbNcce8TnYsdfP+lkeDC
	 gYa5F+lwrtV5yppwqsQ1/ydon8IfKKfcEuH/4jsaFkSCSuw4yJVVDirRJsoj62pXFHZfk
	 a7XmmmkviSMtXr4OFaJA0X4ICAir8PtygzPDgRUa4m8uEGSw2bMYzyso/ZgTrPE014MaQ
	 9+AMxNI8AgzdE1zyxTjRZL+QE7Sfku6Bna56Ks9/V1G3RA4ZFxJJa2610SHTv+bh6mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="L2/tJW2a";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64007606A31D;
	Wed,  9 Dec 2026 11:52:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L2/tJW2a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D7511F00936;
	Wed,  9 Dec 2026 11:52:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796817123;
	bh=cnrtAuGNR2CBdl46PVOUG6EZ0axN6a+7/weNPEzFc0o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=L2/tJW2a7Gwdk+JGouNeiSy3YuqCvXKVG+C+L7uJBsKoNYXSzx4Qbp396vA1wLIOV
	 qGJvulFJMOUAxX5ZR+K7VsQEoeJghhxVZiPqQZQtnKlaw3oUhxHBBQgztbgD7JPt0a
	 9X7QCJRtOfuYQ37eUb4kKOsP1DpPVjzXrWphidiEe5QhnoZAs4xrKYCz/tjZQWfzLx
	 YhCkDrs69VhiHPrkYmelN4Bcq9vLPX/IpZ4CkuI2U90r02dkmAUyUDDO7yWdeotQwg
	 831OU1mc+R7NAjD6Sr7FDLmSI/D8Ucqkt+3kIziGiveGIAzLSpU+SFKFtRJDYg3lZr
	 GiI5+N8bL5ckQ==
Date: Wed, 9 Dec 2026 11:51:58 +0000
From: Mark Brown <broonie@kernel.org>
To: Bui Duc Phuc <phucduc.bui@gmail.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH 2/2] ASoC: codecs: msm8916-wcd-digital: Use
 devm_clk_get_enabled()
Message-ID: <6dd23314-8b50-447e-a8aa-1b3aac7bd841@sirena.org.uk>
References: <20261208111514.59108-1-phucduc.bui@gmail.com>
 <20261208111514.59108-3-phucduc.bui@gmail.com>
 <179674396735.6344.15699340291425522161.b4-review@b4>
 <CAABR9nGF6sz62W0AEOXq4Fuc589OUtZeSarB=J8RXNBNqzak-Q@mail.gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="4eFtUdTsyYF7L1uO"
Content-Disposition: inline
In-Reply-To: <CAABR9nGF6sz62W0AEOXq4Fuc589OUtZeSarB=J8RXNBNqzak-Q@mail.gmail.com>
X-Cookie: glibido:


--4eFtUdTsyYF7L1uO
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 09, 2026 at 12:34:13PM +0700, Bui Duc Phuc wrote:

>   A) Keep the current approach: struct msm8916_wcd_digital_priv stays,
>      but only holds mclk, with ahbclk becoming a local variable in
>      probe.

That sounds good.

--4eFtUdTsyYF7L1uO
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsZQN4ACgkQJNaLcl1U
h9DRKgf/Vx5Ptn5q5XW0Fj93qQeVDf8yA+rpZwKiLo46mguhbjiYMj1RvGn6OUzs
iZ1sUgCLtsAb2+sY9ChsnwKl88YuxRwx9bSLYl7ZVF4La36SfFFAM+Q9nb5xuCxi
kFEj0YcKRZWgQ/AcVQ/Xu1OAM7tm24IqgEQyb3/nJYL6we6UJcjdZUQgznf7+yQV
chZ06tzOg/sErY1ZuR5npozyXMp4IwaZKs7uJd4TgkyRD23lf7ycErX7JiLyX8/6
O2sUpqXRBrPmNJrTTNGH2jR+8ODyQprF2KCpQifMgL36kq69S2l7ldXtUQsZW4qD
GsKFso8yMLgFLTGBScx7HxzSpHuacw==
=K5HP
-----END PGP SIGNATURE-----

--4eFtUdTsyYF7L1uO--
