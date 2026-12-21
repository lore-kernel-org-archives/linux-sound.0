Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847860;
	b=fKKYJkikNKefi8ubHXsdpsbwb91mJt/rIIly8JfKV4mDO19O1QMbKVp4wGiGhm0FAM8O
	 sUzhC/m4wgZcg5wyJWd9iZVRnodUzo2lxHHvGrQfq5BBXJUHPeF4m2DBp96xlhxGv57di
	 IeDt75bV9cPDOrV7qYwIXdqs+brcQ3QOcMAzD27C4sW7Ah2rXrGXMQKZIKPsk6C9/uyfK
	 9dtjQNBU0X+3Y6fxQqu4DQDkqPAzbBTV9j+43O1sAjJI3f6FJKijLVEZfoUrO2XDe45b0
	 qJ+g91th2/3cStDolcfzhbppSKChibzuKWeE1/KCJUaGv/nDIgUVCgNd/2YGHbLgYGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847860;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EFFBj9ChhJAVivbff14x81MwgJbflsrZxx0UcxotgD0=;
	b=Hcqlf0W9Ath/CPZS6rgQ4UZm2TaUJsU2ndLdofd7KMbQyUJs9Y/wg97kTRtcKY+jIXDu
	 4xYC1F7SLCLVE9EHpeBjX4l3sw40OYuzB8YzdUyEjO92uIo03jqsPbTbqy+Egr8JGmIwG
	 X0YhWGXT9zaj3n/kPtlmr8iNYW5aXmqiGoixk2hmsd5KLYSYq1yiNsQVCu6trlgzQI7/I
	 aomoC7a8azq/a+Qdw6HFPxirce+1TwSNn3Oz1c2xyLYer2y2Fv/29DR3dkGOHtQPxfzva
	 JFLkybqma159XwZQ2C4gTlaoPxdPDtls9v1fOigbDbPjyN3Bks6igC7yzyNoxw3rARg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jK7m4LWX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FF7C606A334;
	Mon, 21 Dec 2026 10:11:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jK7m4LWX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CE441F000DA;
	Mon, 21 Dec 2026 10:10:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797847860;
	bh=EFFBj9ChhJAVivbff14x81MwgJbflsrZxx0UcxotgD0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jK7m4LWX4hqq0j2hGKzptYb1JwsK18r9RAMcT/p4blfLezdWvq1rAKiiZ851fVUJt
	 La48Lr42JSJmSAK0Q8FcGqPfHzdUD9JCGwPvkI69w1QTfbC0xpigFSUKpJ4tYnc4s2
	 UijywMd9ly33oZL0Wl4yuuwVaC1vwz6L0ZBnqgk4tumQFUyNjktmSZjFjylov5WQrt
	 ohsZS2lyYA/vqGM/DFzQD45XEy1f6bJhQFBYKEtsU3fB0YBUsAnWDq0Nax/U/szMig
	 PX9NMyis7EFGk2gsRtUEpBj9UY4gZb+cfbKIxQdbSOo0Km6hO5yBgpOwnv2Yjc+m9o
	 rulg3d8EDQ2bg==
Date: Mon, 21 Dec 2026 11:10:57 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Fabricio Akio <fabricioakio@gmail.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Rob Herring <robh@kernel.org>, Martin Botka <martin.botka@somainline.org>, 
	Srinivas Kandagatla <srini@kernel.org>, linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org, 
	Konrad Dybcio <konradybcio@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, devicetree@vger.kernel.org, 
	Bjorn Andersson <andersson@kernel.org>, Alexey Minnekhanov <alexeymin@minlexx.ru>
Subject: Re: [PATCH v2 1/2] dt-bindings: slimbus: qcom,slim-ngd: Add the
 SDM630's controller
Message-ID: <20261221-tremendous-independent-vole-d8be71@quoll>
References: <20261220-sdm630-slimbus-v2-0-66f04d7a98c5@gmail.com>
 <20261220-sdm630-slimbus-v2-1-66f04d7a98c5@gmail.com>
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
In-Reply-To: <20261220-sdm630-slimbus-v2-1-66f04d7a98c5@gmail.com>


On Sun, 20 Dec 2026 15:08:39 -0300, Fabricio Akio wrote:
> Add a compatible for the SLIMbus controller of the SDM630, with
> qcom,slim-ngd-v1.5.0 as the fallback: the driver handles it as it does
> that one.
> 
> Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
> ---
>  Documentation/devicetree/bindings/slimbus/qcom,slim-ngd.yaml | 10 +++++++---
>  1 file changed, 7 insertions(+), 3 deletions(-)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




