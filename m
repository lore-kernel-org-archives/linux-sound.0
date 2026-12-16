Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430633;
	b=u8wH2TCNGuSy6t/E0kQngjbz8UKQ3nQpMt6NhVG/edgQtESe2o0LFbBY0Jz3nSj/Ynsq
	 sJgfW75v86t9jADb9s80FusWv4/fTbv0tJ5DLSokm44hFKEVzVKwiDwhuXn52UxOXHOI0
	 UzUojHV6XVGFFyJopTKPK3eWls6QMiC/Bl0w24DAq1QmDx9CrfVgFt3GxKuMiG7HLfZwW
	 DKyNDKqJ1IPok+G3a120qj9dLVJLquv9xtDY8eOoi26Ft85KovDSZcg2jDVxwChfZRrRK
	 pW7UVlakBCOR1+3VyaWKboJZgyKePJdEQFuUf69GeTJs1nUvuQSWagfstK/kOF0Tggw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430633;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Yknsnxn82Y7cGjOzfGWfoSTlx36WacoCETHJgvqMIFM=;
	b=hVoyU8Lan9s4oMLBs4rMMyEOEVx2hK+DoWzTX8+vFSWt1ncZHPDr8LxRY11lo5+NirFg
	 IE9nvHj7YKSqPKXrGHYSep+ZkqwdztP/3egIYGLJR9iLDIeHxEyEs5P2dWk+MLjwXtaxd
	 OfRKWZ5MwUs3koKwrTfcJOTUpvJKx9kRQAZz4kAZjWGANzphb++VaNETQFac2IPdQj2LS
	 iN1mUHmNrNjrGOedJfsEE8k367vKjpqjEg/iJ7nH4xTraVG1umQbBYZ/aCAmcbD99QBMG
	 c18iOvrXDZ9Iao6mCNW/qNadvWShUQ1OQnxV9chVf3Kb4pTyTpKw9cNvrjIA4mXhfSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OibkYyzQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56BBA606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 14:17:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OibkYyzQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5EED1F01562;
	Wed, 16 Dec 2026 14:17:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797430632;
	bh=Yknsnxn82Y7cGjOzfGWfoSTlx36WacoCETHJgvqMIFM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OibkYyzQlSklPir0AyximosAknCVpTuAAqltsof6m+bQfwU88Z0HrETRzH4+LsE/9
	 ryrkhuEZHCVKUdDxoHk6TSWvueH+hU1fat5L4n9JQvShaTff5XyVdzx54SBqkekUml
	 uEPnjauoMB+BS1lpRq2jBnGKud5slGRuuh6Lh4bOOCgnks2uh79pc71sr38ZDJ5/8E
	 y2ZqENSKiQsiafgabJgwgwDl8FFRIHLDj2nfioGwpjI+XG6ZcOfdMC0uKRz5WlIL6O
	 xJk2wiI6eWEmV0vPemK+uaeJ9L15Fr31JsaSrVYSMVona6w5kpMso0iC4GzYwbF0cT
	 wRqkZcmVHQkTQ==
Message-ID: <sashiko-outbox-273193@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: simple-card: Drop DAI node reference on parse
 errors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Minwoo Choi" <binast.c@proton.me>
Cc: =?utf-8?b?bGludXgtc291bmRAdmdlci5rZXJuZWwub3Jn?= <linux-sound@vger.kernel.org>
In-Reply-To: <EHdBEyxKa2rpBZZTqht-dKm0djB-_ntxMEMakyEgkqW-wwZEiw9BWGYxG8rLS6ADBRwX8yb6PkfC0k4OZ8BOSxMdVggvkU6Dgyla3pTEHlQ=@proton.me>
References: <EHdBEyxKa2rpBZZTqht-dKm0djB-_ntxMEMakyEgkqW-wwZEiw9BWGYxG8rLS6ADBRwX8yb6PkfC0k4OZ8BOSxMdVggvkU6Dgyla3pTEHlQ=@proton.me>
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
Date: Wed, 16 Dec 2026 14:17:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: simple-card: missing Fixes trailer on bug-fix commit
--

commit de6391e5a875d1be5cfcda192e66611bb3129192
Author: Minwoo Choi <binast.c@proton.me>

> ASoC: simple-card: Drop DAI node reference on parse errors
>
> After parsing a DAI phandle, simple_parse_dai() can return on a deferred
> DAI lookup or a DAI argument copy error without releasing args.np.
>
> Route errors after a successful phandle parse through a common node put.
> Keep the reference on success for the DAI link. A QEMU KUnit test covers
> the deferred lookup.
>
> OpenAI Codex assisted with source analysis, code and commit-message
> drafting, and KUnit test preparation. KUnit was run in QEMU.
>
> Signed-off-by: Minwoo Choi <binast.c@proton.me>

[Severity: Low]
This fixes device_node reference leaks in simple_parse_dai() when DAI
lookup or snd_soc_copy_dai_args() fails.  Should this include:

  Fixes: ae30a694da4c ("ASoC: simple-card-utils: add asoc_simple_card_parse=
_dai()")
  Fixes: 970dc991b2aa ("ASoC: simple-card.c: enable multi Component support=
")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/EHdBEyxKa2rpBZZTqht=
-dKm0djB-_ntxMEMakyEgkqW-wwZEiw9BWGYxG8rLS6ADBRwX8yb6PkfC0k4OZ8BOSxMdVggvkU=
6Dgyla3pTEHlQ=3D@proton.me?part=3D1
