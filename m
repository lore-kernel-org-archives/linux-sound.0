Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248892;
	b=Pm4rBZI8tGpYeN7PyUZnTU8Nph6liGkgFNwLcSxe3K+FptQEPdtC7w5Ymc2wdkyodWIa
	 QcDrN2ZmX4diN1jhlSQKnfLJ3y5TG5ixE0K9h0YHL+cbYmGwu/JQQqfbAlnEuEhJPsfce
	 6FJ9+UKp6pXzH5ZHc8Jxy8xCwBRw+TTfqDJkHci8H+HWttIE3IvBFtR5FvwpcmLH1nCdl
	 1bRAV31lDg4rCc6nw/J+PPN7um01Bfq0JL5MwDWTu7oyYxM0fc6eTXkY5BCu/TX2fzTZ3
	 rEIRwpNVolHXRQUPwqWVWlkyoP6/1ndOklo6uLfzhQ2tjx8WhxPNNEJTw8WPA9mFMmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248892;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=/UAOVP6hk/ipaMkRfEuvlxI4UV5WSX4Xd77KiQedn9E=;
	b=36iTbqil17t3BJ7ArkR6Lb+3O9eU2Zj4UfgqarsOWcGufAyO6GX2ARk2970Xzp6zulMy
	 U0U/p3Bvg6juPjOV5ozjSoFAJO2hYgczO9vFHmUYAHXOMAcbF3gcosXlwkKxHzw31Nzjg
	 LIH/VPXhegg0GbOhD8pAu3Oct/Mn2vS5F8TbprpaK/mQeb1C5ewvM3Z6/9AVvV2VxFHrg
	 IEH83N3pA8eGZMYIU0PTHUhWOPQ1qtlqg/BsK6xBT/mX3mOh3R6Ekesp7Rw9QDnIZ7mle
	 wdKGC7A35UNG59dRS28aT980Jx44LiGbb6GEiTNkLTMwajfM9nRsCWt86LQxRr7+32g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B+kk688e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23C58606A327;
	Mon, 14 Dec 2026 11:48:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B+kk688e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B0ED1F01564;
	Mon, 14 Dec 2026 11:48:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797248892;
	bh=/UAOVP6hk/ipaMkRfEuvlxI4UV5WSX4Xd77KiQedn9E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=B+kk688eR3xi1CV0cn78ABXTW9Ng//GfA8ws8w2sz8EeMiuzHNNJ23D0IP43+LIZD
	 oCoz0uD1aMM19RJQOPIxyODKt1M2i6MvalRuZGZLmsxq7PqW1hZNAEo4jyM7b2bMdy
	 S+ev5FApZitt7o3mLUVUZycSIoxo7GijD5F3xdOUox4A9BMXL8VSrX1FKLQchH1/7Y
	 vpl5TEk0Zm3QNaUuoAp42HCfhKK0RL+xwO5SYvWeAvdgV8wwyZDqw3ZX5S/QJN0Tte
	 RW4jY+3f+G3FukesBww6xpAbmDACSd4h/sMus+fYtXi9LrEkIIkzCOeGR8TOvqUxOB
	 LIWP9Kbt8JzYw==
Date: Mon, 14 Dec 2026 11:48:06 +0000
From: Mark Brown <broonie@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: Kiseok Jo <kiseok.jo@irondevice.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Subject: Re: [PATCH v2] ASoC: sma1307: unregister component in i2c remove
Message-ID: <65d8388f-68dd-4f55-b7c5-077fac95cb94@sirena.org.uk>
References: <20261212092910.2753319-1-haojiang@stu.pku.edu.cn>
 <20261213141618.3543611-1-haojiang@stu.pku.edu.cn>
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
	protocol="application/pgp-signature"; boundary="V+fqhK51bWc11Uei"
Content-Disposition: inline
In-Reply-To: <20261213141618.3543611-1-haojiang@stu.pku.edu.cn>
X-Cookie: You buttered your bread, now lie in it.


--V+fqhK51bWc11Uei
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Sun, Dec 13, 2026 at 10:16:18PM +0800, Hao Jiang wrote:
> sma1307_i2c_remove() only cancels the fault work and never unregisters the
> ASoC component.  The i2c core releases every devres entry attached to the
> client device right after ->remove() returns (devres_release_group() in

Please don't send new patches in reply to old patches or serieses, this
makes it harder for both people and tools to understand what is going
on - it can bury things in mailboxes and make it difficult to keep track
of what current patches are, both for the new patches and the old ones.

--V+fqhK51bWc11Uei
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEyBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsf13YACgkQJNaLcl1U
h9DhbAf4rC78y2NTMJSy3np+jbLlgtIYtK2qwYJEffY3tBVCKRo7rFyt4r1PD/r+
mgPIKaVQylzxG5rf9ej1rh6xGU78nNVNdF7XfT5LAW25rDiCa1mvb7ccLTAjEeLA
A/V3OzY4BeVtEfk3orJ3rfD/YNvPQHtMHB9U0MP3lkDTWkv0xqgGwrSnMsiwI0oF
wFpE2gXqnWV9QCIZwn5wWrF/XfEgw8GSDzZ434YgnmbWwdkV5bH7CTTKoeZgF4kR
+7ECv/DiQfKlLUj4XUg/gm53hr5VPeMId/YgD+IRlDP7qmPpesitU9HD9CNnyIO6
AztSfRVvbXe7nfjuPZzDGqxP3WVI
=3N99
-----END PGP SIGNATURE-----

--V+fqhK51bWc11Uei--
