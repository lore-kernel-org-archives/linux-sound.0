Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704191;
	b=mtpSR8KJ/LwQupie5Vr+y2l4e2hMRIic6bz3RSrnLkkYqJ0NCbVCWH+sUDF3VwvAPquo
	 eNLDCpp755VoD1k0TF2okVmpHZ9y4Ie07wKkX9Lvga/F8zcLqQiVLrn8Xu8iHAoM5ocY9
	 HnrU4tp4NoSnVR+hJ+9PkUITl4VWoguDv16xAyqnMFzCe+ryMNTtIJlzqa1qfU/Nw+/O1
	 BzB0AUPrfaEZaid/pFsyvWqpjEEvisWqW/pGLaHsrB4eZIwxFlHwQRZEBP3zPjvYlZE18
	 G9LfRo+o03C425ixsLLi+2JzreGzR12aXETBA/+4XFckie65XA3SnYzm9LdQkHyaX7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704191;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Xq8q+qWmLl4zbZxRzPFKen9spnoVI3nY1EJYdUpyg7E=;
	b=VGlGxOIv+ZNWZepbHNhuAxM0TXRB1hG4mYgD5XbtbaelRNh3LDVCbBefkkzMQJW8+bSe
	 +r4REHK+oUBOODWEdsMArGbnFbEYbUzxIufTL6eLG+JkbI5GkyL4qR8BLz9fLIl4jEfmZ
	 QM4fDq1bTXKqEmVnT/HsxtPB02W75t0mKFy/N1T7KHkdqfQCxi/1sr7hepmcuQn33mNMk
	 oAJ5Ryp8Mohk77m9MCcmaSelEZs/GHjW3GlmOEmMUWEtHAZQqCq/2sGCbN9hx5+BkSKa8
	 bG0Kec8p6EbApDfRc6eOzWK8kp98TKpbN/WjxKcsrt12fZPBzo7auSlDEqVFHKLYgpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uy7DfjuJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95CD9606A683;
	Thu, 31 Dec 2026 08:03:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uy7DfjuJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FFE51F000DD;
	Thu, 31 Dec 2026 08:03:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798704191;
	bh=Xq8q+qWmLl4zbZxRzPFKen9spnoVI3nY1EJYdUpyg7E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Uy7DfjuJLJSTAF9JrRvwJZbKPk5A3w891e/3q345E4Ez2w/PEaanamorVDoNr+Itp
	 fVlRHZ0/AsQUHNfJ5mjluQH/gqxll13GF8ceRh0V4sxzhRjznyRWPu7QmY2zb6Sa0C
	 bkxC2IhJcZ1xV6IgKjESUDFfrbUDmrqqEmZO7b3uETvoqzVizDkweK4cTG6BrJCYng
	 gep3ETsc5X/DMphifWvABHCMJh9gI2OvnW++dxyrpcQ8N+Wv6COkixNIUWUJcG1YtJ
	 d8CxT/L9+6Lc2+uoKxruiMhpKLWUhc9vZ6SoBEFrtDvF5KOHxP4mesJzytMivE5l+/
	 MGKvK7snRu+AA==
Date: Thu, 31 Dec 2026 09:03:06 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Gary Bisson <bisson.gary@gmail.com>
Cc: Trevor Wu <trevor.wu@mediatek.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Rob Herring <robh@kernel.org>, linux-kernel@vger.kernel.org, 
	Liam Girdwood <lgirdwood@gmail.com>, Takashi Iwai <tiwai@suse.com>, 
	linux-mediatek@lists.infradead.org, Matthias Brugger <matthias.bgg@gmail.com>, 
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, linux-sound@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Mark Brown <broonie@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Alexandre Mergnat <amergnat@baylibre.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH v2 1/3] ASoC: dt-bindings: mediatek,mt8188-mt6359: add
 WM8962 sound card
Message-ID: <20261231-luminous-prawn-of-influence-9ec5a0@quoll>
References: <20261230-mtkaudio-v2-0-ebe7539ac293@gmail.com>
 <20261230-mtkaudio-v2-1-ebe7539ac293@gmail.com>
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
In-Reply-To: <20261230-mtkaudio-v2-1-ebe7539ac293@gmail.com>


On Wed, 30 Dec 2026 09:44:04 +0100, Gary Bisson wrote:
> Add the "mediatek,mt8188-wm8962" compatible for MT8188 family boards
> which use a Wolfson WM8962 codec over I2S, such as the Tungsten510 and
> Tungsten700 SMARC modules.
> 
> A separate compatible is needed as the machine driver has to expose a
> different set of card controls for this codec.
> 
> Signed-off-by: Gary Bisson <bisson.gary@gmail.com>
> ---
>  Documentation/devicetree/bindings/sound/mediatek,mt8188-mt6359.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




