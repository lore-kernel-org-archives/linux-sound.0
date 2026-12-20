Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797793296;
	b=CaMQyAG6323NUzxij7u5hYynkxNEQsQhbawm1XX9DWqnDoUySXLf6nV75CHTba+Tzv5/
	 NVax+FxqDz6ea2+tOe2W+4BDJR0xiT0tqgsZ/OYl0fOGzVH+ETeNP6sUcnvgFBOrN9eVI
	 Wm9jQRrVv83Nwb3Jo6S5GT0xWSq/RmdOTturN7N7gxgKp6ajT1v/YU7LPW6bfD5jq3zTR
	 ZZV66/QrHMg7XG5bkXbFM3+OJ6eDdyz3TWRvjoDgpwOBV1HdOdgdIXq1OobxPiH5gGtDg
	 M4abBuzb1jfLZ+ex45y64F5vQdiXXIC3zf+Vi7IcblvHope2tdk47+hlx4RWkNt6ZSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797793296;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zdxY3xZEqU0JOJx5NQkQncxaBkHS6JT05FWd918hhu8=;
	b=CgtWW9sdoULjHNIQLHQblXpgx9uPBuquY2Hf0yPhlIdF9nIv5Fi9o9KKHjw5nC+w5nM5
	 z3r8QjqR9LjeUqeIS+nqj/GCBDVn5BO+sQc1KLB82C3DMarMl+81IxxczUT9YOUqiH2vj
	 9+oBkBlEc96ds03PDNUKGvhtBEHx5KlY2knVSMMlp3AGCBaBGH/C0ZqpiyPFftiK9kREm
	 bZjdumj+8KOLb9w4nwAAnIBy0ixbAkP6Kd4BUbDTbTB17wLKNdvVhlVP2J3bzUwy7YzYX
	 KAIO2pVzR6NwRjc73fGMclj/OsCDHdAKd7mnjfpn14H5Si5tjPgGMUuJ4zKPAsxTuyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RGiKqLdT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CCDD606A336;
	Sun, 20 Dec 2026 19:01:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RGiKqLdT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 566741F000DA;
	Sun, 20 Dec 2026 19:01:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797793296;
	bh=zdxY3xZEqU0JOJx5NQkQncxaBkHS6JT05FWd918hhu8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RGiKqLdTyZPbG1bditnMDyfHgzHATGezqzPH6F6cz4Rvj/NgvVkAg/iNqHSwd4xje
	 M57MGoKDL91Orimua22hJS+T3XGrU6e3i36ThvbkNuKZN/fOe9hnR+pTrEgDTrAOvU
	 2LiK7kMy98lrhngrnAPdbPxteorv0t+pwdgUnRA43BTV5lyPoS+HGAzfOdOXB+cwMP
	 3RzTS5aKfzSen3ZSA9ZPVyZLA2BDQiZhih9/UKBIzyl8L4+y4TEGVI0aBBg9RGC07N
	 tEJ787SWeyo6Xl99HrJgfjuPskstYRig1zLEARbIn9qkBct/9cBEApD5I0AHn50Qq8
	 4leHDGA7cJBWw==
Date: Sun, 20 Dec 2026 20:01:33 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Jaroslav Kysela <perex@perex.cz>, 
	Srinivasa Rao <srivasam@codeaurora.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Rob Herring <robh@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
	Banajit Goswami <quic_bgoswami@quicinc.com>, Srinivas Kandagatla <srini@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Sashiko <sashiko-bot@kernel.org>, 
	Venkata Prasad Potturu <quic_potturu@quicinc.com>, devicetree@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, V Sujith Kumar Reddy <vsujithk@codeaurora.org>, 
	linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	Kenneth Westfield <quic_kwestfie@quicinc.com>, Takashi Iwai <tiwai@suse.com>, Mark Brown <broonie@kernel.org>, 
	Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>
Subject: Re: [PATCH v2 06/15] ASoC: dt-bindings: qcom,lpass-tx-macro: restore
 the sc7280 clocks constraint
Message-ID: <20261220-fluorescent-smart-elephant-e8adba@quoll>
References: <20261217-topic-sm8650-lpass-cpu-fixes-v2-0-e7923adc2ccc@linaro.org>
 <20261217-topic-sm8650-lpass-cpu-fixes-v2-6-e7923adc2ccc@linaro.org>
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
In-Reply-To: <20261217-topic-sm8650-lpass-cpu-fixes-v2-6-e7923adc2ccc@linaro.org>


On Thu, 17 Dec 2026 10:21:30 +0100, Neil Armstrong wrote:
> The top-level clocks minItems was lowered to 2 for the ADSP bypass
> platforms, but the qcom,sc7280-lpass-tx-macro branch has no clocks
> constraint and inherits the relaxed top-level one, while it requires at
> least the mclk, npl and fsgen clocks.
> 
> Restore the previous 3 to 5 clocks constraint for sc7280.
> 
> Fixes: b0f98a56506f ("ASoC: dt-bindings: qcom,lpass-*-macro: document less clock when ADSP is not used")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/r/sashiko-outbox-250176@kernel.org
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
> ---
>  Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml | 3 +++
>  1 file changed, 3 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




