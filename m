Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798674908;
	b=RGFnOo+VmBbUZP93A7fMyRWG4Up5kzX5ld5XRKN+D25DqIw07osDxiToT59Ikg4rLG21
	 hHNn3CaNaeXrxnLs2Tolc+llOBTsfMsNu6bDIYizJJ+cEf7XnICpxiwrM+sX0uYJMgKqy
	 AEwE97ObEH6lduXQLTJi5FDifsTwdIiEY1RMpy0l8bSSTVR2Ck5Q8XEM2Q5KSug8f4sdk
	 629jKAOuVnY1f+/qTJtisFA7C7lAp8qMgRXjnTTXB18Sgj3JWODtsXbRJYIAZGfI1LsYi
	 /qLludUEeGgAjmXjK8QXPZd5ODaLAK/MQCCDcql1mNarSXOq6cERfGrqamZ/tAdR19A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798674908;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=RtPfDOa05n01dNo+Zo/61h/Ci8qBwNPRIWsB1H1pAxs=;
	b=cTRjvM/Wa0S8b3u0yC8dbM1KGZATfgKUf0sbukoQfF6OP62rf21FrAkSdSZ6d8nfkRDl
	 JURdT+OxHklOWq/le+aAxZmTTbHP96GPUrL2eUwR53IsEB83IizjX4U8puM8y4V7UX7qB
	 wNtZXmFgSCTaT/SPsDx0euwxuIqax+dMFXftRAiUC76tLKFrJY0vxoMXIy0FQFvtxHnCB
	 TD+KWmnpn0hA0qKA71FBvEA1g31oe9v2XAVO03EadA2Ue5QTfX7Dbb/53OAmYRikheTj9
	 EEpDV4N67N3n89drVhlVSPkhGDs6So/owf+qh3/anxZr446uESZ2sT8oHQGJB93I8+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e7n2Aat7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94132606A683;
	Wed, 30 Dec 2026 23:55:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e7n2Aat7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D6C41F000DA;
	Wed, 30 Dec 2026 23:55:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798674908;
	bh=RtPfDOa05n01dNo+Zo/61h/Ci8qBwNPRIWsB1H1pAxs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=e7n2Aat7WVuVuMFUHk4I6es8njRl5TXXAhjivC+D94QaKK9sB28onm+WEOU5L6l+3
	 Au5IfWTnkFsVSuoBKkRHDV1KKuQ60PiRxTXMp8a0qv2ByB+9JTLvi5B0UmVyytDnTA
	 3DCGsLnDEQyibWiReT5qesInGcn54dWrNZmMaQB+s7CI5Zo/b7zpY/OLuHhQIu0HS+
	 gHVOu6WHFWDmPFwF/aUJLYCdwFG9mUXJ/3/2ahtC3wUvnf9YyVjm4QBfMdA+MsMp+2
	 9B4CEHvf06ED5eEktzSmrmUFmAqSUmyI9I9iAmkltBoqaajPPIENbgTxBuRCyzGJvU
	 lVedkymSq424Q==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id A22C1440B7BD; Wed, 30 Dec 2026 23:55:05 +0000 (GMT)
Date: Wed, 30 Dec 2026 23:55:05 +0000
From: Mark Brown <broonie@kernel.org>
To: Ricardo Castro <ricardo.castro@zoysoftware.com>
Cc: linux-sound@vger.kernel.org,
	Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ASoC: amd: yc: add HP Victus 15-fb3xxx quirk
Message-ID: <66112520-b9b7-48e7-b84a-edeb53fe75c6@sirena.org.uk>
References: <20261211154533.208852-1-ricardo.castro@zoysoftware.com>
 <sashiko-outbox-263897@kernel.org>
 <179700556694.290339.5545098438552350735@zoysoftware.com>
 <179867385832.533453.6118365839667214899@zoysoftware.com>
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
	protocol="application/pgp-signature"; boundary="PwNWTBgzYQ6hurbg"
Content-Disposition: inline
In-Reply-To: <179867385832.533453.6118365839667214899@zoysoftware.com>
X-Cookie: Phasers locked on target, Captain.


--PwNWTBgzYQ6hurbg
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 07:37:38PM -0400, Ricardo Castro wrote:
> Hi,
>=20
> Gentle ping on this, in case it fell through the cracks before the
> holidays.

Please don't send content free pings and please allow a reasonable time
for review.  People get busy, go on holiday, attend conferences and so=20
on so unless there is some reason for urgency (like critical bug fixes)
please allow at least a couple of weeks for review.  If there have been
review comments then people may be waiting for those to be addressed.

Sending content free pings adds to the mail volume (if they are seen at
all) which is often the problem and since they can't be reviewed
directly if something has gone wrong you'll have to resend the patches
anyway, so sending again is generally a better approach though there are
some other maintainers who like them - if in doubt look at how patches
for the subsystem are normally handled.

Please don't top post, reply in line with needed context.  This allows
readers to readily follow the flow of conversation and understand what
you are talking about and also helps ensure that everything in the
discussion is being addressed.

--PwNWTBgzYQ6hurbg
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCazWZ2QAKCRAv73Ows9A4
iZXLAP4gXXocGeBgKjDQkrz6K5+dQHJzwfjiPBCJxtNb1IQQ8QD/W7woZRE17ClU
2RFF8HOWsqitz+zC3HtD9E1ti/CJ5As=
=06dq
-----END PGP SIGNATURE-----

--PwNWTBgzYQ6hurbg--
