Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721617;
	b=xcccTHkghJzWC3k4wjm5hSGY1N0NTiNczwQaYTbprt70JjwiMERMo/hsQEIUS6zz+OQL
	 C1UqvUAjAVypM2SJiZk3X4wHVFvSqjAv8mAQ7SzqQiJlfz3UeGKJkug/lEt/1PM4ecyMd
	 wfzVhK8osilUqClfZe6hpcpo7ppZXa4HDULCaITPcck6IkHZG70jSxgkSgM3wAuAcINDP
	 MsjXNm+jkpxTmtupluQRSIqTaR/HWmqL5k38GB5i9wMb/bfUviLJDO+Ns2V5ywXXAszhL
	 ULH6izIA5sqZnrfxUoNsXosLLiz7pUNzrz5EM7i9BgyXqTGUDrnB6oS39g6dphSaxEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721617;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=L7O7a274oCZEBq6/mkrj+V4Qh70Kg114ahLR/GecqAM=;
	b=3jI0OPyydXHl/IMDgV4Zt4hdMbtIW4ugBTWrCh+XHC4A5KoqLBEXfjzlNb3n5SumNB4J
	 VLcg1PYeZFIOpgZ1v9sJTTZ5dJQeAjFHLQ2t+P8PqAGavUThd2cWLng8KrHsF5jCzFpXD
	 s9VQviUeCsTLXQwx0ZWmifD2rzncKQDNKMyFVQ3DzkTne0jvVknz6nW91yCsjHeoSRc7T
	 VtG9YWtBhRQfW7Vu4nKenxKx6sAiPVxa9kszMpDNw/wje4xoxARHXTzs9cGDsg1LSrjeT
	 4SSwV/8O5k37KHIE53anuwYs1KPFzHCKIJFRZyDzgR8qeptMcZEykx7ZdhTyHJHaDmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BemE5dvb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD554606A31F
	for <linux-sound@vger.kernel.org>; Thu, 31 Dec 2026 12:53:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BemE5dvb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC4FD1F000DC;
	Thu, 31 Dec 2026 12:53:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798721617;
	bh=L7O7a274oCZEBq6/mkrj+V4Qh70Kg114ahLR/GecqAM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BemE5dvbpjua/ymHPenmP456fSbpHy9N2ooQwbNuRw89MPZpEhiEmxrxEmc1J1sk8
	 6WkQ4nY3SlWXWyjjdcviHrrcHML8Gk5BouxZT82xk1xs9CSWUmMxx1aP1gj7IY4Lnm
	 0vpSMx+JHtK0ZS+dEkcfDeAw1srYxB2tz/F6X3OfyBZTJUXg0sdyRWbNmIamBZehL1
	 e60Dr7QCbwylmtwJUVR7OUhFFVWHDK3kB20A/rtcw7ffoQYFGcZag4iIvXorLjPDMt
	 t/m4LDi3oSWzdNxmu/76eKDvW0ifqbd5ZzMqLnShWKL4/RxxxHU2HJDCKFs54dgStB
	 PwJltTqCWPfNA==
Date: Thu, 31 Dec 2026 06:53:31 -0600
From: Rob Herring <robh@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: krzk+dt@kernel.org, conor+dt@kernel.org,
	Shenghao Ding <shenghao-ding@ti.com>, tiwai@suse.de,
	13916275206@139.com, perex@perex.cz, lgirdwood@gmail.com,
	linux-sound@vger.kernel.org, baojun.xu@ti.com, k-lu@ti.com
Subject: Re: [PATCH v1 1/2] ASoC: dt-bindings: ti,tas2781: Add TAS8501
 compatible
Message-ID: <20261231125331.GA107717-robh@kernel.org>
References: <20261217123233.2036-1-shenghao-ding@ti.com>
 <179752967341.285774.4865463031528566653.b4-ty@b4>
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
In-Reply-To: <179752967341.285774.4865463031528566653.b4-ty@b4>

On Thu, Dec 17, 2026 at 05:47:53PM +0000, Mark Brown wrote:
> On Thu, 17 Dec 2026 20:32:32 +0800, Shenghao Ding wrote:
> > ASoC: dt-bindings: ti,tas2781: Add TAS8501 compatible
> 
> Applied to
> 
>    https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5
> 
> Thanks!
> 
> [1/2] ASoC: dt-bindings: ti,tas2781: Add TAS8501 compatible
>       https://git.kernel.org/broonie/sound/c/b0f1bcbd3f3a

This should be dropped/reverted. Sashiko is correct. It re-introduces 
warnings fixed by 87dd248876d1 ("ASoC: dt-bindings: Fix TAS2563 address 
constraints").

arch/arm64/boot/dts/mediatek/mt8188-geralt-ciri-sku4.dtb: amplifier@4f (ti,tas2563): reg:0:0: 79 is greater than the maximum of 63
        from schema $id: http://devicetree.org/schemas/sound/ti,tas2781.yaml
arch/arm64/boot/dts/mediatek/mt8188-geralt-ciri-sku5.dtb: amplifier@4f (ti,tas2563): reg:0:0: 79 is greater than the maximum of 63
        from schema $id: http://devicetree.org/schemas/sound/ti,tas2781.yaml
arch/arm64/boot/dts/mediatek/mt8188-geralt-ciri-sku7.dtb: amplifier@4f (ti,tas2563): reg:0:0: 79 is greater than the maximum of 63
        from schema $id: http://devicetree.org/schemas/sound/ti,tas2781.yaml
arch/arm64/boot/dts/mediatek/mt8188-geralt-ciri-sku6.dtb: amplifier@4f (ti,tas2563): reg:0:0: 79 is greater than the maximum of 63
        from schema $id: http://devicetree.org/schemas/sound/ti,tas2781.yaml


> [2/2] ASoC: tas2781: Add support for TAS8501
>       https://git.kernel.org/broonie/sound/c/db94b221c117

Maybe the sashiko comments were correct here too?

Rob
