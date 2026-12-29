Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798536409;
	b=qHzBRdNewI2JXphPiuTNbCdpjz9coxxzSqKnDc3TYDikGA9ydLfcTKs30QOXDa01j6nT
	 oqYj5MrkQOM0TqJ7atYRu+udQzm+hOQVd+MDJYrFwZvYVycaIbmCAjlnQ/I18HLgRK7O4
	 Otb516alkVi4cUzPqsxrttkIssWNvFZ1FsJ10Psq7iefVHMB9QInvlrdxuoLgHaRogqaS
	 WEj21EJoBJ1tTMu82l2OGeOs5TuYlIb/NpEtzp8WL43TFSI+8/6TMhGMDgG9jYXyKE2iK
	 g+j0twaOvwMHfBQ7jD7+V1kV403hHzqnctK68Jim97AQQzSnGt2CyLTAcjjtNSUfVNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798536409;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=I2d5LF4tYTT1mX1jaIwOF/kz6O3Dfah9NWmRV7YDFoE=;
	b=V7B+aqZYD9EABrOOCHhh5WYWaGHetCOzoihfq9YkfpQ9kGCEO7h6qj2Dkl062kysQM5W
	 wctutxgHi761ns6v7ADpJd+g20QLX+jWKGe734OelVl68KIjGR5ZTxh3shPewwjkE7U/d
	 0IG7UDRxDgU6GyA9YlM1QcnI7RQkVeDRy2gcLrgxRELT6R2XGg7NafKldHxO/U6xTPqmt
	 EFH5hdanTYGapMk4qsX/DoEFM2SG6q1FWcuJzuJbxgH8wSDSjEPqgP54uZjzGMYm50faa
	 cOcpEFnZePJyG1RIInf6ihVjJwcjRSbWy8rKkzg8R9xZHisjkifwQPYxxUdOc9P7nhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APeJxNvU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B833606A685;
	Tue, 29 Dec 2026 09:26:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APeJxNvU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 979D11F000DA;
	Tue, 29 Dec 2026 09:26:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798536408;
	bh=I2d5LF4tYTT1mX1jaIwOF/kz6O3Dfah9NWmRV7YDFoE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=APeJxNvUN03SpM6dQCeE3FuYRVrkz4QbCO42OoPFZ4Ra+fZVstXqAz0s7vv/AuPJl
	 UREewIHMHpmC9BELw/tH+VotCZM4E4ueVgeHT4P7Kn5I7rQbxgmWA1xrJnAr2SQSp6
	 iernVs8+hfGUB2uvUEvXfXQfs/CH06xWq5dkawyihomekhSGVtGZ2GJmv+WQdp0AZ3
	 jVZi655ycMUE17jGpGVH2iZMsOVSa3TiJTQNF1GkxOrd6fh6qrQSMSUsUTiu9R9CeK
	 HB3vVjA71grPOgU1S2WU7ZnTLFoUInQW8DI3d/2tGhQvZprYhLflxqriu6z6tp5PCB
	 DJzGfZvj7r6cQ==
Date: Tue, 29 Dec 2026 10:26:44 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Stephan Gerhold <stephan.gerhold@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, Mark Brown <broonie@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Srinivas Kandagatla <srini@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Rob Herring <robh@kernel.org>, linux-sound@vger.kernel.org, 
	Takashi Iwai <tiwai@suse.com>, Conor Dooley <conor+dt@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 1/7] ASoC: dt-bindings: qcom,q6dsp-lpass-ports: Add PCM
 port and clock IDs
Message-ID: <20261229-elegant-chivalrous-nuthatch-debea6@quoll>
References: <20261228-qdsp6-pcm-v1-0-27884c52e380@linaro.org>
 <20261228-qdsp6-pcm-v1-1-27884c52e380@linaro.org>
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
In-Reply-To: <20261228-qdsp6-pcm-v1-1-27884c52e380@linaro.org>


On Mon, 28 Dec 2026 15:51:49 +0100, Stephan Gerhold wrote:
> Add DAI IDs for the primary through senary PCM interfaces supported by
> Q6AFE. Each interface has separate RX and TX ports, similar to MI2S and
> TDM. The binding already defines bit clock IDs for the first five PCM
> interfaces. Add IDs for the internal and external bit clocks of the senary
> interface so DT consumers can request them as well.
> 
> Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
> ---
>  include/dt-bindings/sound/qcom,q6dsp-lpass-ports.h | 15 +++++++++++++++
>  1 file changed, 15 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




