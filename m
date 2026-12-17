Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516927;
	b=f7B4QRE/+xBxeghQlxQga9sP60GvXGtAhffHbyrTzkASZf3y1KpBRjp8vtW735tYnevC
	 li5GfW1Zacts4td8lFx5JgvsOEawHysjWdyhkm3zW+dNo844AigwaJyTWvCuGmwoOsuii
	 6h1FBF2dah/eaxgJrH08E4i/DmRW23b0+rDlUkVaVRJtmoBA7yZD2jKh2OSFrtoq9Jm/Y
	 kH6R3kkUJeGwB6WOVt2A5nY8EOkXwlSukMG7ktQY1jN1hu3ZfsFn/seVzBT+vUCZhu/By
	 MnnweDlGpupB8QHnYpjXZEYJ+LlPAut99qAYpEUd78EnpHXNs/dOxsu80Mc6koCy32w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516927;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=d/uzZ6PRPoHMbZMfaXBc6zJroUVr0xMGVTPFOTVSw0w=;
	b=JBhwWmYhakE/xLiFhpsmz8GwB07419MxnFnN2OIXd5OKNp+1Crkq6GRvEFvqF9D2USxH
	 8TVCiZRACKnyexwmFnoWGKpCt4Z5Fq2RIJZ92HLd5hmXoyULvPsD2p4qrzhW24eWRZbVt
	 mSpSJmPip3B3Lpciakw1UPp1aAsL+f9DYvMcpuMMHHX/Bcq27MMQlfU6cnEI0GbX2Qk9J
	 L/Yr7YwJ0sUn1opi2P3NIP/46V0dV2dc7sKUJvl7si0OTYHZRTyFJq5tAMCLtRB9ocGGd
	 8ArSlwru/f+OrX1K6Gom43GohZfl4KROCI/C+/CiC1UItA7EnJ/22bu2CdjVy9Lj6pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rb0veMu6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49A6D606A31D;
	Thu, 17 Dec 2026 14:15:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rb0veMu6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80CA31F01564;
	Thu, 17 Dec 2026 14:15:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516926;
	bh=d/uzZ6PRPoHMbZMfaXBc6zJroUVr0xMGVTPFOTVSw0w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Rb0veMu6Dagqf8wEKNaGOjb7sjNwwuArLakPKOJaACYaz3H42elhBWwZzMtTyZIDS
	 qcYQ6Zfn4SAHC6eBA26uulMRxVAtrn9bDcU5rk2AxuaOMof49KNbQTIUUT7c4lnpvd
	 mHOjtqovuRMCDByrUCzqujOR51dJj+nIwJdB2IfmyOQhx+RJnFIk8FkbV3khLWJ5DQ
	 qOEo7xUjcB6+LjrOMy8WyGifsLB3zOkWSelkAHRyhAn+sljAL3uxLJ7e64QA1Os9zG
	 v/D/tRUnK3PaHfivQbmunKXCyYweVqHTRgdo0t4MhyocLAFCJhclUr55xBvXVY7B28
	 z+pbv9owtRu9w==
Date: Thu, 17 Dec 2026 08:15:25 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: linux-kernel@vger.kernel.org, Konrad Dybcio <konradybcio@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	William <william@mantly.vip>, linux-arm-msm@vger.kernel.org,
	linux-doc@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>,
	alsa-devel@alsa-project.org,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	Randy Dunlap <rdunlap@infradead.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	linux-sound@vger.kernel.org, devicetree@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>, Jonathan Corbet <corbet@lwn.net>,
	Mark Brown <broonie@kernel.org>, Takashi Iwai <tiwai@suse.com>,
	Shuah Khan <skhan@linuxfoundation.org>
Subject: Re: [PATCH v6 06/25] ASoC: dt-bindings: qcom,wsa883x: allow one
 sound DAI cell
Message-ID: <179751692501.3796708.6961898604961400160.robh@kernel.org>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261216080323.19893-7-srinivas.kandagatla@oss.qualcomm.com>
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
In-Reply-To: <20261216080323.19893-7-srinivas.kandagatla@oss.qualcomm.com>


On Wed, 16 Dec 2026 08:03:04 +0000, Srinivas Kandagatla wrote:
> Mirror the wsa8840 binding: boards that wire up the VI sense capture
> DAI must address playback and capture separately, so permit
> #sound-dai-cells = 1.
> 
> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/sound/qcom,wsa883x.yaml | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

