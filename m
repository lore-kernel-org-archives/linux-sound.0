Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737502;
	b=hDak0pRG4m4tNRT3eDddEmmqAJ9D3HE91ZQzBuOT1RUbW7UKkc6kftOCL9UcNLJWYLJS
	 Ak84dNYgW6j3EnSZvb8Sdo4/OUE6+nMbiLhQAEuxtbNVv7p9KKhE2aTEv4ljE6cOsrUxy
	 hUYmrkUocmQZ5OlW35/FiHj0C84jg8th4VARm97DTeGZ0Fag/QppVhklJTERXsykRJR1X
	 CxMNo/0/voJwB7yvBhjL7TBKo1p0iH3VKNZt35ApXICerfSMeLCWJ2xgw5N/C+GQmnJmO
	 zz3T0kt+GeMRA/5MN+hKWzP+4MpzRjalhZBQeinGAnYibZpIwx2sIsotR9dkb42IqwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737502;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=yNb94lxmrufmLOzc3g0JGG05dY+/E6f9VWQoEBAHreM=;
	b=qOTKybpcK8u+rZkejeG+66BoJu9tdZwDp8XKzgwKxeIlGiJZLw7K3vOC4kifM7oq0tZx
	 XHPJsm7y6QaYuyo5aG1ktsEu9GNjSI/LHCAaum98zGljwkcPeEt1R10cbgPpK6gdMREOg
	 thFH1EjteiVwq3H2FLoSDzhBg+zcSut4WECQwzxy33P+Rhc5eHdmrmOBVj4I4IGaBZlK7
	 n3dq9K+z8MX7QZoeAMdeDLswU3d19mrZU5NfyuW/redLJWjhnKlvDhfD6LBhr/sM8BdnJ
	 DHl7Kh3uh6VVUhaOfRZzypIvZyiZd8m+YAF3XW1Yyc8EC/Wblclg0uolKTFvw6glFOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d4+Fg8Qx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B5BE606A330;
	Tue,  8 Dec 2026 13:45:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d4+Fg8Qx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 244251F0092B;
	Tue,  8 Dec 2026 13:44:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796737502;
	bh=yNb94lxmrufmLOzc3g0JGG05dY+/E6f9VWQoEBAHreM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=d4+Fg8QxaUw0Wozb464KL+M27+M1N/pkdbLK3YgCDEz+VWEfpyceEYZP4KmmsWs7a
	 Lex1Zm6WnfcQQoYKSbpuPpJjSH5nI2nUGbiMFz6UzrWzrRe3wlUOMIaeO2dn2ryJx6
	 h9FC1U2h/cvMCe/qAU298DmvH8xNyzgNAlde3/ZL5ezovYLSAKLBnh5jEe+ruFW8yc
	 Ocpx3J2UBBt1BWHGSub+GHov1nGiQCE7lrd8+P62VWtsNt7mLJ3BptzenBA2ue4UQ2
	 iobGK+/AEsbPL71v09mQE7yB6LWu/MaAytm1uf3vm1dKNVq0ZlI3lg21j9zLAc5OuP
	 /ITVHqy/w0VvQ==
Date: Tue, 8 Dec 2026 13:44:56 +0000
From: Mark Brown <broonie@kernel.org>
To: Niranjan H Y <niranjan.hy@ti.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
	ckeepax@opensource.cirrus.com, lgirdwood@gmail.com, perex@perex.cz,
	tiwai@suse.com, cezary.rojewski@intel.com,
	peter.ujfalusi@linux.intel.com, yung-chuan.liao@linux.intel.com,
	kai.vehmanen@linux.intel.com, pierre-louis.bossart@linux.dev,
	baojun.xu@ti.com, shenghao-ding@ti.com, sandeepk@ti.com,
	v-hampiholi@ti.com
Subject: Re: [PATCH v2 1/2] ASoC: tac5xx2-sdw: add missing 2-byte registers
 to tac_sdca_mbq_size()
Message-ID: <a146b663-a57d-49c2-9b55-baed69f3a925@sirena.org.uk>
References: <20261208125316.1322-1-niranjan.hy@ti.com>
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
	protocol="application/pgp-signature"; boundary="oDV8zjmLGp1S6hgV"
Content-Disposition: inline
In-Reply-To: <20261208125316.1322-1-niranjan.hy@ti.com>
X-Cookie: Vax Vobiscum


--oDV8zjmLGp1S6hgV
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Tue, Dec 08, 2026 at 06:23:15PM +0530, Niranjan H Y wrote:
> SDCA Volume (sel=0x02), Gain (sel=0x0B), HorizontalBalance (sel=0x12),
> and VerticalBalance (sel=0x13) registers are 2-byte Q7.8 format.
> tac_sdca_mbq_size() was missing entries for several FU and PPU blocks,
> causing regmap to treat them as 1-byte.

v1 is already in CI and/or pushed.

--oDV8zjmLGp1S6hgV
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsYCdcACgkQJNaLcl1U
h9AWSQf/eJzvY+e9lIBrBY3eq3qLlo9rQ5tUiVgttb3Hn0VpzxxiRrnbDtgteWGb
fOD/GYHzDaRWy28fJDIg6dYHYrIN3mDnjYdlppT+494+FXIKSh8Sr7qFDurmfS22
CdHcZlVVbxSIGEibDZ3qFGc8GY6KtnAJma6LRh9QL6hrdxxTmA5ukfsDLbsk4u52
p3FjqCLuvrWE6/3gCYGnywr+qw/M/1XL/IAMeQCb9mRyFdZS0sj/++uXlbKD06G6
oyowbpmznQw9aCAhOO4u+jhm3hXsW8dEyiEIczygBDbIcp4IOjEOZuFeBw3JscKX
3ayeMQuFpytzGF+PgEl1ac1a5KTYOQ==
=Qz/Y
-----END PGP SIGNATURE-----

--oDV8zjmLGp1S6hgV--
