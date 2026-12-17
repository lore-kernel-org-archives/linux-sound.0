Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527967;
	b=xTv8jLWQUDvxLrkupVuRbsk/1kSC0dTci0RNeKEbv5fjBOozknrHDK6mpfPXGzUAAVlY
	 In4k0qPjJxjtzlY+iCqx4OF8KgEatpteuMyHsk9MLjv+c+lLy6xhUTZLrHPaAc5KgyTTz
	 DF4f2YN2fBGDnQk+NV4DoDjmiSRXkLcz9Kkk07qh5fF0PDR/OM/GKsmpTGpTEFo/iA2Sy
	 jil93a2up8wF+Yf6r00IX/rE+qAW0nho96jMN78lcRcTBx232B3l+uyyLq2j+xKbnHe0w
	 UsCUpHI/Lw9mOOXXe6rwvnfFfNH0dD439i/Y1qX0Sffm2v/QVjO+hKyiFc8H8TOLvrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527967;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=8iD2DBaLijOjaPO6ccBuB2sfeZ8Qz4MR9uE/KQUaHFc=;
	b=p0EkPmcgMevGj9OpS37F65R3IamMyiTzapEymIUKCYd8SWukDpO973FKJ4zipfzrYT8X
	 XruzhOyivsVCaY2bJLomq0y/qyyHKaAWYwQH1X/7XPTlibYXBPrsIpE9PYOmyhj99HNsY
	 H4/Jv8Oh/nkWxn2l0AszbOS421l43236609tUf42fL6ntGx9TnkKQs6WP+r2pcJ2/q5vv
	 qDeexe+BRUzORJ+hrkqjWLQo9jEFj7loUXbBSCl1tnRzq06zraeFlqJGpJuXKqj3YcdUS
	 f7mH9+sKS07U/nKw6EmN9oXwreb86+4KTuXLLk1dAMqhwAR3hxbyJ1NAhsqUcjZQJGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kFUERT8G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB0F3606A31D;
	Thu, 17 Dec 2026 17:19:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kFUERT8G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31EBF1F000D9;
	Thu, 17 Dec 2026 17:19:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797527967;
	bh=8iD2DBaLijOjaPO6ccBuB2sfeZ8Qz4MR9uE/KQUaHFc=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=kFUERT8GjXR2m9KNxE7pSxzQy0QI8iWIqqR33WxCUQOABgNddEMZJRcA6F9rAxWUA
	 e2qVFkDGimae4svpOspAOJDDwNsWYVZpjDQRUuo6wszg34D6GQ+6cur0x3EkVF+ypN
	 2DWQ7/nCxQHDrkuVJHuFdTyjag9vXKYAFDjXBfUtXCGJgN6TQPVbykGAf0sdm8hIKQ
	 BvHhpaLcF/TB0oE8i8j/8KCTcWZs5vJdWKOJqNhvA4KqQj19rWN9A9mFjkAmfWQMKH
	 yXQzADqFpJ90Gw9WIjDf7QrOgTvBTrLuMcmrgaQerYPr5snSVsZ1kLWVq2HLl+Am2U
	 OA7c/SKwyyOAw==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 893973896118;
	Thu, 17 Dec 2026 17:19:22 +0000 (GMT)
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
Subject: Re: [PATCH v2] ASoC: hdmi-codec: use the parameters of the backend
 in prepare()
From: Mark Brown <broonie@kernel.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Maxime Ripard <mripard@kernel.org>, Srinivas Kandagatla <srini@kernel.org>, 
 linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org
In-Reply-To: <20261215-hdmi-codec-rate-v2-1-6c007e728bbb@oss.qualcomm.com>
References: <20261215-hdmi-codec-rate-v2-1-6c007e728bbb@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 17:19:17 +0000
Message-Id: <179752795774.285774.1835066336329076921.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=767; i=broonie@kernel.org;
 h=from:subject:message-id; bh=iaGz/CQWEUJTaxbbEPRsPoDGNg49qNwp7Pe4VhhE1r4=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJVJKffe7oyJdV2s4lPyM5fV7csbTu0Z1fQEU/1Oc7a5
 zo1tGOOd5SyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAie+UY/hn9bFno+SYw4sKN
 UO+ESsZ7wcd3SH9wzO6QkHrsGany2JThf+R67o5akwUXxBc+6Eo0Xdg5d3WhIRv/v4B1Bv0aVdH
 XuQA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> Qualcomm DB820c plays everything but 48 kHz at a wrong speed over HDMI:
> 32 kHz streams at 21.3 kHz, and 96 kHz streams at 192 kHz. The ADSP
> converts all streams to the 48 kHz of the backend, but the HDMI
> controller gets set up for the rate of the frontend.

>  
> +	/* A DPCM backend shares the runtime of its frontend */
> +	if (rtd->dai_link->no_pcm) {
> +		params = &rtd->dpcm[substream->stream].hw_params;

dpcm_be_dai_hw_params() overwrites this before it checks
snd_soc_dpcm_can_be_params() so if we are already playing one stream and
a second one starts with a different configuraiton we'll take the
configuration from the second one when stopping and starting the first
stream.  DPCM is messy :/

-- 
Mark Brown <broonie@kernel.org>
