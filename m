Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796153777;
	b=Xp6UUIm6XlM08U1nFWa5lFJA5tBSK5ymnfrqogtVlgoBqNXio75ut1hcnnKtIT48Indd
	 uM0CRIsurqQh6i2jZXmDpuvSsm4x1dPT90ziiRVwb/dsCS6y9wknzDt6DhkcN4cJIqJJ6
	 qRQKv67lh9hf+IIjYsErv30KiZkLKUc7bcoaQ0HenRb35ABxTLqbTDhNntNZkAjTuOyiq
	 pe4vbTg2sO/W15Xjt8KGEHGmioOuwi9xwdKjRzlb/lBB5KLCDXJIxEch0YcH4bvZr0cVH
	 GCysCuSyGukQJQcUVHRCZtH8aHVKK0YU6puIxnzEB7wTYKiFy8W8dI58WWWTKzriSNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153777;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0PZuCo+c3p0ZgYwPHFFaHwPAnz1x756XeDq9UgbgpSY=;
	b=VVshM0iVPNZItsMwxxegMX8a0kjpkQcaCUa0rNPBGxVNH67l/IsjGwNftqwRjtCneUGK
	 a7Ag62T8OYUF3OJlVhQQFxnTVfkllyOLdi5YQM7QrCbLe8wEnMfSlzSXAI6uD8Oqn8NYd
	 mxG5rDo4+oqQ4fHCQBI/Sa7PQezRnCMoH3cr6FLYbDgLcdtE6177dYnV9xpcmpqkcqhnP
	 NEAuEjtCFm9ZYoIVU2eBjEwPNR5+KUt9FMvkp8dy5qpggtbJlkxSZsVNn8eF6Nvjvvffi
	 cMepsa2uTmNNRZzXaoXqZfB0CIkIIczgLOPv1QJosAmSXIT/1plttSt+x9rvSeXauZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=onEQa90y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36B70606A31A;
	Tue,  1 Dec 2026 19:36:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=onEQa90y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C805F1F000C1;
	Tue,  1 Dec 2026 19:36:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796153777;
	bh=0PZuCo+c3p0ZgYwPHFFaHwPAnz1x756XeDq9UgbgpSY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=onEQa90y3O0DS1g0pw8d24vdQTwH1N0AjAvfLeAFpO83tZnKq0qxIs7YtYnZVx+Fb
	 wSx1RiMqflD9kKM/idS1J+6MfAZAQfH9hej42daJIfH7NCbQsZMVg/7b/H/MNnn7sH
	 g3cV224bb3TvGaRHtjRPsKfdD9qyOLuwXE5NE968+QsHBIhNCg+uc2GQ5dqDD7eNrX
	 +oC32aSzva3XdRcZep80pzrKIX6N/gmlhEvqklwtDk9mhyQf9WWIn7uRvw+EL+AAUK
	 giZIzvzCB47c7PoJ6cr+VZh6WPs6DwidIarYZR/B8+9mTB/MekD5gsgRe+YotfbbC+
	 lV2bvyJkL1geg==
Date: Tue, 1 Dec 2026 13:36:11 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Ricardo Rivera-Matos <rriveram@opensource.cirrus.com>
Cc: linux-kernel@vger.kernel.org, Mark Brown <broonie@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Richard Fitzgerald <rf@opensource.cirrus.com>,
	David Rhodes <david.rhodes@cirrus.com>,
	patches@opensource.cirrus.com, linux-sound@vger.kernel.org,
	Liam Girdwood <lgirdwood@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH] ASoC: dt-bindings: cs35l45: Tidy up BPE changes
Message-ID: <179615377048.3001099.2647666889789925465.robh@kernel.org>
References: <20261118-bpe-dt-cleanup-v1-1-a242f0cd0e8f@opensource.cirrus.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261118-bpe-dt-cleanup-v1-1-a242f0cd0e8f@opensource.cirrus.com>


On Wed, 18 Nov 2026 10:31:23 -0600, Ricardo Rivera-Matos wrote:
> Addresses two outstanding comments from the introduction of the BPE
> properties:
> 
> - Moves allOf block to above additional/unevaluatedProps
> - Drops unneeded '|' from property descriptions
> 
> Fixes: b6dda4b7698e ("ASoC: cs35l45: Adds support for brownout prevention engines")
> 
> Signed-off-by: Ricardo Rivera-Matos <rriveram@opensource.cirrus.com>
> ---
>  .../devicetree/bindings/sound/cirrus,cs35l45.yaml  | 244 ++++++++++-----------
>  1 file changed, 122 insertions(+), 122 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

