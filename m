Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601521;
	b=NTud3VEUG6tYz0YtS7NDfhbcHZJBb81ywQM1l1mWmRRl5ijdtWaW0+vAIWTDq9HZTJuX
	 +7qG6dzGo5zV8UQonOBdieOSyzL960tX15BAQW048jtSVr1dgD42dJ74E+jsHecEdYFUj
	 A8F8tZTy0XYdt2HXJXseVhNO70Gf3nP5ieasncQUqBp+2dO/Fnp/l/jZbxZTqzKVwriln
	 fRupL3WKeOiS4pOrxjLCYn6K9fDY9giTkEp3gwLXIn2c9SapRzK5t0GujciW1g3+0HbnA
	 XluurFEeB+qB3XJ0mAxLX6XKAQVANupBr1fCBcMjKJnn/fzu5Z3isCBB4zTNvJ3rrJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601521;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LLi3yf5Hnhs6UfoIjoY03iIpFBoeZIsXvFR8QNglOhc=;
	b=K5OCUzDaXhPjBfY7A576+JzHk2VQVDi8lDczoTBhDD41l5k0xfD89X67pWL48Bxl97U3
	 j91i/OXuI1ygWnr62ztXMLaRkzYkkGi7/tfr7qZUSPtfYcsMuK1sqVzUtKHGAZ8PSbO+W
	 SGzGLy5EnVAn9nxCH34+PmbrlBgmfgCodOuEU/7QFV1OHRJ4iuTwwt4OxZCBjir6g0fc+
	 a/pTEpkIXc1hFevmVL28TXZ1WT8fYZXk+dKzBz/3T60RS5HN/HiwEl2dOsxL18r9cmCES
	 eKENutble/eadR4CGEqFvwZS2aBTP0oiKCJufyzTqTN1fCWT6NmHJDFCk4F8m2CqL4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gkgm2AVP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA1F6606A331
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 13:45:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gkgm2AVP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47DEC1F000DB;
	Fri, 18 Dec 2026 13:45:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797601521;
	bh=LLi3yf5Hnhs6UfoIjoY03iIpFBoeZIsXvFR8QNglOhc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Gkgm2AVPjUgX7jechQYMWUQPx4tejILFPCxLX5gXosLlW8vR+OmAZXm6D7VeTcqL8
	 iJy7QwP+Swbi/DcgmgjbcTf9IAz4YPCsnXdqcifu9DaVgOd1j7hvkV3tvN6UvN4CTy
	 RDVVPOrNkbhZQluH9Er6XVDMlXZaARGJJY6s8aY8hcCKofQzNtk2JAQ2VPMouvV7yf
	 w48/mYagGBaN0HBpcCOjhmDI0DqJSwnfWm0rYWoiWvPGL6gHGgv+jw7T/in5pkyp4T
	 kR77ZufrPHCsi20pgqa6JpaG30sd3n+Mm6RT83sGa1S1jgyqV/uYLmrxs7w60nDWoj
	 GfDAKg8SuevuQ==
Message-ID: <sashiko-outbox-277812@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] soundwire: dmi-quirks: Disable ghost rt711 on
 Lenovo Yoga Slim 7 14ILL10
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peter Ujfalusi" <peter.ujfalusi@linux.intel.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261218133856.28366-3-peter.ujfalusi@linux.intel.com>
References: <20261218133856.28366-1-peter.ujfalusi@linux.intel.com>
 <20261218133856.28366-3-peter.ujfalusi@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 13:45:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] soundwire: commit message cites non-existent SHA b2f7fdb7fb7c
--

commit 09b324e3eab243eeaa9d42890155e2b14265cd6e
Author: Peter Ujfalusi <peter.ujfalusi@linux.intel.com>

soundwire: dmi-quirks: Disable ghost rt711 on Lenovo Yoga Slim 7 14ILL10

This commit adds DMI quirk entries for Lenovo product names 83JX, 83MC,
and 83NM to disable a non-existent rt711 codec using the ghost_rt711
table.

> The same laptop also ships with the DMI product names 83MC and 83NM, see
> commit b2f7fdb7fb7c ("ASoC: Intel: sof_sdw: Fix DMI match for Lenovo
> 83JX, 83MC and 83NM").

[Severity: Low]
Should the cited commit be 17615e421611 ("ASoC: Intel: sof_sdw: Fix DMI
match for Lenovo 83JX, 83MC and 83NM")?  The cited commit id does not
exist in git history.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218133856.2836=
6-1-peter.ujfalusi@linux.intel.com?part=3D2
