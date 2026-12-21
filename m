Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843610;
	b=1eeojFPvAcUzJF4NczJSJ1hxPKkctTTMYp+HcFcsjOvOEdw6WPOdRoHvLIptuvdvmtzc
	 P/L0QqWnFbs9l+v1SJw6+tS+CiIU8wnkbNYTzXv0Vcu3ZnZFSHBEtWJm420izt2M/1dZJ
	 rcB/9YtFqb6xlg07uGN0v75DVbTlYfl6bkFaqmAMBmlrqt4hXFz4yuXsZE6zPVVl3YUWO
	 4L10XIglQ2JPucvetCwPxkK3Kwf63b1ueEKkO34UU31oSt2JhzVH7wDaXTTjBFysiW1zM
	 AXDAsmm5Lla6/h1RtZWiO/9W8aAsR2o/RKqo8M2N73XG+hUznk44AV99Y1sCIArZvsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843610;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lyWCLnjLltqMP37DSz/yBvnKUpMiRKpNJ+huicAtjAg=;
	b=gFwHZGDmb8Ix29re8h8gG9pcIfHMfnVonLlcRHef+EkfLsNe7sfhWVErf1acusWNUo8Z
	 BbJM8JAQlfAcbZUQjheoRHXuna9qPh0r69+sYuEb6fBK8T3CSkNFHORKu2S1xI4O46+1n
	 3jlJE9Dk1eJJ/kbtKbW6fpgnnz1d9pF8qY5RX9fUD/yDnX5pdsD7tUs/xkY/TxyAq8NSP
	 33gX4lORMTvTmNKn3GsCy81eVM5vmwOcJ735qTQmO0Jges5wRED9sGrZXpPN0gAhAGrxH
	 URnAus+EEm3SP59z6U8GWE+YeH4oMW0w74izMPOOh1pPmaWDvcZ1fG4XDEeFnVAxpaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c1ybrD8O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 221DC606A690;
	Mon, 21 Dec 2026 09:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c1ybrD8O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E12091F000DB;
	Mon, 21 Dec 2026 09:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797843609;
	bh=lyWCLnjLltqMP37DSz/yBvnKUpMiRKpNJ+huicAtjAg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=c1ybrD8O2rFx6N/tPtp4Bg7e7ojD6sD9DdPLEisW1BI17Ql4e3k/lU1uaksmmFT0Y
	 etWDmeI2G+KOZuMkmHt0ZQw2ttcR8501hER6ak8H88jTfKNXLMW3tsaKRyGH3rIXvm
	 9CEHGXVyOKZH5qyVsVsRpiUmbdn40WlQub3YzHfjXQ/hDc6bD+qWgoUQ0viexeliFk
	 PXULXZtFDNKrTCZ/YTRuGTo/a0zuPDKVc4bQK7HWn6WeSRkJyy0kbo/hJmST3IPzaj
	 nZPzGKzyJPuPmrONbiZ7YzSQEmkfg30pZ3SppaOc4RTSpx9apsxFaougp5hQzdyLWP
	 kpgJ8JpiikIqw==
Date: Mon, 21 Dec 2026 10:00:06 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiang Tianyou <jiangtianyou189@gmail.com>
Cc: lgirdwood@gmail.com, perex@perex.cz, krzk+dt@kernel.org, 
	broonie@kernel.org, robh@kernel.org, conor+dt@kernel.org, tiwai@suse.com, 
	devicetree@vger.kernel.org, linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/2] ASoC: dt-bindings: maxim,max98505: Describe the
 speaker amplifier
Message-ID: <20261221-orange-nautilus-of-calibration-9d6e9d@quoll>
References: <20261221-asoc-max98505-v3-0-a27a0e27bdfd@gmail.com>
 <20261221-asoc-max98505-v3-1-a27a0e27bdfd@gmail.com>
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
In-Reply-To: <20261221-asoc-max98505-v3-1-a27a0e27bdfd@gmail.com>


On Mon, 21 Dec 2026 00:34:56 +0000, Jiang Tianyou wrote:
> Describe the MAX98505 mono amplifier, its supplies, interrupt and
> optional external reference clock. Boards using the serial bit clock
> do not need to provide MCLK.
> 
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
> ---
>  .../devicetree/bindings/sound/maxim,max98505.yaml  | 67 ++++++++++++++++++++++
>  1 file changed, 67 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




