Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646628;
	b=vfstOGK4h+5iw995YGxb0nLEI5josc9/+5DqCsoGCKsvAS9rylvNQ6T1htPkG/iZPBAL
	 i9iV1QXdncXQD0QNOgG0Ld4IGf73xXY2iKtfvRrmoX/2xy22u9ico/CmxqrSHkWh0aopo
	 AxrlLza1Mw8jH5+DS0fHGroCiqFvlS5q8f79LnkQAc5uB5J1b0N+26r3rBgYrGMw2thth
	 6RzDcQgZPEwNlYr0G3IDI0lYayGiHJRNINSXq4p6mhmeutmtEWfEDUGdSQB1gaD1Q/n+S
	 KSqCJ5c601NAI7MwnNxG/LLyrL9WpbBK4q2CB03P3ThfFGZtGys+gMh9kgt/N7RMdtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646628;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=xJROqQ9c7y8Phbhg1yz+mLQ7YmvyPJ/h4XDOBGtbM1E=;
	b=PhQsO/BoeWd0DngVj9UDWu97GmLXCXHuJ0yHlxwOpi0r8YFdMpMEESJZZ7nTBU6t2HAM
	 F0Ue2b4BqefRzyTHhMjnsvctG/da3YJDRUrMITztBAujvui4fiWJ/0SbCKrbxWGdF5NxD
	 rJjRqUJ9sSdyvzGxpgJo+CgFGbRvuR14yZZ3Hecq7EI94DYgzSl9w3i3uBlgbd1QcxHZr
	 sC8W6si0kJJGaWEik9Emp5VmIpshv+3iHsyfHGCXryJ5wTFhlqXcyBDcxZktdUkpvKEMM
	 q3Irg5yy1FPxngaY5B4TyA1hiF0NgnhXoM2RQOMJCmA1qtABlBhrG8EM1pnhR2B+hMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j39xRcLt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36DA2606A321;
	Mon,  7 Dec 2026 12:30:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j39xRcLt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 418951F0093B;
	Mon,  7 Dec 2026 12:30:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796646627;
	bh=xJROqQ9c7y8Phbhg1yz+mLQ7YmvyPJ/h4XDOBGtbM1E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=j39xRcLtykchEby38KrmFlpfeYkBbx3Rec2qieXkg1fegpR2DSQ3FXuVINQlFt7cL
	 ZD/Pfce8iynWrJtFctqGh7bP0NUEsIOl48Ra8ocJ5FgDVngGHG7YSOYSkr25Ccsq1B
	 CdNNmoj1g/uUV/5uky+xNpwkEqWcTUo4IvWKH10+rJAP2YSlnFbdyJBE+goSOkyzQ1
	 H/uNoVEziyjW6oYdv40pGdtCdby8BnbyzxDE8dpBZ+BH9NXR6dI1ZEwnoOLjXPEOoA
	 DT3omqyJ6iU1OFxA8zIPjN4OEaisqH0Wp8bEonq33YOi7YxZU/86+r8oC2FgYuKZ4c
	 j4WvDCowEzygQ==
Date: Mon, 7 Dec 2026 12:30:23 +0000
From: Mark Brown <broonie@kernel.org>
To: Yige Jiang <yigejiang86@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] Revert "ASoC: cpcap: use the platform OF node setter"
Message-ID: <00293d5d-3cfd-47c2-a091-1f9fb21807ac@sirena.org.uk>
References: <20261204-cpcap-revert-7c77abb58d64-yigejiang86@gmail.com>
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
	protocol="application/pgp-signature"; boundary="jEagsOB9Zj1wM8CJ"
Content-Disposition: inline
In-Reply-To: <20261204-cpcap-revert-7c77abb58d64-yigejiang86@gmail.com>
X-Cookie: Mother Earth is not flat!


--jEagsOB9Zj1wM8CJ
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 07, 2026 at 04:46:24PM +0800, Yige Jiang wrote:
> This reverts commit df67373b0eec5a614b4139974e53f6b61181b47d.

Please submit patches using subject lines reflecting the style for the
subsystem, this makes it easier for people to identify relevant patches.
Look at what existing commits in the area you're changing are doing and
make sure your subject lines visually resemble what they're doing.
There's no need to resubmit to fix this alone.

Please include human readable descriptions of things like commits and
issues being discussed in e-mail in your mails, this makes them much
easier for humans to read especially when they have no internet access.
I do frequently catch up on my mail on flights or while otherwise
travelling so this is even more pressing for me than just being about
making things a bit easier to read.

--jEagsOB9Zj1wM8CJ
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsWpt4ACgkQJNaLcl1U
h9Bgrwf/WgnX4HnrhYzX/6xSwGCU+qYm93f0lnmIl/ysd0oSA+XB9IdQDQwdV9Wm
EkDmzNjfT+kp79IaZiyXbhBmBrDbAm2fCyASFIxhjdeLfNFPV29zLGTy7xGhjobg
Fe/wT+kI0QanMeuLThHYhJ6HD56T1TLFq76ntniVqDOSM+KXZfozpPj2XmzyswjC
8TE76UBUturkRN6zO9Am/CqV1Z6Y87JZ7Rx2m+ADzMHtXznEnltu1HlKoQy6gy3q
fpbNahiz4NdDagUdxMtO0NWr/Gv8fVA9qd7WpA49cqthPcNOJkDVUNsz6W9Jx7tX
/uHWt7npfqrqTqencIH2oDTRXznLog==
=UneB
-----END PGP SIGNATURE-----

--jEagsOB9Zj1wM8CJ--
