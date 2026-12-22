Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797936858;
	b=yBdmHbAm3GpjXOm3e6UrclsjOIKD5Ae7afFZcJdNl/MYRV9EOytnJHCZcdJb4fmIO/1c
	 Hz5vVNKtpdKLRsA/RKGv68hh+SH93GrMczYC/p1TFR1/iBnXMqPeauanNG1xohZGpfKOl
	 9rq+ZIWGznwBMkTPLWYDj929Tr/rVue+8L8Bwc2nw031OVz2c6KVjWdF0S7vh5eiXmL5f
	 oBddlFc+Gb+1EhGFdtgz3xodDhp2LKC3n0saRUVkfnJiPgbYT3PRCrIpznK0QRzY/mvCI
	 pSXTJEsY3zBYODa9G3+vPt7AHS8wIkbsEDc55r5xj9Z0PmgV7LIdMYDOvPApCMCzcoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797936858;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TZiR4jLCAYWw8SthGkM1iEuelAsJ558MokOpe15gKc4=;
	b=N7waWF1HBFxq/w2tCfrTLblqgiYR8w4HYmg9utUgq8NDdEdqOivgmQVNq5arhhBAiPiM
	 JsJqsneNjO068QA1WVX5gV0yqydenUojexoTSHj2lCQJ0Yn1nX4pA9Y9IO6AhtEWym/l0
	 gOX+ZRELy2fKZr7arKQ30Rfryygosp8cnoAz1N7uYzwKw4AG9Kfb2HUXaEdRVv2NcvYVn
	 0mDulzlk2e5ZVYu9pOyaknJwwC4rANR251HBJP5Y/0DwlSkjoskTsjlYmwLIuw+IBNA1B
	 X2Wo0dr3mnMdW7Xgd9PzLRJ/qIMhk3MsbKwxJLq7s1Z/3F9rY+/W6LswRdnPeHGvIFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZZjprpWF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D74606A31A;
	Tue, 22 Dec 2026 10:54:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZZjprpWF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A6CC1F000D9;
	Tue, 22 Dec 2026 10:54:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797936857;
	bh=TZiR4jLCAYWw8SthGkM1iEuelAsJ558MokOpe15gKc4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZZjprpWFC93V4JuUu4JoU8rGyumPoidO16tvpgOFZMYmcauAhK2vdQjpm2T2H8rvP
	 tksMMqXoRPA4TUMvOoQo1MUEqWxTQbN1wBk7/aVM55KsxJp0cv0ofYnirYOBxtyNFU
	 dFJy+I3C30W9O4AiY+qXn1Z84gbIKjIxKaYOfcolQ3c1XZVFNyyIhpADKDQcy2J3/R
	 oxrOj2ETMW6p8eV4CQoQR85gihEzuMHli7I8sdyOm/1fH63fk651uzREr0mvJhFEd/
	 SHDPBzvtFKDfIqjJHJCIrPjHkZpn+G5u4Ff8K1JMXYQ3vvRQCjnOLCScHB5m3NtLc+
	 R+Xhg7YjH01PQ==
Date: Tue, 22 Dec 2026 11:54:15 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Srinivas Kandagatla <srini@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Rohit kumar <quic_rohkumar@quicinc.com>, linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org
Subject: Re: [PATCH] ASoC: dt-bindings: qcom,lpass-cpu: allow up to 4 iommu
 entries
Message-ID: <20261222-devout-mamba-from-lemuria-0d9da6@quoll>
References: <20261218-topic-sm8650-lpass-bindings-iommu-fix-v1-1-06f9585b979f@linaro.org>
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
In-Reply-To: <20261218-topic-sm8650-lpass-bindings-iommu-fix-v1-1-06f9585b979f@linaro.org>

On Fri, Dec 18, 2026 at 11:06:24AM +0100, Neil Armstrong wrote:
> The SM8650 LPASS HDMI DMA uses a separate IOMMU SID, allow
> up to 4 entries to allow the HDMI SID to be declared.
> 
> Fixes: 72a680046576 ("ASoC: dt-bindings: qcom,lpass-cpu: document the SM8650 LPASS")
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
> ---
>  Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml
> index f431173a0e88..eee805b96f12 100644
> --- a/Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml
> +++ b/Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml
> @@ -57,7 +57,7 @@ properties:
>  
>    iommus:
>      minItems: 2
> -    maxItems: 3
> +    maxItems: 4

You should rather list the items as the order of entries matter.


Best regards,
Krzysztof

