Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135681;
	b=pJ01HbQodwkswae5bZ8EwXnZ6LTMTBtbUfvFRAQPCwj75fSNL8EwKo/BfWAKYNg/TdJF
	 182dkq8Go0W/bTKDaACA0ZKLOsbkGL6GBkA0pLOedDN/ko0UNIivZsPc26rIn5oDGjOC6
	 EFWhK6Md8StBPPNFhnanznoAc+QmxdTx14o6o/05pWRAVvLbWP7Ybi0YuD1LBrh1w5DBs
	 KwKySG1zS14A97mdi5L1hoprjiEYP5pJGPZE8YJAryfFEpZJwTMviUm+9THDMR4XPJIeq
	 igU8TPA4Rm7x+7dbfKT3i086N0KV5gSTcWn7vz4c0kbFxhwyL9cY/GTPLrHacIZCrSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135681;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=yGPqS1hVn0Z9or7d1Mw527AO79p8J8EDG7aeOVguRpk=;
	b=AJ14YnlU+BGxBMAw0NfJ3wohGlP6khREUGraz/Og8iyrMxWaVfjXcbJIHMhk4OM0WnM6
	 Qb+1xpSCeJHzr2a0/xWwcoQRr2KPnts9rDcfQ/3smDOsiWcgMlQwjqLYiwTFskzOnanNd
	 00LLdkhn0BwAI7iQegZ6/lOccPbHJswKoalAjOF8F5b0J3oR/E/fe4uPWZJBb4zyoparf
	 1Nm0+Vsi0TzPJ9ruLi0BSSbZltdAtopcQzu825JPzLK5JzMTmAAdtygO/M/N/wp4lXNHx
	 rnYA/Ezzn7aL/niGLDXPIMiUYAe/KYltmLSD/UJX0c9EY0Xj4+uCd396CZczbpCl2uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fvmrZOPN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7FA0606A32E;
	Tue,  1 Dec 2026 14:34:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fvmrZOPN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB7211F000C1;
	Tue,  1 Dec 2026 14:34:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796135680;
	bh=yGPqS1hVn0Z9or7d1Mw527AO79p8J8EDG7aeOVguRpk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fvmrZOPNSp6+FopfkzvY//t1rmxQdCrFSYs/J2vk0Mgmaf3TIPknKF0gcazT4WHwv
	 sRTuhdX5HoAYAp3siqUlwHGweyg7Cvo/zQx+6FS/HXuYgSwH6fJJP3s0/1yYsM8LQM
	 y7nJdAqHeZ60/sbnywGj0GYrpE2djy5ylEkU4iNgOHpSitQ5FlBkLtIFREO7QDOFlq
	 ESkWuKICGBkEwG7ixugUXsw2C6FsiATR22Gdtckch5yEKpc5FB2AGigOnwIi5q+PNB
	 psbAB3pDTbvqRSYdhp+himV7EEWlVqtrXyWh1e5xhZV0fhzZ9hvctm0Dm9ou7R7h+L
	 NIuc6u0HeNlAw==
Date: Tue, 1 Dec 2026 14:34:35 +0000
From: Mark Brown <broonie@kernel.org>
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
Cc: srini@kernel.org, lgirdwood@gmail.com, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org,
	linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/3] dt-bindings: sound: qcom,sm8250: document widgets
Message-ID: <a5939937-5e59-4541-bebd-a3e0bc568365@sirena.org.uk>
References: <20261201120404.2467804-1-xiaqinghuan@mail.ustc.edu.cn>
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
	protocol="application/pgp-signature"; boundary="UKP/M6pmaK5v8zlr"
Content-Disposition: inline
In-Reply-To: <20261201120404.2467804-1-xiaqinghuan@mail.ustc.edu.cn>
X-Cookie: Teutonic:


--UKP/M6pmaK5v8zlr
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Tue, Dec 01, 2026 at 08:04:04PM +0800, Qianhui Xu wrote:
> The Qualcomm sound card common parser (sound/soc/qcom/common.c:198)
> reads the "widgets" property via snd_soc_of_parse_audio_simple_widgets(),
> and qcom,apq8016-sbc-sndcard.yaml already documents the same property
> with the same wording.  The qcom,sm8250 binding (which also covers
> sc7280/sm8450/sm8650/sm8750 sndcards) never gained it, so sound cards
> that declare widgets fail dtbs_check with "'widgets' does not match any
> of the regexes: '.*-dai-link$', '^pinctrl-[0-9]+$'".

You've not copied me on the rest of the series so I don't know what's
going on with dependencies.  When sending a patch series it is important
to ensure that all the various maintainers understand what the
relationship between the patches as the expecation is that there will be
interdependencies.  Either copy everyone on the whole series or at least
copy them on the cover letter and explain what's going on.  If there are
no strong interdependencies then it's generally simplest to just send
the patches separately to avoid any possible confusion.

--UKP/M6pmaK5v8zlr
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsO2voACgkQJNaLcl1U
h9BKYQf9GpObPtMMZZX8Ewb9Q3M9ip4jqGd5nEu5b0tktTVcAfzx+G3pdXF+EGog
jenJjYISE5pgcW8sxpRVKJ40uE60F1tTeJxKkgAn/1a3iXdFF0aWps+v6Kt3LEKU
8vWnf/PP9nkzoWiQ/yprVc6GepI6FA8hNP+RFBE94lgu56JMC++mkXA2Smt/ErJE
f3WhVHTSlXeVOzJNmbWFRC4M3HctnsGcTeJMDDT8YSjtN0EQD8FKu8oC9R0iSbUX
obJYK/oOntlmKv3A3mHFA+q00qsp1us0d+mL5bD/D5TEI6ZMInIh5quw24M8KJ8y
8p7So7ROwXLnZddyXK15NO1GZlMXww==
=/wvw
-----END PGP SIGNATURE-----

--UKP/M6pmaK5v8zlr--
