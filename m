Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578067;
	b=DtJISx62/YhpBfZ3wumCCHgjRjuFgju4XKRE+w5N0KbAIHPCWniVeiBVq2iIvDQBYruB
	 Jloq2m5y2695kJH9S1h/CoofnS3f7CsgRrbQIYBnFvxDt5NuA0UFmn2dMrd7xt9tN4M4Y
	 jY8mRDd5Upi4vK34urqsglts/8/RK7o97Z2Qq4n2PaQsPPi+FFlJq98yw1JqOd+3mmPRY
	 x2hQ0VGrbKqVCxPNJ6bxXxqkD3154TAwYVDk8ma8UszGbzPhRkBly571tswI6HyEGt3qV
	 PjjctlxKocAiDFweXr006FQkxM82NKPVpYDE1ZerbpQWZxph8W77JGvlg6EsVFl0xuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578067;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Wd9EIC1oqKULdWylXNObQJqn1neAoi3XmgFerO8W7E4=;
	b=T+cMmwNl1Ei/hd1af41FRQfvNF7sqdR3BYqUsc+aK7Z8lqsAcNN3uLOGm7dWclirj8L2
	 3VBkW5JWvUI8iMTYDBBa465eIO6pnel41gL3w7fq/+WlvWvfGpcebVBGmnXLPQuMpW85f
	 RDHmPFZHnmUDb1T6AZUA9XcYL8qpbRAOawP0G1P0ua2DKpBvSF1EjnS6oxfB4eH6y2cmn
	 GuEgwUWf8cqVqDBtGt3FkRmxfHovUgiwaiRtFdrOJ5Bchz3MD+rSUh2WCQVdnUFzIaqV7
	 0HGCZ1UZPxsGq1Trx5jYzoodoBjPQi8we/sCc7lZkNuHPe9QDtuN9NdYeeU5XlFjrTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="AiJ5lqv/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A714606A32D;
	Fri, 18 Dec 2026 07:14:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AiJ5lqv/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 297591F000D9;
	Fri, 18 Dec 2026 07:14:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797578066;
	bh=Wd9EIC1oqKULdWylXNObQJqn1neAoi3XmgFerO8W7E4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AiJ5lqv/u2wRJlgrQpgqC5mJPJNY4MxQ1xzUbcLcs9zYYPB5Gg40S9hdtjeytHMoJ
	 hb9aww1oR1EctmcOqi0qJr3eQl1BvxIZkRRhkBPUAWS2s1yL0N6NMTpTvrUacH6/9T
	 61MamisRMXCBZtby6q3AAF2aabb1xDHBT0Z+Gnab1dOLvAjoY6ENys5NQQORlhcctu
	 nt+k4uVegTd9/wQRJwuViyLzvATcYzQM4Go4U5tgf7ixKqjhEilliApZd+pWfAz8xG
	 HvJW6EbDG5TbDdfjvWGMqMHtInPbq9Ga8D3xVWlqxLsGqfLZtyHmDHS5ZudN5LfBdh
	 PjKLbJUpFNbeQ==
Date: Fri, 18 Dec 2026 08:14:23 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Fabricio Akio <fabricioakio@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Charles Keepax <ckeepax@opensource.cirrus.com>, Richard Fitzgerald <rf@opensource.cirrus.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, patches@opensource.cirrus.com, Lee Jones <lee@kernel.org>, 
	David Rhodes <david.rhodes@cirrus.com>, Srinivas Kandagatla <srini@kernel.org>, 
	linux-sound@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	mfd@lists.linux.dev, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v2 2/7] ASoC: dt-bindings: Add the SLIMbus device of the
 Cirrus Logic CS47L35
Message-ID: <20261218-magnetic-athletic-wren-bdbf84@quoll>
References: <20261210-madera-slimbus-v2-0-dab7c9fbcab1@gmail.com>
 <20261210-madera-slimbus-v2-2-dab7c9fbcab1@gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261210-madera-slimbus-v2-2-dab7c9fbcab1@gmail.com>

On Thu, Dec 10, 2026 at 01:32:09PM -0300, Fabricio Akio wrote:
> A Madera codec with a SLIMbus audio interface is a device of its own on
> that bus, beside the node on its control bus. Describe the one of the
> CS47L35, which announces itself as manufacturer 0x01fa, product 0x6360:
> its generic device, device index 0. The codec's node on its control bus
> refers to this node by phandle.
> 
> Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
> ---
> v2: the schema fixes the device index at 0, which the text already
> said. The message says what refers to the node.
> ---
>  .../bindings/sound/cirrus,madera-slimbus.yaml      | 45 ++++++++++++++++++++++
>  MAINTAINERS                                        |  1 +
>  2 files changed, 46 insertions(+)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

