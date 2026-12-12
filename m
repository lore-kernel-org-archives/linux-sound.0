Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797118443;
	b=V298T3ie2pyhnUuYDUjvVaxoQ4ltr0Xa8CoF+CbruVLdo3m1mZwiKvkq+ghn5b28CwOT
	 9jXa+SozrLu9v2sS5eI0Ao6XqmwpuCZfWhDCbJJXqjKFVcKpZO5sU1pW1r6NVNXpaS+kY
	 Z1O+mdSo80OvgSSwxKi2vCbjOkKO6mWDPVyo+2EGL4I7Y9zuoZmFsW/vgbyn+4kRzmfrL
	 SUEFnoJTy8X8Ap8RLfv34OTghpCFOy6/81GNad6CJv2CTeCOsBbuN/0/Pq7fUyIBqGDnc
	 Q/LqGjX7QVNW7ffXhLIFMl4tTaYj+wSMGUBCmQdZLgLZ1JyLkGtjkPSUlWVObyRRaNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797118443;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=I+QXKyR6OoHTLvwytZlrBcXhPG0a5enmusAzcvIMP88=;
	b=mZb5qT/wWQJ47zk+D0YOET2tG6A8cQUF5oofNuGHhg/4qRgO+2RveQLRlI5MblJDNsS/
	 4yRJodzgVJvKVJkcDQqptbiKOyh5XaxbBvB3QavdGz6EEHlQfh1rgWrGHbcEMKRo1Xogp
	 AZdU00+nqaxmbZrWvuzO8La0dtK4F2/BqZdTCsamYKGekejB85Jj38fnPI1Ng0F7bkpZR
	 klAfORXdUMNcspCdA4lT7aBGxM6TTGiWPJ5hBRb/JsNBxEy7ixC89OV7qUqmkTVLJZxSE
	 Lp88vl0+3WBroBn2rJIqhQwTopW3e4eO3kqXYf7Q1HmW5euheWKUtdyZQnaHdIn3VlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MU5CbNLN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91963606A31A;
	Sat, 12 Dec 2026 23:34:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MU5CbNLN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA8BC1F00936;
	Sat, 12 Dec 2026 23:34:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797118443;
	bh=I+QXKyR6OoHTLvwytZlrBcXhPG0a5enmusAzcvIMP88=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MU5CbNLNl7UKMWfgZi7PJQTfV0yxYy6uIBhJsu+trj6wdZJWLKT4896U1FafzYirP
	 rYB3vdG6bK8BDBke2u999CJOGY8if3Via7z88V6rl2IxwU/K84yrdU96djgDmCxxUj
	 m3Y1PJZSnnOKrJOCgf+WqAlm8noZ3RpPadY+chKEQk7pfgFwiHmgKEIKeyOyRPyB0L
	 0mGkk2H/C2uQA3rfONwIXHbhLy7J+2Yctvo2BkdxRVPxQmp2QbNBR/0HNNKN2MI/NO
	 Rt4Eolo8PxakCJuispPhZc+8oEZ8Z0sECfB/gc++ZZehlZm6W+IfD1yVsqqpR73CFm
	 iHYr2jRs06Gnw==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id D478B37CB5F7; Sat, 12 Dec 2026 23:34:00 +0000 (GMT)
Date: Sat, 12 Dec 2026 23:34:00 +0000
From: Mark Brown <broonie@kernel.org>
To: David Heidelberg <david@ixit.cz>
Cc: Pavel Pisa <ppisa@pikron.com>, linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Srinivas Kandagatla <srini@kernel.org>,
	Shen Xiaopeng <doloers@hotmail.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Takashi Iwai <tiwai@suse.de>, Lee Jones <lee@kernel.org>
Subject: Re: [PATCH v2] ASoC: codecs: wcd934x: correct
 wcd934x_slim_set_hw_params mapping
Message-ID: <b4b7de4c-1584-46d9-9af3-6f55499b955f@sirena.org.uk>
References: <20261212163340.9419-1-ppisa@pikron.com>
 <a4859da5-419c-4594-bbb8-b22d583f3f65@ixit.cz>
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
	protocol="application/pgp-signature"; boundary="3xhMX9VD8YNUJnmi"
Content-Disposition: inline
In-Reply-To: <a4859da5-419c-4594-bbb8-b22d583f3f65@ixit.cz>
X-Cookie: snafu = Situation Normal All F%$*ed up


--3xhMX9VD8YNUJnmi
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Sat, Dec 12, 2026 at 07:57:46PM +0100, David Heidelberg wrote:
> On 12/12/2026 17:33, Pavel Pisa wrote:
> > The code ch->port directly for WCD934X_SLIM_PGD_RX_PORT_MULTI_CHNL_0
> > indexing, but the logical RX port numbers are shifted

Please delete unneeded context from mails when replying.  Doing this
makes it much easier to find your reply in the message, helping ensure
it won't be missed by people scrolling through the irrelevant quoted
material.

--3xhMX9VD8YNUJnmi
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCax3Z6AAKCRAv73Ows9A4
iW0DAP9xIu93dhoIenztcsMT+s3WA8SgkazkfAxSgnlk/qOSfgEAxjWNYAYWtd5I
UsnDqq/2FIrLuCUCjNQBMpih+f9riQg=
=Js3j
-----END PGP SIGNATURE-----

--3xhMX9VD8YNUJnmi--
