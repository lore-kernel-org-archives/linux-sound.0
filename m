Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798057109;
	b=t7DcSFLWncOV/sAbXxJ+1vbLhM7OwB/2W9d7k32f6quxm8IQtkhsg5aZSY9ccC/yvPFg
	 xrVhEL8hOktMjWlOogE3PnDW6kTjuHO4WJihDbXBeyFaF5biJ8I9X+nDeFr+zvrEouM/y
	 oRcgxn1PbY+J8Po4QBp9LThZh+yhRhXwKOr0FyRJQmLhBM23Fm0PxzE6vaPmCWrEmFXzc
	 b6o4/3tCqTdrMBAOz/rhJ7KYbxlnRSo8yZ9CEHiVT+YI6UWb4NCPGRioTcupdwu9jMM26
	 JZMDck5rbfhQ+C2mIYTpC7jHCrJyTFh1yYsCYFTXumPeXLXwY9CDItlzc1WK4rJNAfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798057109;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=iOytfpvq2Fd5qIUrx4vBZYIGhcxN+1GVa+C12jFBfPk=;
	b=RvKHUSuIOfHSQry9S2mgPXcIOkC0GmK1u0kIrAom1GxA6AadZnHYXhT1bxX4MrxWg2Ic
	 kiZS/DdMMh1rZL2ZcLe5eCZrhn5likH6xBm2mqC5nx8EWIAXCpaG2s59mivcVemhyZ79T
	 zGLj9ED90sEYtfngfe6ELipKy/crvIUG54mYwQ9nEPdvBBP+PJGbRBF33e6DzdqsiAy+y
	 AJuETpJCcgrngQuLHvPe8lEKUKaNSq1acWcA5JAoEGj8OM+IGJwHQM1T23gHr4WEWYEdX
	 r7Fre8hh7Xp0PpabZY48Zp51Iqk6Jccc4rLi9hJBEvX8whN/fV0mjCaCgz8+xhcWJwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PrttQegs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BC8A606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 20:18:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PrttQegs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A66C11F000D9;
	Wed, 23 Dec 2026 20:18:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798057108;
	bh=iOytfpvq2Fd5qIUrx4vBZYIGhcxN+1GVa+C12jFBfPk=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=PrttQegs0J4LCcWnR42pAb8zxlWJnS3rZdbqNcuO4R3HV6oy5ubhB2Cyn6pw1DfrE
	 VAajiNvGFGjAQ1pUmjq8dIwEjWr+d1AUFA6DxxoIDtY+paj0Qc1DIUOMxpRkPP3hnr
	 EX/xiAfP5zus4GctB1f5lJN/PmnI5JgifA6Y6LMowcoeAjL6QiRa5LoQH54CwDCe1k
	 n7BO5+yxR6vV/3870TUAydLnhuz/Yq8uqfmglpOenHOlmGHEvsq4nawVLA411D5eZ3
	 sc2LKobXKXtfc8ge0RDeDZaOhWSUF53NgvPEihjvpjdEIP7v+YAHrf2ZSxNH3/n4Vk
	 ij5HSKWOC/z1A==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 0BA0B3B8294E;
	Wed, 23 Dec 2026 20:18:26 +0000 (GMT)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2] ASoC: amd: acp: add DMIC capture switch
From: Mark Brown <broonie@kernel.org>
To: =?utf-8?q?Bahad=C4=B1r_Hamza_=C3=96zt=C3=BCrk?= <bahadirhamza2@gmail.com>
Cc: broonie@kernel.org, lgirdwood@gmail.com, Vijendar.Mukunda@amd.com, 
 venkataprasad.potturu@amd.com, perex@perex.cz, tiwai@suse.com, 
 linux-sound@vger.kernel.org
In-Reply-To: <20261204211751.13825-1-bahadirhamza2@gmail.com>
References: <20261204211751.13825-1-bahadirhamza2@gmail.com>
Date: Wed, 23 Dec 2026 20:18:25 +0000
Message-Id: <179805710531.962067.13462703594424733905.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2295; i=broonie@kernel.org;
 h=from:subject:message-id; bh=eii89uCILVLd74zKM3EUIvD/pYo3CODAuSVB83vNIj4=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ1dCZO9+R8VeXTKer/5e/fBcmPrxz03iJj1/bs0mLfo
 4Gn+XljOkpZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjARmwWMDBe1u05uiZ5t6vP0
 pPl+ia9LZ3EdMdb4qXBIc+qW4MVKk5cyMpy1C7gupv1i0Wyr768SCnUZBaJshY4IGf7yL2pObY0
 0ZgcA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> On ACP platforms using the PDM microphone, e.g. Huawei MateBook
> D15/D16/14 AMD with the acp3x-es83xx machine driver, the internal
> digital microphone has no capture switch. User space can only mute it
> in software, so the mic mute LED (platform::micmute from huawei-wmi)
> cannot follow the mute state.

> @@ -40,6 +40,7 @@ static int acp_dmic_prepare(struct snd_pcm_substream *substream,
>  	dmic_ctrl = readl(chip->base + ACP_WOV_MISC_CTRL);
>  	dmic_ctrl |= PDM_MISC_CTRL_MASK;
>  	writel(dmic_ctrl, chip->base + ACP_WOV_MISC_CTRL);
> +	acp_dmic_update_gate(chip, READ_ONCE(chip->dmic_mute));

Should we not ensure that we reset dmic_clearing and dmic_open_pos here,
otherwise it seems far too easy for them to get out of sync?

> +static void acp_dmic_mute_update(struct acp_chip_info *pdata,
> +				 struct snd_pcm_substream *substream,
> +				 struct acp_stream *stream, u64 total,
> +				 u32 buffersize)
> +{

> +	memset(runtime->dma_area, 0, buffersize);

This will update all the data in the buffer, not just data from the
point where the mute happens.  That could be quite a while for a big
enough buffer.

> @@ -289,8 +332,14 @@ static snd_pcm_uframes_t acp_dma_pointer(struct snd_soc_component *component,
>  	if (bytescount > stream->bytescount)
>  		bytescount -= stream->bytescount;
>  
> +	total = bytescount;
>  	pos = do_div(bytescount, buffersize);
>  
> +	if (stream->dai_id == DMIC_INSTANCE &&
> +	    substream->stream == SNDRV_PCM_STREAM_CAPTURE)
> +		acp_dmic_mute_update(dev_get_platdata(dev), substream, stream,
> +				     total, buffersize);
> +

It's also rather expensive to memset() the whole buffer on each period,
targeting only the newly reported region would be cheaper too.

> +static int acp_pcm_probe(struct snd_soc_component *component)
> +{
> +	struct snd_soc_dai *dai;
> +
> +	/* Only offer the switch when the PDM DAI is part of this component */
> +	for_each_component_dais(component, dai) {
> +		if (dai->driver->id == DMIC_INSTANCE)
> +			return snd_soc_add_component_controls(component,
> +							      acp_dmic_controls,
> +							      ARRAY_SIZE(acp_dmic_controls));

This registers on everything but only Renoir actually implements the
mute.

-- 
Mark Brown <broonie@kernel.org>
