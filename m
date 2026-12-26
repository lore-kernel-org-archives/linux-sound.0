Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798316734;
	b=H/xY0tpMPMSlsyFDPt2CAEEXez0EgpSmV/Gq4X/65sxAPxP973N22gy3JHH3L/ks/Q+B
	 gjEWPg1BW1hgq8Ok3QRApTdjg/FJiZg2ulfZsI0aa3lnoRx2K8f0AqTXfVlYRES6sSYSe
	 8ZiW2XFVOAb6AKqRTgukqvrNUUXV8LmA7ysQi6B1DvYKtmHBnrFLFb1EvDZ6yV3t+3OkS
	 iYArDQG1cm7zhl+PVIgWy74+t8aSH9nUFRa/KfCuPt3c2045YkhqHqsEsP2Ijc4IFMKNI
	 Hy/GHFKndYnuEZ1HXIVmrlvsf14ffLlZwL9F78tFSkiJUwKV0SfhKScyFF29LZRfPkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798316734;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=ZPmv4LlawuJkRV1wgc1WxmFsBDa9I7a+uJi4LXpU5vw=;
	b=hll7iKPWnMOziy/YQUQr5v6RqRhiGvEMlegprnUYq2zuc6a+9vRffC46H182P7zUTeab
	 s2+lrZiWTEAVaAcCBbKh3ml1AfuaH2rh2h0zUHEQtHVB6PbfwmllP4Dc9vlIH2MJjun8Z
	 /hfA4CMCI6MNU6+SIiiUitsFM9wGz6CL7vkmvk7xHwkdgBG8720Wr6+sms17gPfYtaZiK
	 zGC9kE74i6dmgxHyahUnSaJVkWYjW7MKpRo9ZGPyEaMVidT26rtvl+uotjr1lGJF+aUXR
	 G9yq2BBVROAkJado1ZYy5y96e1N+JLgJwSVL0uprjwrC3v9O8pxOgZqUO900SuCMTdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cs+lDtWM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C730B606A31A;
	Sat, 26 Dec 2026 20:25:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cs+lDtWM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45E8F1F000D9;
	Sat, 26 Dec 2026 20:25:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798316734;
	bh=ZPmv4LlawuJkRV1wgc1WxmFsBDa9I7a+uJi4LXpU5vw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Cs+lDtWM12CDfsh8wb8bgsSnVR5avow00oR6z04AlloXmV3Ha0lAlSQrJLdzV0bFR
	 eFmH68AgK1YRyffDE9xog/1bT34O/07aHqbspDl0bW3kZzgeKjRSZ6VUvjO1f3SE7+
	 jjjJ8d2Om1BMDIJIySEzC96bDt4jbU7/FuwwHVUefCIIcrKpKE0z3UXs1wjxpRFV67
	 1Kdq1ZNU4AF9sczbJXa/YQLjouidMYC1tr2X6lw63g9p/gtcq2Tg9N6VUvZ+KFD/ou
	 Ly2QpedqrFxhYQ96JqvwSbZ+cXQ2i4wJ+mWcfDbCEoWd/h4ObCpBPfIrNutsxfKIiw
	 mwdJJLnXt2Edg==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id A92563EA55E6; Sat, 26 Dec 2026 20:25:31 +0000 (GMT)
Date: Sat, 26 Dec 2026 20:25:31 +0000
From: Mark Brown <broonie@kernel.org>
To: MuXian Chen <a18165943161@gmail.com>
Cc: Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
	Mario Limonciello <superm1@kernel.org>
Subject: Re: [PATCH v6 0/5] ASoC: amd: yc: do not bind the ACP when no DMIC
 is wired
Message-ID: <bcc89824-4e2b-4d84-abd2-666ae9526cf9@sirena.org.uk>
References: <CA+gYdc0ZKz6V2Tuojpj6Q1bMx+K=E94g-idgoEg+W0Age5gUog@mail.gmail.com>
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
	protocol="application/pgp-signature"; boundary="7fSe3Dhn/zG6eQmy"
Content-Disposition: inline
In-Reply-To: <CA+gYdc0ZKz6V2Tuojpj6Q1bMx+K=E94g-idgoEg+W0Age5gUog@mail.gmail.com>
X-Cookie: Phasers locked on target, Captain.


--7fSe3Dhn/zG6eQmy
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Fri, Dec 25, 2026 at 12:12:47AM -0800, MuXian Chen wrote:
> The ACP6x function is present on every Yellow Carp platform, including
> boards where nothing is wired behind it: no DMIC array, no I2S codec and
> no SoundWire peripheral.  Firmware does not say so.  The ACPI node
> carries no consumer description, and the _WOV method on some boards is a
> template that unconditionally returns 1, so the driver cannot tell
> "present" from "used".

This doesn't apply against current code, please check and resend.

--7fSe3Dhn/zG6eQmy
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCazAitgAKCRAv73Ows9A4
ibWaAQDw5sFtc+p4cGU0vpLC8hG+b93XZrKz+Y4+KudtW0RziwD/boWotZFjrGKZ
v8xjMQrqH3hP6byb9yZZHa4Uuqg4EQQ=
=q0fc
-----END PGP SIGNATURE-----

--7fSe3Dhn/zG6eQmy--
