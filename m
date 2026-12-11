Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962064;
	b=k8UoHqFKA05uEEmd9WxPD+zZ9dCUJnrIrSCBWV1oG72hPXgo1R63UlmiPigsFAqbhZs0
	 gM1mdiZcV6n4kXq6S1X1v/cHj+kA7NoYpPx7/F2GFSrF52NapYLM69bDFJStoD8QxfF7s
	 SMY4HbDRfvnLAglXSmxcYGkhXW/kvr/vtsQ2lFVh0ZKKwWjlJ7ZymCqdrvpIRQY7Ch85k
	 BjO6AOLiHrL/WFUB/a4zLhfTeBpRCP7Q496yNFe3Ez2bFXb+94Yv8MtWjX/0p+fXeM6HK
	 HjFPCbhHotLhseNwDAX9TPyZEyRG+v6mD0D8eq559CqTyvXDfwpFl/FVAcLKcrDe5gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962064;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=n6pWU+rCGMkK8o3M/qImmBlycOdqCHKOcz0h2zekZ90=;
	b=0r7Szl1EZ7cDarwCKGRoHWndCUpu81qiLBJddwtTnQyqgq9zEbZPStJTlxMeIt2gQrZl
	 C10IQ7urfdgqLMQOHw3tVfPpblbB4f0vFYB1Pkzi5q7219RFVTqawZus4y+FV54RFFnr2
	 /IFc9qbbOXEgcHvsoLfSvgZHeBfU2AM2+sSlI+RgqsnqQeKXk/zwRNZkqaZFhjA/olEoy
	 fIO5LjWf3YLpdyUqLXkBPvFz2U8lrRP6TqY0HctDvRahurkhgQc0ghmBHLT0DNVrkTjho
	 HW43Bzn7Y+JtRgmNN7yhIN1qBwVtf87lA7MViB7fnLbs3EvpcG/1QQYDDxCOEi7bCdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YsoPrxIx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2A79606A31A;
	Fri, 11 Dec 2026 04:07:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YsoPrxIx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E8911F00A04;
	Fri, 11 Dec 2026 04:07:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796962064;
	bh=n6pWU+rCGMkK8o3M/qImmBlycOdqCHKOcz0h2zekZ90=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YsoPrxIxnGAUrxEoP+qhOKO6lw+BRHgClcUlPksmC62S/+pzcSVn1YpSBd52NA9t+
	 9HVk9g5qsEagSvKamKvlfUtWIUV0ipmKhB7DaHtTs3ZUxxj5VW5T28ke8dY1ljzOUw
	 pco2fI1w1EKH4RQfeX7It/MgEsYemVpCG+rRiQO22B/A0MyZ5HQu+WyWfiSKQwMswh
	 W9gX04AIPxCe2iP4ay4rnc5enOnzQ2uPoJBLbq/HgIU6qHmwl/jXarEekBGGoVGYOR
	 fv6u+HEyYk/2qD4kDQLWmONK/7NH6nlCLA1lTQhC7YAT9ZVZFCxHW0Sy3RgPJh0cZy
	 FpCZRu5WEWRIw==
Message-ID: <sashiko-outbox-262548@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 01/10] ASoC: dt-bindings: awinic,aw88395: drop unneeded
 AW88461 constraints
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211035836.2233433-2-xiaqinghuan@mail.ustc.edu.cn>
References: <20261211035836.2233433-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261211035836.2233433-2-xiaqinghuan@mail.ustc.edu.cn>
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
Date: Fri, 11 Dec 2026 04:07:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: dt-bindings: missing Fixes trailer for AW88461 schema
  constraints
--

commit 1d114dc83cfe2d15db52a055a12b5f8f2814bacd
Author: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

> ASoC: dt-bindings: awinic,aw88395: drop unneeded AW88461 constraints
>
> The RSTN pin may be tied high on a board and the driver falls back to a
> default firmware name, so neither reset-gpios nor firmware-name is
> mandatory for the AW88461.  awinic,sync-flag is a driver capability, not
> a property of the hardware, so the binding must not reject it.
>
> The part does have a DVDD pin, so do not forbid dvdd-supply for it.
>
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

[Severity: Low]
This fixes erroneous AW88461 schema constraints introduced when the
awinic,aw88461 compatible was added.  Should this include:

  Fixes: 2f1e8c7f7cd3 ("ASoC: dt-bindings: awinic,aw88395: add the AW88461 =
variant")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211035836.2233=
433-1-xiaqinghuan@mail.ustc.edu.cn?part=3D1
