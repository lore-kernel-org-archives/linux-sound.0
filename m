Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798672018;
	b=VWk1rNcNDOfAIcsX+/GvVNID3ICeGLG/JfcPmbIsPkK2j1FcgenOZH4ItBI8Qj2lrqE8
	 cgjzA3FQXH6DPSXhcpXHcHDkwKrhqZcDviu3iRzmpjucuZgAxrqKEROmq2d0PP+bxUBxO
	 B4ue4U0w/o521s0m8ufUQrA1DUoPdnB05+jlWz020DANTR3CcuiLg7kRSL8F+bXq/uDcW
	 kE9EBrGm3MpQ7S8+j7M05gjYqTy/Wldw97lFK48VMTOmPLe8VaAk9PSTiV5iyoX8Y84An
	 1NM4giZ5J3Di1Xe5O+EpU8p+8h2Ylwje+mbiBbAbPPZdiqN57KBE3PQPVXMcg0gCPCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798672018;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=UiLNU84BWiGE0vHAZEc4ab5FNHZPTtn6NfS7B2wnSew=;
	b=J6/kDwXxeYLjjDfrN3sQaboh6N1CYbGyEx1jp7+CeNNvDabRLp5+W1Nx3yrziqq5lTcT
	 BcxDd1OLHnDemNoxWv9LrwBMU7eSLqqBxn665y+6bUDzwWDojDiu36JbQ1Jvjkr80YUDa
	 3V4JsL6lEFFxKe3ma1MKrT4LZ3mYv9L37pIYRL1n3swrNVTsSYTwz3koPcfMuuJEGnGVI
	 z0bf6FBU5m+c1OkJiSeHC4xcbY7GJwvD8O3ZFtIaKlozqNCpBM6W17xiTrqEEB6uQhkUZ
	 ZHzVCO6CF8fOKxdVUICC//OBlVKSRwcpd2hKldEZGs80+8EdM69m42YqtXDa7dMxa/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DpbZQvEf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEF70606A31F;
	Wed, 30 Dec 2026 23:06:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DpbZQvEf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D13C1F000DA;
	Wed, 30 Dec 2026 23:06:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798672018;
	bh=UiLNU84BWiGE0vHAZEc4ab5FNHZPTtn6NfS7B2wnSew=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DpbZQvEfODM16n8vWvcvd8wz9sGBsNSy4OMeQhVpoQojio79Jeor1WDujbPi9hasF
	 ZKX/JvwNgQVZP/mK6d7lF243gBzSh2gzXYi09MzQOc+NKgHW+zZdsecYm5QiNVObka
	 w8poB/lgM3sSx7lNzD4PWA7srbhIg8suGIVHYVbdcjL1Bd8/ixvFxqs3GW/1m1dmqr
	 WCPKdIa8EC4vnrwFrmidV9WNsAM9WPc99yBxO0RS/rtd0lb4DPrb4+WdZS8UCsgmy3
	 qFSVwNQtTZuYlu3BbmMSWqCYc6y5sby55kAo0tzmkuiXc3iWdXtkhNdriZiCgDg1pi
	 FBC2ygEw0TtAA==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id 915CC43F078A; Wed, 30 Dec 2026 23:06:55 +0000 (GMT)
Date: Wed, 30 Dec 2026 23:06:54 +0000
From: Mark Brown <broonie@kernel.org>
To: Yongyin Meng <mengslwyts@gmail.com>
Cc: srini@kernel.org, lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com,
	linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] ASoC: codecs: lpass-va-macro: add SM8750 compatible
Message-ID: <3daa4337-d35d-44a3-a249-f231725ce113@sirena.org.uk>
References: <CAGutVTOu+eLrzYbnUBkqb05-C5YL-QV75OOy27p42k91YrKSPg@mail.gmail.com>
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
	protocol="application/pgp-signature"; boundary="cQmAy/Wq6FcDLGcW"
Content-Disposition: inline
In-Reply-To: <CAGutVTOu+eLrzYbnUBkqb05-C5YL-QV75OOy27p42k91YrKSPg@mail.gmail.com>
X-Cookie: Phasers locked on target, Captain.


--cQmAy/Wq6FcDLGcW
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 09:04:17AM -0800, Yongyin Meng wrote:
> SM8750 describes the VA macro with:
>=20
>   compatible =3D "qcom,sm8750-lpass-va-macro",
>                "qcom,sm8550-lpass-va-macro";

This doesn't apply against current code, please check and resend.

--cQmAy/Wq6FcDLGcW
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCazWOjgAKCRAv73Ows9A4
ieIUAP9yMXEzcneRkz1WkK3VZlXdyKKvgVcAl/XME9l96Rgz/gEAhkbXV203Tb8s
ipfr3EvJ+WuOPo6l02ALP7l4Hlx4RQc=
=KDI8
-----END PGP SIGNATURE-----

--cQmAy/Wq6FcDLGcW--
