Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729656;
	b=LMdIS+INVZdBfdKB3a0KVcCvXL6wxRgnzwJ3Hw3vRGjBLIZ6jSLD3EM1sewz1k7/XzCW
	 84dRIZp0dwK4mMPLi4YEI6tFqLYZQZsDq5KimXQaOfdiUt83Zk6Y21GTvJ4yEHfcWAyHF
	 FWhG9+w3uV/nVsjyv4OWT+vBd3g39eQVcoenuRp2XBchbf1AOIb5Lhd5/SB0g+x13lJ/u
	 BvR69ZZYcXgKjRuNNAGA9qChcHgR8XK1sVXxEvrAIPqGxkpxoH7wvvSgNvDoIIluChGAk
	 fxANTUJ92pk6T3xc4neICgOEPJqDYXA7EFZ/VmX/j7N5BgSwZ1N1g1pZoopm89ocR9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729656;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=wOMwApWdTgenUKop6Utj3/4CrZwMhmsnee9CijS9TIg=;
	b=PZlLRlK+M14qqdJS6+i+O3d4RpvZw/6AISs8FybHmqGohKGMQdv7jsLlajHhAJ33iQBZ
	 BBFDZM+3mSZ5G4FrJH4EIsm9Q5E/1GBowPMqIKX5HD5jmDv/Oom0uL8fDV4peI3UXAJTa
	 Z9vjHo7QWnOADKdkZ1Ub6z2Wd7lzsag3XgYlbmkBtBabg63BavhfktZM/qB9ipsycI6ju
	 kIMpLCj00YEwF2lpx1APK3qC7VoxQOjpB6gpWmwGWroBtZJ7xafhZ4tEXDR6l97Zu43Wz
	 lv8sd+2gB5mLMtO8fznSioC1iipkSBy0fKDk2eU5i1KVZgE2S1DuEY922CQnGj/N6jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cELagRU9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD9A1606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 11:34:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cELagRU9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37DDC1F0092B;
	Tue,  8 Dec 2026 11:34:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796729656;
	bh=wOMwApWdTgenUKop6Utj3/4CrZwMhmsnee9CijS9TIg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cELagRU9XECqtIwtHvQ7BxU3s+brf4caa4h1vfHJPu5sg39Rq7gpW4vTrFrSrHgiG
	 wW0hG3EweeBknzkSg6j6uSam7ECRlGpBXqwfDlRKWdbnNHeMtpC8CnToG7przAMUNr
	 NzjDKCXhPlFxKav7dp+12ILMmbHz7i0drbPoffQuUuP6Egf1diJ91sT2BQm0l+vaP7
	 v48FqG9My2wpDNcjqfwZD7KP9LGB6HoozGIrfcoWucf+IBGAawkASitbpb7eUDncMj
	 r4gmwShrpiqSVhbh8OeBBejwlL8hJd6Y5Tuw44zL3hfpDPGBnqKdQ2tm1iJT+Ac5wX
	 4O4onw7lvuCOg==
Date: Tue, 8 Dec 2026 11:34:11 +0000
From: Mark Brown <broonie@kernel.org>
To: Qianghua Wang <qianghua.wang@senarytech.com>
Cc: linux-sound@vger.kernel.org, alsa-devel@alsa-project.org,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	Cezary Rojewski <cezary.rojewski@intel.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	Kai Vehmanen <kai.vehmanen@linux.intel.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	bo liu <bo.liu@senarytech.com>
Subject: Re: [PATCH v4 0/1] ASoC: factor Senary SDCA helpers out of sn624x
 (step 1)
Message-ID: <dd19f078-aa28-44a4-85c9-2c3e4e8d5df5@sirena.org.uk>
References: <20261208092132.764704-1-qianghua.wang@senarytech.com>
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
	protocol="application/pgp-signature"; boundary="uoWYpbCKafovikWf"
Content-Disposition: inline
In-Reply-To: <20261208092132.764704-1-qianghua.wang@senarytech.com>
X-Cookie: Vax Vobiscum


--uoWYpbCKafovikWf
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 08, 2026 at 05:21:31PM +0800, Qianghua Wang wrote:
> v4 respin per Mark Brown and Pierre-Louis Bossart: factor shared code out
> of the in-tree SN624x driver first, then add SN622x in a follow-up series.

Please don't send cover letters for single patches, if there is anything
that needs saying put it in the changelog of the patch or after the ---
if it's administrative stuff.  This reduces mail volume and ensures that=20
any important information is recorded in the changelog rather than being
lost.=20

--uoWYpbCKafovikWf
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsX6zIACgkQJNaLcl1U
h9AAvgf/flOU7Xz+9II4ECofdP6cBvc0HbvBJ2GgasTtg6jQwdb/JCkMT0HDg02/
jPM+NMua+PKygtnjFp8Mhq4iqWN+j72D1WvqNlVHF+aHwewPKe0q1thR8p2x6/LW
5vt5jnAVYJMECvPFbvhJhOGf0lLI3/zWIANF5F5U/7CW+N3wTSbnW+6DWHnDNvd+
zzi4DEV67bVcf7Z6/pABpjw1a6qKsd5SICp8l55zE1m+RF/hjFoUPbkUIApuqEpR
+fIFPTjCy96UWiHhD5HuJMRTrKheCC1Tq+f/YDjpQFjTXMppocjaVUH7n4LFgySK
rENT2AEaY28woKdriHpLAv2j4w3lNA==
=LEJ9
-----END PGP SIGNATURE-----

--uoWYpbCKafovikWf--
