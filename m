Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797118548;
	b=nvT44QmVSFq76/rXJuS15TJ34BaSj5ZJaqN8O7gP8OkwZ0DG7NMHxfU7dsdBFfRm7gRi
	 xh0PMeCX+8AiyfwdAY1265AbvolIh3Kj3o9s4NpLlc/bRmQfNv/gvZABzuxmUa0x8HU/h
	 CgBBn1DkDM3wpFmBpAOdOU517M2DIqx/dy3kOOhth21QeHBnRNExjaqAN8Dk2yDaWITZV
	 R1wBdGUaeW7sEhbPeLEUz02Vgoa/kpQoOSshG7OGa+g6I+gZ4LqFVI3vVCEjYQYi0yR28
	 VCZ1Gp4yyPFYK6MA/WyqyaVldTSR1hgKd7q9c6yAejwAtolIowhWwnq/Lc3tQN8tU6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797118548;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=gkx2po3wJNhT8bhX573yXiKMv2QpDHkEnLHum9YqBb0=;
	b=O0caMW3wPoDdGozf+q/a745h0cD7A9R2bpaeNVp9IhrEnu7vOwJ8jVxLgSPoakL7FIip
	 aM0gmYefLszerijbrRloU8VFzmF/ZI8TtTOmNDKlPF1meGleRbboW7KFC+6brFTFQFmgF
	 /Rw7SVmUcBnEqLhddgge8o8fs/Mth1sCERjaSUSFRyodwjp5jWqbW4EPl+kUJ6dx64IDM
	 spOYGQh08sKhVmCnyp+ASVIlFYTJbGYIK1IhPaaYeDGmjnnurpt/Dtv3DWyUmXiirxJyW
	 i1twwYov3mcrZpYjozHA7ppmeYX0wXu0Bp64KKx3Y+wlAV3oOXr9KtVGhN4huE6ez2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="iYrjwM/i";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4473D606A31A;
	Sat, 12 Dec 2026 23:35:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iYrjwM/i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DF581F00936;
	Sat, 12 Dec 2026 23:35:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797118547;
	bh=gkx2po3wJNhT8bhX573yXiKMv2QpDHkEnLHum9YqBb0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iYrjwM/ig3ijZ8vL6h/iF8I5Ejyy+1PkJ/LtkTkWC4Xvueu1FvAonasM0I68iDRDx
	 TnloGITC7a8rEtjaW9CMsQPNzYANyCvk5c2ubK63DgHwOEPLyt+hHhrLrFkkuDcFWT
	 QejlBYMGr3pjN0LbLn2s7Vr+lQAkK6doTW+AEJXsIuJECLd2wTOub9afhhrQHIgICy
	 5cev+HMfZ5Hl1RXqHQZ1F5L0v9qBzE8p3kfW0bseaJbb70owtFqDxEM4MQQZtwR0g+
	 1155GaIi13epQeTSKcmD5l50KwfkXiGgumBbbKepuq8ChkVyn3M5LunXf6b/VoBGNC
	 G67uDGyC/WheQ==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id 6207037E4C46; Sat, 12 Dec 2026 23:35:45 +0000 (GMT)
Date: Sat, 12 Dec 2026 23:35:45 +0000
From: Mark Brown <broonie@kernel.org>
To: Pavel Pisa <ppisa@pikron.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	Srinivas Kandagatla <srini@kernel.org>,
	David Heidelberg <david@ixit.cz>,
	Shen Xiaopeng <doloers@hotmail.com>, Takashi Iwai <tiwai@suse.de>,
	Lee Jones <lee@kernel.org>
Subject: Re: [PATCH v2] ASoC: codecs: wcd934x: correct
 wcd934x_slim_set_hw_params mapping
Message-ID: <3c4c2077-bcaa-4185-b7dd-9097de1ba2ad@sirena.org.uk>
References: <20261212163340.9419-1-ppisa@pikron.com>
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
	protocol="application/pgp-signature"; boundary="fJAF5Jf1Te4W57Xk"
Content-Disposition: inline
In-Reply-To: <20261212163340.9419-1-ppisa@pikron.com>
X-Cookie: snafu = Situation Normal All F%$*ed up


--fJAF5Jf1Te4W57Xk
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Sat, Dec 12, 2026 at 05:33:40PM +0100, Pavel Pisa wrote:
> The code ch->port directly for WCD934X_SLIM_PGD_RX_PORT_MULTI_CHNL_0
> indexing, but the logical RX port numbers are shifted
> by WCD934X_RX_START offset (16). The unrelated registers
> has been accessed by this mistake.

This doesn't apply against current code, please check and resend.

--fJAF5Jf1Te4W57Xk
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCax3aUQAKCRAv73Ows9A4
icAtAP9CZ1U4vPEeDJYRe/uoNNLazrntfPw+Fg0pGim7nq8ZpAD/YgtQszYJ1ljw
KUF51wtfj8t/eAHoxAmfuMyufN5r0wU=
=yE1I
-----END PGP SIGNATURE-----

--fJAF5Jf1Te4W57Xk--
