Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393266;
	b=VzgSRcvDqfrPUnfdwxpVXQ5dn/8pr1mSsBcpcBd6IbQsmjktTD2gbUvjzw87IaxA+LKY
	 ygoQ/bnFarcMmpU/ShgE2TrRJbayUNmVecg9CSBiSBOBZcCGCZKk6ew8+4SXzWG7HEbax
	 nAyMm028/ki2frArdYbDjsf6g32ezx01WeMolwmopn92XMLTOLqXSmeC/Su3Jx/3BGknh
	 lhglQrKHCOGtQoRMPGW+KvkQHXeQsDfo4EHsdqIQ0WK+Q6qE+/tQvcHuySuoDBVeHcHUx
	 IWmlw3oJBD0r+89zjU+x01jmFG43Vv/A+NVMR9mEeXtYcsA40G83kfQ+Dl9p47AOhRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393266;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=lYrrFgVgKX2s4qWQkkKO4nvbT7FKSBztWMd8N8bPvJE=;
	b=c4779qGgiCkko0tzHDsiaBAhErlCuOUeFKpTGqrFjCKhxkkSvC/KS1S0iEqBMI1N6USb
	 i3XGHSoWt/wvvFWfr+WZuHrlVE7WdRVjR2WJNVGuA2QLRfACCfUl4ghcUqoj+dMP3KW+c
	 OVeDT1HyUvyEFaYlbPMVAQrSkhIAu3dtvIdUmKkOivv+QUakrm9R2RKTuXKiPlEw6+Ckh
	 Dm9NlRedLg5xc7G6+ZLCDipf4yZpvvi1tx93+glV79YATRXz0HXL0OrrZKDkX6/FsWCUj
	 aneMq1D5qKrokz3i5bhKEvC/A09PlzBTdnCLrR8Oz1jXDCJPL27/JB5+yIjgOxxmoCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mio1yMq0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15254606A32C;
	Fri,  4 Dec 2026 14:07:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mio1yMq0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CFD61F00931;
	Fri,  4 Dec 2026 14:07:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796393265;
	bh=lYrrFgVgKX2s4qWQkkKO4nvbT7FKSBztWMd8N8bPvJE=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Mio1yMq0zl9dgcOzrEoOU7PokYX4zakS33CLZSZlKKglD4pqCigIhndH/NpZP4vrW
	 sjY/DesjpjTRWVo1i2cLxNaamS2+25RtlXVUcW+f2kyCV2Y+J5vDKHgKv/JrsVypwi
	 4yMOU32+QwayrWpA5HRXCgkGRjUtype7cW4j5VqY3xev477ub6O6GUMMrxzAtC1WS0
	 OeVUWudY7gpye1TAosGHH4QNVxQ+McXvPaesp5SnTKCGcEKIchBFn2ri8gLhEsEteR
	 zI/VmmWEwJLSNctwEYSo+T7rftdiVJeH8NX7aW9TpJc8W3yfe5LM/q7XSYEXAKukWP
	 DmNBZhP8+venA==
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
Subject: Re: [PATCH v2 00/19] arm64: qcom: enable SM8650 audio without ADSP
 firmware
From: Mark Brown <broonie@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Rohit kumar <quic_rohkumar@quicinc.com>, 
 linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>
In-Reply-To: <20261124-topic-sm8650-el2-v2-0-174e159f0f69@linaro.org>
References: <20261124-topic-sm8650-el2-v2-0-174e159f0f69@linaro.org>
Date: Fri, 04 Dec 2026 14:07:39 +0000
Message-Id: <179639325962.164407.8875875032589211197.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=429; i=broonie@kernel.org;
 h=from:subject:message-id; bh=0Bri17rkYa9A5vvU01UqeaAZSZp2mW9TxxbDwRwKTVY=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKFTup4aiTFzT92522FgiD32oQ1btueHpy1hCHh8huGp
 7xB4e/FOkpZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjAR8UJGhomTJXc1O0i+intS
 4PMse3NyTg2LT3uTvW30sv3ntme22DH8L87WXMSWo/v66wwB3w25ZveMMzSWLxbN9ug73bmkSHE
 RKwA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> This patchset is part of a serie adding the necessary plumbing to
> drive the SM8650 audio interfaces directly from Linux.
> This is required for boards like the Valve Deckard that boot Linux at EL2
> without the ADSP audio firmware, meaning the audio interfaces must be driven
> directly by the application processor through lpass-cpu.

This needs a rebase against current code.

-- 
Mark Brown <broonie@kernel.org>
