Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040006;
	b=qMc3yIdkXKeEynIVoc1tgEPeqofRmKoxkBtjoZxIiVAb9RqgZm2+zUkfA2lvIhfVv128
	 r6blWK3kAfYNcnjcgIi7M9LtI4tX8UAsc1CwBwUx+c1HjZRI7P/K8mZM9SrQ5KBM1/h2T
	 wybSmhDCkPCsfciEmxGW0SkcKCJsbzw1iXsyuPvypp/xqXYhMs/yYeBoNr8e20KxGBlHT
	 tghuLDMuw+RoqW/mhTqc/9h9juuD84FAsmqRXmqGW0/MvyHoWPWBd/Xij8VWBfzcUaQMz
	 vF51PMQ7zXa6dnq0oGNPI5ID0lZEdHuqlNurrgkOxS4KyfSJXtZ6bYHUVGa+u2m3Z0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040006;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=3mZSozCv9/KXiX+i6GqAQd41DzWA6XIGrmre96hOIls=;
	b=uS2FiCMh9HqPTc3bkhYl3ftzr3w35LTKCViKLxhgAZDKLsLxW5vsc8m8DuiT8rAw2LYy
	 b8hwb6mW80n+Jqx2E9CPtbNEWFiDi+ekWq5jmdmxNz8xQZO7EG8++AX+QD2P62JBw7ua3
	 O9KbHIzltCRtBTxmNMeS3AuDb7/WZiCUnkkdjr3ylDtFh7V6qxzQlwkGQbwljoh4rifwA
	 fpPJF0weK/xqJLiNDeOf6wMrcE5Ytfg2ol6X2FTIE/0D3e2aIQSTlPr/iYdAhbtC4u6l0
	 3z7gJZL+CSgwDSQ8vDYwBQJkBUxNpS6hRYO8jaF/uifbr8h1pxv8n/e0WTH5Bi1zMLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P7KQHZ7w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2187B606A31C
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 12:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P7KQHZ7w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D9B51F0093B;
	Mon, 30 Nov 2026 12:00:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796040005;
	bh=3mZSozCv9/KXiX+i6GqAQd41DzWA6XIGrmre96hOIls=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=P7KQHZ7wJBO52g/IfQ3aIkuAbHlvPpaEXg30VoMf6v5+zAsgk/7YchFUS9Hd1CrJr
	 MUfB2QI4+fk0/tFqrPOxQLj35NDXO0qX9Rj0nvJo/AX83MhwQuzzyPrlGNmgFK2gsm
	 ISdqjIOZtxZ1QjhtKcLexEKwXVGg72XkkebipptagWPN2rGvtP3/jnUqD7PxiHrmoh
	 64la++mvar+wQpDsXAFCIA3zQH4rDBLR3FZWMsAAoVe6Zb1a7V0op5mWFvpUryb0TF
	 pTQivLjs+8Psg2keUhsT+Uq4AdctDsYp6cLNrSFDMGPe2GNGt2QhDiigu4DwxFJsFq
	 ubjWbdReBHKAw==
Date: Mon, 30 Nov 2026 12:00:00 +0000
From: Mark Brown <broonie@kernel.org>
To: Qianghua Wang <qianghua.wang@senarytech.com>
Cc: linux-sound@vger.kernel.org, alsa-devel@alsa-project.org,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	Cezary Rojewski <cezary.rojewski@intel.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	Bard Liao <yung-chuan.liao@linux.intel.com>,
	Kai Vehmanen <kai.vehmanen@linux.intel.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	bo liu <bo.liu@senarytech.com>
Subject: Re: [PATCH 0/1] ASoC: codecs: add SN622x SDCA SoundWire codec support
Message-ID: <b7bb3623-147c-4011-a358-a6c4f101abdb@sirena.org.uk>
References: <20261130081210.40316-1-qianghua.wang@senarytech.com>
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
	protocol="application/pgp-signature"; boundary="7r4BySQticsdB6GM"
Content-Disposition: inline
In-Reply-To: <20261130081210.40316-1-qianghua.wang@senarytech.com>
X-Cookie: The Moral Majority is neither.


--7r4BySQticsdB6GM
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 04:12:09PM +0800, Qianghua Wang wrote:
> To: Mark Brown <broonie@kernel.org>
> Cc: linux-sound@vger.kernel.org,
>     alsa-devel@alsa-project.org,
>     Liam Girdwood <lgirdwood@gmail.com>,
>     Jaroslav Kysela <perex@perex.cz>,
>     Takashi Iwai <tiwai@suse.com>,
>     Cezary Rojewski <cezary.rojewski@intel.com>,
>     Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
>     Bard Liao <yung-chuan.liao@linux.intel.com>,
>     Kai Vehmanen <kai.vehmanen@linux.intel.com>,
>     Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
>     bo liu <bo.liu@senarytech.com>
>=20
> This patch adds kernel support for the Senary SN6220/SN6224 family
> (SN622x) on Intel SOF + SoundWire platforms.

Please don't send cover letters for single patches, if there is anything
that needs saying put it in the changelog of the patch or after the ---
if it's administrative stuff.  This reduces mail volume and ensures that=20
any important information is recorded in the changelog rather than being
lost.=20

--7r4BySQticsdB6GM
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsNZUAACgkQJNaLcl1U
h9CEKwgAg0psy4ZXZExW+J1XizHYK5fIV7LoeliQTQU6gXIo0B7CBjvnhwcfXyfk
hvW3dxucYl67zLdBkDmhyezVCrGVhuvhHLzScLz2jagz85KTMF96pCDR/80ZOoox
1o6L4n8fdyWHzbxlSJ8JR7xz2JMQs+Zgz/wh2JbbUv+tZbk57xmWjT6Oe1/p1WlP
/lqDReEIXwZTZIgUDM/yI39CWofpnXH3+fyLMItjZqYv2obGiqld3QHPLfQU4vjQ
dQpGz7v6YcKytQelXuS6KByM66TNe1yhqNBQTATNy70DVHwB1PfTRzUvNH5zJV9C
kPUxMpxDao0X9jclaSdeX1yf7dmccw==
=bCv5
-----END PGP SIGNATURE-----

--7r4BySQticsdB6GM--
