Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913636;
	b=AYDhESYrHB8rh+RAK6i/xi92XFj+gMLm1M3+Q3I6M0bDuiitA4bbWFFP5vL80+kTH3eD
	 A9LsB0g/rLFLg1qpbDX9Fx91Wylz8PEmBkMfj2jIniDtAMYReSA8iXj8o3gb4ns9Zvzpr
	 3Jhz18CJWwuXoYErfG8WcuZFaqIAoWp1FwHOV7VFflWioOfcJwiGqFqFSdotIPd/l2zzK
	 1jyP46TiCfAEa5+6S49qRftEXejYhWG6Y9iKO9Z8E6Nao98qLkZDWAqE/yCwTgWktYs1d
	 ABGuLyTRenNUtnzEr/wnI3h4/NXZ8MKKdKla7hGQ1AvutzF1OlLLKb6CnlPFHmooPiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913636;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=rD9hZxAArdNlYCHs1eyvw0jAb+THMrhPRQbBqfy2gFU=;
	b=ozoMnGehx92gA91WYSSuOZiNqJuaE/rVgDtxNLlNuys2bPISyxnHuzmipPJSH5Z9VVn5
	 T5V0LqW2DRzqosaZvHIwH3LAQogvo/HOLd/raAdkqi3O0qxzSjjc9zk0Se+JW9KvWgiQw
	 3BReMqnLNcalUrcuNUZQWTOaYUdwLKkQpBvHUEVoefV3Fv1tAWEvdpSGWBlTWuRxLo7zS
	 9lMBbA9nIppVH23FoGCUVVqhyjwGVdCz//NslQ7p7CMgiTXednbYDZpnGw6DTl3A/I0om
	 +rbtdfOLeixxHg09/QSm4K9q8Vl0qezsv7JL05Nrf2m2w0CFMuVMPDF/v6KmELTUudw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ceIU7TIi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA617606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 14:40:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ceIU7TIi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0F1C1F0092B;
	Thu, 10 Dec 2026 14:40:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796913636;
	bh=rD9hZxAArdNlYCHs1eyvw0jAb+THMrhPRQbBqfy2gFU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ceIU7TIi80bQ0HqfQFIavl5QrLZdoipGJISNNLK5967cMvBahzm4bRjjA3BjVHOzw
	 UwZP/ZSZ/vMHodo/NzZsaQb2DXcQWXDLQMiqc4qU1iC9DIyl3tG98RNb29SKLaKKOf
	 sNfE7HvA3oezsNt0TQFVItx5k41Hpup4Dz4mKKMtVMK26TjrYQ7c06t4wlYidjPH81
	 vhHG7vFctr84mCI6y2rWCV/cqgt96ir5ybVhPw9tg4a9rOA7oL2ogbrjJR+oTQUsOc
	 LKQfYPPmVAc87JOp6qRB1Xg4+GylYEEYj64tBbbQZpgzhcvnoQhldrg6POmbhzSJgB
	 NVC/bM9u2vvGQ==
Date: Thu, 10 Dec 2026 14:40:31 +0000
From: Mark Brown <broonie@kernel.org>
To: Syh-Xiong <1850029304@qq.com>
Cc: lgirdwood@gmail.com, peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com, daniel.baluta@nxp.com,
	kai.vehmanen@linux.intel.com, pierre-louis.bossart@linux.dev,
	Vijendar.Mukunda@amd.com, perex@perex.cz, tiwai@suse.com,
	sound-open-firmware@alsa-project.org, linux-sound@vger.kernel.org
Subject: Re: [PATCH] soc/sof: Handle TOCTOU in sof_ipc4_bytes_ext_put
Message-ID: <0f6ec8c1-6df5-452a-8c24-a9b04aa13403@sirena.org.uk>
References: <tencent_DD2A72CDE30DAE440B13FD1D9F386E752508@qq.com>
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
	protocol="application/pgp-signature"; boundary="hyAClFftCFAhC7oI"
Content-Disposition: inline
In-Reply-To: <tencent_DD2A72CDE30DAE440B13FD1D9F386E752508@qq.com>
X-Cookie: You are as I am with You.


--hyAClFftCFAhC7oI
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Thu, Dec 10, 2026 at 10:36:41PM +0800, Syh-Xiong wrote:
> sof_ipc4_bytes_ext_put() validates the ABI header by copying it into a
> local struct and then copies the payload from the same user address with
> a second copy_from_user().  The validated header and the data that is
> actually handed to the firmware are therefore two independent reads of
> user memory and userspace can change the buffer in between.

Please submit patches using subject lines reflecting the style for the
subsystem, this makes it easier for people to identify relevant patches.
Look at what existing commits in the area you're changing are doing and
make sure your subject lines visually resemble what they're doing.

--hyAClFftCFAhC7oI
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsaud4ACgkQJNaLcl1U
h9DyGgf+Mq5NFh2NOYuIsWMPUeHSVNj4k3UYz63X2gg1U+r7KWq1IGzXuViKBPp2
hKVDTfmkJRzSdBh1h0Nf+1EElZzGAp7zu9DVptaGUl54BOu/018vrmkfk7rdG6ll
VB9CP6LsFjCoALRmr4RwTgCBzptgPwQtlsfYJ4FRCjhBUeUAJd2x2DEaRLjZfnab
6g/DAJ+aHYSEn36k9BocwrWPnGIFloeAkFyB/dnZCYau7F3QSv7Ovko+Fx7dOM6c
W9E6XLGfolzKPpN1WxQnPfJ7uhmP83ULgZIrK4BqIBa0RO1Eyu/Rx2idBElNEUP9
UufksDcmLxnDHRJya2WOj9EGFjZRFg==
=Lb6r
-----END PGP SIGNATURE-----

--hyAClFftCFAhC7oI--
