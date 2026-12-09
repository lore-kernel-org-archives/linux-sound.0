Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843614;
	b=T8vtupqHygAqQg983VHfBrFMrsO0QZhiUAhr5dOFJHPIPSyTSdKJSQyt3xFQfsJZ7JRH
	 +aX9lY7Rh4BhxDSivydmehuOND1HHui+rdWMg5aSDaJCNX058vPqKtfVNknI9z5iHTZ6K
	 8q6PnrEXpwlFLbyaqfnGXr2HNjYHspgJLweadoadPqWUTX9FKJToDYJcFnXuxwLnNSyxM
	 oFUHtNm4BG3FcVvLHcfgx6QSqdLNpkjD0bHaz42E2YobTweYuXdUf4LjoqiN/QQjzp9F7
	 R7AHzq+KcCqpi/OhkSsEIY/M/LcP6gkoOs58n2o1rV/OS3LN6TKO4ElmDhNdbVpS3yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843614;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wQ96Fj9v8xKV0oeny257uK/XS/evLOOub2aKGuW++ys=;
	b=ClCadad0wyUlZPCl73ZsA+bvCpwC+av1pPVA4smE4Mhiv0h1W4NpfNa2lnJxQvR7+e67
	 7s6EhnuTm5AWBzhPzzYcrX2jHMUXdUijXFEYlZd6FxScjZxheZWBFKfPiCRNEHb3m6vYg
	 PjmwiBnzENCuSnhoCWw1WLRfX408ZB1RR9GZmYMq9uR+DRz8sZv625iG0e6jqToGFtuQT
	 OaNki3Uqv8ML9ONRP6krk+vTwubigwYRYR7Oa2gPfGNgDSIBPyb7VxhBuRsoCSxx7LwoT
	 Ici+HcxqqdKF9zeTmwds5G/N7M2lntW7hXeEWpfKDmyIGNVbLTb9H3SY5JHjaPf1SFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hB0L9EFL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0074606A31D;
	Wed,  9 Dec 2026 19:13:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hB0L9EFL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6D901F00AC9;
	Wed,  9 Dec 2026 19:13:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796843613;
	bh=wQ96Fj9v8xKV0oeny257uK/XS/evLOOub2aKGuW++ys=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hB0L9EFLY5g7pzBYlN1wT0J4+ch3ppScnYSxE5pJ057+avNsp/xTyPxkdDUpgtngM
	 FfxP6gGRlRK3r5FoX43mkvGnl2Am+NmrxWPqzgHJEyWtSmNvicZ1P6vr1xUO5HODmM
	 xCw+qo83l8Dobr+/D9cjKeRJaglfKaDIXoK2sXcVvmJIA0YMgzP4DYI5VhNy3e3+Q7
	 MzNxGz/DQPktUUgmMt1Tu6kdD8vQOttAl/iv6M5HtOvqodaYHnySWxOO8dzHwdy04W
	 Ox9nQ18VWaImWCQGg333ZMi0Dcl2GQjwVpLkXIuFBo7sWQ9kqEk6+JZO3W6b/bjqo+
	 OclmOW6CCUmOQ==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Robert Ijtsma <robertijtsma@gmail.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-sound@vger.kernel.org,
	Srinivas Kandagatla <srini@kernel.org>
Subject: Re: [PATCH v2 0/2] arm64: dts: qcom: sc8180x: add SLIMbus and ADSP APR audio support
Date: Wed,  9 Dec 2026 13:13:19 -0600
Message-ID: <179684360165.665079.17338116637205966776.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207-sc8180x-audio-dts-v2-0-76fa3de4de5c@gmail.com>
References: <20261207-sc8180x-audio-dts-v2-0-76fa3de4de5c@gmail.com>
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
Content-Transfer-Encoding: 8bit


On Mon, 07 Dec 2026 14:18:48 +0100, Robert Ijtsma wrote:
> Add the missing SoC-level audio nodes to sc8180x.dtsi:
> 
> 1. The LPASS SLIMbus NGD v2.1.0 controller (0x171c0000) and its
>    remotely controlled BAM DMA controller (0x17184000), disabled by
>    default for board-level opt-in.
> 2. The APR v2 audio service hierarchy (q6core, q6afe, q6asm, and q6adm)
>    under the ADSP GLINK edge, including the SC8180X Q6ASM SMMU stream ID
>    (0x1b21) and audio_pd protection domain.
> 
> [...]

Applied, thanks!

[1/2] arm64: dts: qcom: sc8180x: add SLIMbus controller and BAM DMA nodes
      commit: 7c94011db6f873024005d00cd3dd2269a56a6f5b
[2/2] arm64: dts: qcom: sc8180x: add ADSP APR audio services
      commit: 3992fe79694c1f69e85c1e23d2669824d0b2a9c5

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
