Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650308;
	b=u3R4iRU2JHU0SlWi5fn7tRtkS8PiiPoyk/7TSyFBwp1dnKi4NsjAVGjyJqO8O2SNH5pq
	 XbXmV5G05PvlGoTrkjE9y3Vi3Mbq5tIrcPoMuC3hhXZH4RNY/7750MNJhOc88Dk/5VtuA
	 TkPfKTJpHEBa/28bG2YDDPlWZ3XiTUJ7VzLm0/3D6xxyLVHbSm1QJX/0g7ZNKTvCuetDi
	 TT3slIM/gKNOeNmBv1AC0RUItjGW9xnOxN5/4j8yV1HThYflx5Qen6PG3wdQckYCai/BX
	 0JlocY/g3Y6Psa/8j3D3xcGd2NG9wTQ5UewnOZDeBKUvGSWTOdx8vjZQYa17EpekTxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650308;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=x2ZBWSCikbFpkvIqGSEJ4UA5IMFk1JPxkT+SCb3beXU=;
	b=AdMZLR/wC0WvL+AtQyKXxmjd+lc1zpk+qH+ZUqQ6oh/8AJ4YBTcOcib9lXmeOMwWUNaZ
	 C07t/UKzNtW/xxHyw1YS7WdeSk51WenO44r4ZGgNsJuy4yeK1O9pWn/yBeuD3qiS6m7fI
	 ON3JCL7oEd0vjsa0peniAkWwnhP76MajECIUO0SeDRPWWgUqd4asRB17EuKd1/ePQ8tZd
	 JCdbq9xY3mXXzbmJf+T6iwiHqv9v+dklgR1Oj0kTrFou616g8oiYMxcMC0qSApWNSAd6C
	 ip7KUqlYkTXibKnu9xA7lWBsPfc5DVrCRn42gs/Y/wczR7hZRfvsufrqTeuFX0geCrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A43s3k73;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C676606A31D;
	Mon,  7 Dec 2026 13:31:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A43s3k73
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBCE71F00936;
	Mon,  7 Dec 2026 13:31:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650307;
	bh=x2ZBWSCikbFpkvIqGSEJ4UA5IMFk1JPxkT+SCb3beXU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=A43s3k737autPQ26lNbQWpvM8wGFvrMF3pulsf9FMMiJbIPNGfUuEY0aB5D2S/rpM
	 HMwolxfqOb4ZyeWauXDFLKH/xVJV7Qn0zPCYmFec1jkLVGUPwIdwh3sj9YwaAELPjw
	 8M/yNJ1npg5ODG3GlN9bIS0uocZryWax9632S9VSdDSrlppMvrAeah4FxiXzmWyTGb
	 vjDiZJ4n1bvP9+wxZxdKPFFMrcaCiuW+JFAJQKf6qu8lVvjDZgwD2ELdiP6gPraw4r
	 2HUycHfNvUaPbXFxwpkFRMTm5rCncABSfVMdBjue2Idchf24b3S+IOz+CoGQrrHvSA
	 8sSxPeRWbrdNw==
Date: Mon, 7 Dec 2026 13:31:43 +0000
From: Mark Brown <broonie@kernel.org>
To: Wanhui Fu <fuwh1120@163.com>
Cc: tiwai@suse.com, kees+treewide@kernel.org, ajay.nandam@oss.qualcomm.com,
	srini@kernel.org, lgirdwood@gmail.com, perex@perex.cz,
	linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] ASoC: qdsp6: q6apm-dai: Close graph and free prtd on
 compr open error
Message-ID: <e4fafd65-ecef-43e4-a2cb-0b8b1a3e3185@sirena.org.uk>
References: <20261207070849.4113663-1-fuwh1120@163.com>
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
	protocol="application/pgp-signature"; boundary="NSUtad9h3RJk59gE"
Content-Disposition: inline
In-Reply-To: <20261207070849.4113663-1-fuwh1120@163.com>
X-Cookie: Mother Earth is not flat!


--NSUtad9h3RJk59gE
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 07, 2026 at 03:08:49PM +0800, Wanhui Fu wrote:
> In q6apm_dai_compr_open(), if snd_dma_alloc_pages() or
> q6apm_dai_scm_assign() fails, the opened graph and prtd are leaked
> because ASoC does not invoke the free callback for a failed open.

This doesn't apply against current code, please check and resend.

--NSUtad9h3RJk59gE
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsWtT4ACgkQJNaLcl1U
h9ARYQf7BNpJMrBddqtxiIOVK2gSIZZF8s51w7y5EX4D1DxcVcMO/2ZyjQnJQHBY
NfBVxQ6RWWm/kn0WBa/ra/PK4oxpH/xVQ/fr2jyLLnoJQumwGp/M4SM38JTdetUw
306me3FZ6dXe1d/o4/MXHH29ljsVF07Ws8aMlN1FBpAHugdUsJm499yl2lZnpTX4
VOOtwbr/USiA8CT2HRSz9MU5YRSGyzwLivuxU73EqTpH/RnFohnWG+ofht72kFo8
EbtQbrEHAOXtXYH6asd8lf1Dfw45/XhEQBK8iM/biygCyjDN1a2oDTTiAHr+qpeH
NtGhVew0bWoFVHvS2SjXAhqsNWvGpA==
=U2/4
-----END PGP SIGNATURE-----

--NSUtad9h3RJk59gE--
