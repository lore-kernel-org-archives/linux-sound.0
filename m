Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251997;
	b=yDPTHa+HPGmu9nJiiXCWyMmtZxb69RXoDc8yZqzpUkXJ0CMg7iE5Bz65blU8GpcVtxS3
	 v92jsViz62KBUJ0mNRL8LimsoiWo0r3CoxCzWsa/I6lBNLwRCeEJL3S2KPyveoOjfIax3
	 +ZHmbpyKLBl3ohPr1TA8RS708UYuNXakmaQIzrDK5a5KdNU+WWQPghn4Sp26L4Iwx2CMd
	 p9Oe0t816tDa1guLetGaAqsWGSURyN7vtZ88s4XCaM3nhmzsLxJ48EV0kQH862MqHbyjl
	 bt7wp0OWRUZ3HBf8Bcp6yyZwcYA/gGAC7B3UI4q1am6T/hm8VpQ0bRVHSjhYewkP7vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251997;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=/L8bY8W1PZa4p03PIJUv+D2WcnYIwXUAUx6v/+69r/s=;
	b=2485JPwxJL++0JSXK0jHoibR9c1U6p5TYxwQK/sHo8AghHxsYcsQV9J06D5uPD+RwFg3
	 2LIJrvT5O8kjx7HYBmuZGbNOlhrFk/phBF7RkHjySIgaCwcJsNp2xSjM1KKHUNm2Urx3x
	 2Sgls99FvvyqQpbtdEX8gplzjyamwaADriCbC2M4cdd43MXp9uHdNYJBWYYLZRSbORKAA
	 tYxjlXugL61zb8xAvonCA6Swd1kR4HVLj6nucodqOqtgsIIEi9jd5xBkczpEYA9IMNN3P
	 2YtE091anUtbhhvIvdj26evEU4zugSoZWPlYuqruT+sZskEJfhun6VuBwecfvQSsH/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mZS0cQMf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F5EA606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 12:39:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mZS0cQMf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B650F1F01563;
	Mon, 14 Dec 2026 12:39:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797251997;
	bh=/L8bY8W1PZa4p03PIJUv+D2WcnYIwXUAUx6v/+69r/s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mZS0cQMf14DYjt/65mOBSJf7XLlBZ62uDjnS3noizMHGmIq0pmFvcp0gsFj4Ly0Xx
	 CQiwjRVsYrAmUMyxXx/LSLkKkEQp+Mg5eyI6t6noqsRt5hz6G0K2Ml/fpr6/7HjrZm
	 sX/zLxvf7/kbEs6VZ5c/Pr6p5JTLipUYvfS79m/bksAVklcX9A1lxrwdRWSBvMVB/s
	 NLig9GCkfCFMf8vjncVSn5wmevUUYqwNvZfKJiFPFtLHM1kc4q4wJyzKlpfOEbaGCi
	 JQmfNfXYpep42NVDTkI6hn4s48mR3iXmw7Ft+R4KEAvGSAcQ69K/3Wy0tloAfPgby9
	 ogrA/Vv5GpS5w==
Date: Mon, 14 Dec 2026 12:39:52 +0000
From: Mark Brown <broonie@kernel.org>
To: Syh-Xiong <1850029304@qq.com>
Cc: lgirdwood@gmail.com, peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com, daniel.baluta@nxp.com,
	kai.vehmanen@linux.intel.com, pierre-louis.bossart@linux.dev,
	Vijendar.Mukunda@amd.com, perex@perex.cz, tiwai@suse.com,
	sound-open-firmware@alsa-project.org, linux-sound@vger.kernel.org
Subject: Re: [PATCH v4] ASoC: SOF: ipc4-control: Handle TOCTOU in
 sof_ipc4_bytes_ext_put()
Message-ID: <6426241f-c7b4-4c78-88fe-f950b409bb53@sirena.org.uk>
References: <tencent_1ADCD44BB2E416C62F5C031734FA5F3FE909@qq.com>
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
	protocol="application/pgp-signature"; boundary="cvt9TrIhjFFiqaWz"
Content-Disposition: inline
In-Reply-To: <tencent_1ADCD44BB2E416C62F5C031734FA5F3FE909@qq.com>
X-Cookie: You buttered your bread, now lie in it.


--cvt9TrIhjFFiqaWz
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 14, 2026 at 08:27:19PM +0800, Syh-Xiong wrote:
> The function validates the ABI header from one userspace read and then
> copies the payload from the same user pointer, so concurrent modification
> of the user buffer can make the copied data->size differ from the
> validated value. The unchecked size is later used as a length when sending
> the payload to the DSP, causing an out-of-bounds read of kernel memory.

You're sending multiple versions of this in an absurdly short time and
providing no inter-version changelogs explaining why.

--cvt9TrIhjFFiqaWz
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsf45cACgkQJNaLcl1U
h9B2dwf/Svu6BgO0ZBqXh+lo0x8LtneZF2YR/5UoxMlez8YolZ+WM1XWxkGS+Kfv
aqZcaW+5uHQp+18FJ3qNcq8yetWjMEkHlH89cpueXGGQwUlnvVUGoglbaNsQNooF
jxx6qEfrU90kF9mmTqBZTb407imVoK4Ug3vWZP+s/gTwd+BUfLyxH0UFB9stL6Hn
BDhvfE6EI3lqB+kLpQWNxeUhJsdsHLhcrZcd1vjQ7QFuhc8Wzj6v41MH83Ylci8n
e7DNpktYqRBfDfKVrti7hBulJ5jX7IGt9PoalIIfo5K6K846IgqBXxuhpConM7GL
barL5o/LYDQoWlQxu/2exbLrZtfL1Q==
=MD8Z
-----END PGP SIGNATURE-----

--cvt9TrIhjFFiqaWz--
