Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302128;
	b=R4IwfGjjMDgzoGEQLbpwyYN/9WnjkCNpFKSCB/v5P8O0aj3bkT937b0Cw0jaPi3IECnb
	 7ZAFMyr1rhd2ArvhUMD8JetV/maH9UZ8Y3fZOWzioeSVEljO55upQZkJ2NH6o2p2aYUAE
	 Nw7mXfh3A6uASqupoR9ODNxvObPJXl85piAf0JMj4zHtJdcoXS67PttuU1nhJdyj6hprd
	 HrYI6aHCbT6zx0CGLEZ5CRDfNnRIfM81fUthiMDuTUSLhYU3UM+vLXyMmgL1p9gbv8xNU
	 DocBhAn9UKnUHw0TeVhVlrpE6GCqGU/l8eGUKr8TNeeXG6EvYIZdo1MMQ6uedPmAUuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302128;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=dt4tqVCy6oMoCPX+neWl0p688qCYurcrXvCD9hDvYw0=;
	b=kgkCp/wOxWyR9TOFHEA+9OmZgJTxuyAZnSA7Pfkxq7RfS51rioDQ8rirGErn1iEpOUe6
	 pJX1bu5DVo7f8utj70LOAvr29x/61zJy/kX5i4qPZEYorSU+5pXto2zgwfMDfe4Z649F2
	 kmGJJfSo3USKUa5CHW2o5PRq2Vn74a2Y37QtOkRcpGnhsjlgjsVDguQXAbO+ygV/bk68X
	 zCETXchUse27ylZpHcQvubjucwAuQlMUTCGLBGNra8MqzgPiEiDzV9WW2ZJDy/j0neZjr
	 G6ALe8vVNKoWUMRFoEI/CWeecvnsutTGSnBLhE+eksBow8K2RmGH9BdzSsjGMVttldA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bHeXlhAO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C4DA606A32C;
	Thu,  3 Dec 2026 12:48:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bHeXlhAO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 069731F000C1;
	Thu,  3 Dec 2026 12:48:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796302127;
	bh=dt4tqVCy6oMoCPX+neWl0p688qCYurcrXvCD9hDvYw0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bHeXlhAOpyJBU/L4/fx90c3GFgyFolIBoRM49Hf5fjT81hZKXIJoxiIVGrz41Xu8g
	 8YGbOSDd26/Iln4eetjPgJw1zEdqFzuvhygDO3mRZkQGR2aLEGblMHNAxY+ZBfZ50O
	 dqNdKushYjVFvPl443PTeIcem/781HB759nm5uo3fktcAVGvp5YWO08X9qnxpi6nj7
	 BdX+LTvOv0CKB05TAj0BDIq9WspKU9Joi4KOKRyWFT3hMrB2lHsEfUa19cPY3R8Nhm
	 wCNAYUiJRY1nIL//c8s5l/mNEJ9Z4g9JmK8fQDrAebOcfc8i71boMz8uTi/4/YvFYs
	 2aqL70ZWOQkNg==
Date: Thu, 3 Dec 2026 12:48:43 +0000
From: Mark Brown <broonie@kernel.org>
To: MuXian Chen <a18165943161@gmail.com>
Cc: Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
	Mario Limonciello <superm1@kernel.org>
Subject: Re: [PATCH v3 0/5] ASoC: amd: yc: do not bind the ACP when no DMIC
 is wired
Message-ID: <b476b2ba-8efa-4cb3-8f60-6083400892ac@sirena.org.uk>
References: <CA+gYdc1KpQwGfyd6zftf++yTSu3uQxdqCt4rh7vua9OKQR=RVA@mail.gmail.com>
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
	protocol="application/pgp-signature"; boundary="M0zN1QRVotLwE6+V"
Content-Disposition: inline
In-Reply-To: <CA+gYdc1KpQwGfyd6zftf++yTSu3uQxdqCt4rh7vua9OKQR=RVA@mail.gmail.com>
X-Cookie: Great minds run in great circles.


--M0zN1QRVotLwE6+V
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Thu, Dec 03, 2026 at 04:11:55AM -0800, MuXian Chen wrote:
> The ACP6x function is present on every Yellow Carp platform, including
> boards where nothing is wired behind it: no DMIC array, no I2S codec and
> no SoundWire peripheral.  Firmware does not say so.  The ACPI node
> carries no consumer description, and the _WOV method on some boards is a
> template that unconditionally returns 1, so the driver cannot tell
> "present" from "used".

This does not apply against current code, please check and resend.

--M0zN1QRVotLwE6+V
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsRZSoACgkQJNaLcl1U
h9AjAwf/fs1PT2l6X8XXxux3ZFpZkSUKou5TZ9omdEzCnzYubQ8IeI+jb9Z2wjVx
499dJDtUZn8a5v1mIz0+mOtqKsPw2bRSceJ7hqhd/m18tLli7iw39hKF4CBpp+iT
fihsk3hHYy+NW1291rZDjkMygRlQDcgDK6DhmoFlAeXMojr8qiJQb3lG2VUgm8p1
i9TkSg2rORWt9JMhMzsOKfmglWKUu8c8gvLsdZSQFY2feu1alEfEfYQtaU+l/qdD
wS9KmRfO5E/jc2ZSBS9H4BZ5Lf4yXcKCjGXUhufs5RvnPwgi72IOeeS7CSIeOK67
MjYLhnkffUw4jpxZ74YaYEohdcpi1A==
=XDGO
-----END PGP SIGNATURE-----

--M0zN1QRVotLwE6+V--
