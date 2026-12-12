Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072441;
	b=dHNsWHntT4nGyNljC1QBhYt3NYVCIKGMqEj/KPAsjmEJ9e+RUYA0Im+c3ZljgqAbFOOE
	 3zmoJqYA7cHsZ9KceXGiasQMgS1LPXImmZS9epQhMqfBp6b772T06k879j4Mm8VYwcrhJ
	 f6TMbvEGVB0smqKmCx7dTPx8X8Y3nLhgYGas5sxK/IW5obX6rm8r2OjKUnrcmW3NRtoLH
	 +V5Dx/k0PlxJNF53Y9DtlEtRjw7BFtZRqchQ5uuSzDOpGVMF/f9C9RsfiuV/dQHLqRCyC
	 QrswyBbYkh3dSfYZEnQPwalqJcY3RalsqeT+IVL3gZpA1At/07amtAz+W7gEDaZGzDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072441;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=jzg+d8K8uT47SdhnLN71At+2GwygVvThSLhtZ09e3MU=;
	b=N/3ZZLYX/WL/Vnl+t5tyEyEYyIk/eSqCBGSQGh/rLByKkT0K2W63FR8wgGlgAgUl+s3g
	 1ab9juMRvJpB6MyiRSAP6iVXQJQo9VJNKaoopITLOPLsJ27/cDSMxs61mb7QbkRgnLPNk
	 AZzeWFnBHVIvdDaKwzygb7NH072wWODs9kAfMlYj/q1Cum+69AHuosOc5tStpNxhwJTIv
	 hJtT91Sth8zsIxRP191NdevDv7cP5TKXzsgUlC6LbWRIoOp9e2IDQC6lPErfVdyK+956F
	 1haiDcr6f+qRjuvCD9HvBdxtlnueaYmbyvtXHn3LHls73NGdwixew26sR6sIu6vKskA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uk4lEd1w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1997F606A31A;
	Sat, 12 Dec 2026 10:47:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uk4lEd1w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0C2B1F01562;
	Sat, 12 Dec 2026 10:47:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797072440;
	bh=jzg+d8K8uT47SdhnLN71At+2GwygVvThSLhtZ09e3MU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Uk4lEd1wgNzwGgeYCv+70alLFrhqEH2ihrUgBouH9xfFHsCIyl6UfkK96ewhrskSK
	 rDn/N2Y71D7v2bgdcUnpP/upUEYXnBxem3zKA+1I9A9dx0I24EThKlaGxOmtlSYVfP
	 vTtcEa0NUnalFDskR4pSyCeSW8FCxbln4EWDJQe282MitNRizIEYpDEOyMmeb3THIn
	 yX8ZVZGT2Rq8m9v8C+oSth117FJy569u88l2EjJFsim35yCf+ZbItf4lPQAqaUR01V
	 uwVNItJIWwnyXLFDFxhp7oASwN/SUdQQAjGJFEfjCKwqXYcT6AEcOhHGpsrx600D9W
	 bD30A9ShKqS7A==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id BD65C37423F3; Sat, 12 Dec 2026 10:46:49 +0000 (GMT)
Date: Sat, 12 Dec 2026 10:46:49 +0000
From: Mark Brown <broonie@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ASoC: q6routing: unregister component before kfree
Message-ID: <f8bb807e-55bb-4ee7-ac13-43c7ceef0a31@sirena.org.uk>
References: <20261212093012.2753865-1-haojiang@stu.pku.edu.cn>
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
	protocol="application/pgp-signature"; boundary="mHCo24P/u383zK4s"
Content-Disposition: inline
In-Reply-To: <20261212093012.2753865-1-haojiang@stu.pku.edu.cn>
X-Cookie: snafu = Situation Normal All F%$*ed up


--mHCo24P/u383zK4s
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Sat, Dec 12, 2026 at 05:30:12PM +0800, Hao Jiang wrote:
> q6pcm_routing_remove() frees routing_data while the ASoC component that
> the same driver registered in probe() is still registered.  probe() ends
> with dev_set_drvdata(dev, routing_data) and

This doesn't apply against current code, please check and resend,

--mHCo24P/u383zK4s
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCax0mAQAKCRAv73Ows9A4
iXroAP9aEqhvEoqCI18yr6Kxy56Dc4ER0DHR+VtaIJurCFsI0wD+JU8A41X1gGe+
WNHXRAcfK2reRpxCWBSohrBRdvZ/8Ag=
=kcQh
-----END PGP SIGNATURE-----

--mHCo24P/u383zK4s--
