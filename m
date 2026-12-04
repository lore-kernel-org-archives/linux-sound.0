Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648076;
	b=bcxgESWiPLHGs9azqtayrg7CmZExFqT/Hsnr2SkQl8j9U+T2rx5XOWFtIFe/HxX1LdiD
	 kvSZeHjPvHEkmvO7dseU3KgmPYOCFbz7m6ExC101+VJzBVffrX3XQf2mXqdiI7oROnNZ/
	 HyRDpwmbr+iRWmLiYk7+cGF/5W66JFvyAggQUKfjsI7PHlTo/V4BXDO7ezLwGkQM0Hrib
	 AQnpC5bjJgWwxcejU4dd5oZbt0FlEPocXS5fwS9oSTHCEyRAvGOrmubbSsL3IMGz4zik3
	 c0MJ7qFEIT4S0NDvrg8OXoPbBnzXwX9SLW2vhC4FkcX2wrBbnJdYzSCX2qRXlOXwACA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648076;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=9GncNe4W6u+GQgJmvA2evfWKb+NSEgIXhnBFFL75T/s=;
	b=Mvj4GP3mQzHokTcdh4Uofh2j67/z/cH6T1R/ndYonK9hWsW2n8TCL9FJsmLawmqyEg2W
	 5rUXFhnAnvADvrt6GQxJD35zKQ36mGKYIVwuSKdj3k/0WSPmQWs7/0OImPKeYO9DUjK6I
	 ZyT+qI36g2AsJ505SuKjB560K6uufZCPxDj/ATw/gXzqZwcVp/jjBcKf6x8QepvPtfaQw
	 OuAlhUQCbG4g0nokCHB22ldMksqwN42Rn4PwJ1eNLmomaqMV2lJ4YWM3U2+2lxjhKvTWJ
	 G50u0fMOmPYRA7c9DXpuTJrvJVOxVcNb6xf5W+ywpmw9d2sGGSovA0kWG+qEE1JCQNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="i/EagZUf";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F5D5606A31D;
	Mon,  7 Dec 2026 12:54:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i/EagZUf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF1351F00A07;
	Mon,  7 Dec 2026 12:54:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648076;
	bh=9GncNe4W6u+GQgJmvA2evfWKb+NSEgIXhnBFFL75T/s=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=i/EagZUfFkWkgd9hK6XKL602CIVsHeoQaLwuIEIIhs/Nxgd/0szw0e+N6lXYvFlZd
	 Ju9I4wTIJismmnb/H7zw3cz12JwoFOZQQ3+h4gv0M+O4H+XhOpWpuhX5kIuJVjd1gp
	 oda5UgSxR2q++ydNH+6iif134lm2v7NoEaFf5rVR5vv78XTrnDZ/tQIpEDWubvBSqG
	 1Ieyot7UjVEku4DwtB/s/dOneSs+k2z4a6/pSAHg8xjXz7KBV5N49KwnnSihgn/IMo
	 0X5XteygYWqA9fN9Y4rInkC7ZbZ9fl1WSXwFckZizJFlVT9WnXW9xV9Be13kaKAWx2
	 aWKguXIaP71Qw==
From: Mark Brown <broonie@kernel.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Rohit kumar <quic_rohkumar@quicinc.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
In-Reply-To: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
References: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
Subject: Re: [PATCH v3 00/19] arm64: qcom: enable SM8650 audio without ADSP
 firmware
Message-Id: <179640425972.164407.12843509143620361205.b4-ty@b4>
Date: Fri, 04 Dec 2026 17:10:59 +0000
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
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3899; i=broonie@kernel.org;
 h=from:subject:message-id; bh=3/O86n6ebdc2Y5nE822elkWXfipE8JMj/iDqpE9DYjA=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF1rR7Lzmg26F5RTE3O0Cpsoh/SWm89tKPc2p0DEXYN
 wW8zk3uKGVhEONikBVTZInL4n5ZX/J6Dd/BhW0wc1iZQIYwcHEKwESY5Bj+ise+Dp1Y5H3s77Gu
 jsRP26S8+tYl/p909/uV5Mj7a6vOr2dk+MH48YTLDa4gk+mu5+xnP6w/f21i/+2tlf8rkl9s6D6
 /jw8A
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Fri, 04 Dec 2026 16:53:08 +0100, Neil Armstrong wrote:
> arm64: qcom: enable SM8650 audio without ADSP firmware
> 
> This patchset is part of a serie adding the necessary plumbing to
> drive the SM8650 audio interfaces directly from Linux.
> This is required for boards like the Valve Deckard that boot Linux at EL2
> without the ADSP audio firmware, meaning the audio interfaces must be driven
> directly by the application processor through lpass-cpu.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[01/19] ASoC: qcom: lpass-cpu: fix RXTX WRDMA current address register readability
        https://git.kernel.org/broonie/sound/c/b5c667128d7b
[02/19] ASoC: qcom: lpass-platform: disable the RXTX & VA DMA interrupts on stop
        https://git.kernel.org/broonie/sound/c/dd63270c3c0d
[03/19] ASoC: dt-bindings: qcom,lpass: add Senary & Septenary MI2S ids
        https://git.kernel.org/broonie/sound/c/2fe8e59d9ef1
[04/19] ASoC: dt-bindings: qcom,lpass: add WSA RX and TX channels ids
        https://git.kernel.org/broonie/sound/c/3c969d425815
[05/19] ASoC: dt-bindings: qcom,lpass-*-macro: document less clock when ADSP is not used
        https://git.kernel.org/broonie/sound/c/b0f98a56506f
[06/19] ASoC: dt-bindings: qcom,lpass-cpu: document the SM8650 LPASS
        https://git.kernel.org/broonie/sound/c/72a680046576
[07/19] ASoC: codecs: lpass-wsa-macro: handle the macro & dcodec power domains
        https://git.kernel.org/broonie/sound/c/36f4175c6309
[08/19] ASoC: qcom: lpass-cpu: get the optional codec_mem3 clock
        https://git.kernel.org/broonie/sound/c/7ca14cd4cd29
[09/19] ASoC: qcom: lpass: add support for optional WSA interface
        https://git.kernel.org/broonie/sound/c/e3d64d34720b
[10/19] ASoC: qcom: lpass-cdc-dma: add support for WSA codec DMA
        https://git.kernel.org/broonie/sound/c/5d7a83bac1f7
[11/19] ASoC: qcom: lpass: prepare to handle multiple lpaifs for i2s
        https://git.kernel.org/broonie/sound/c/ee9061620717
[12/19] ASoC: qcom: lpass: add support for MI2S_SENARY & MI2S_SEPTENARY
        https://git.kernel.org/broonie/sound/c/a1998ba6bc05
[13/19] ASoC: qcom: lpass: support mapping I2S ports to multiple LPAIFs
        https://git.kernel.org/broonie/sound/c/78926bf3f633
[14/19] ASoC: qcom: lpass: support LPM memory type for I2S LPAIFs
        https://git.kernel.org/broonie/sound/c/a1475ddf883b
[15/19] ASoC: qcom: lpass: allocate LPM buffer memory to DAIs
        https://git.kernel.org/broonie/sound/c/1861178fcd77
[16/19] ASoC: qcom: lpass: enable the right codec_mem clock when usin LPM memory
        https://git.kernel.org/broonie/sound/c/7b72e26ec56c
[17/19] ASoC: qcom: add SM8650 LPASS CPU driver
        https://git.kernel.org/broonie/sound/c/30e2e96e25c9
[18/19] ASoC: qcom: sdw: allow LPASS_CDC_DMA_WSA_RX0 as soundwire dai
        https://git.kernel.org/broonie/sound/c/4bb8e8eb1f3c
[19/19] ASoC: qcom: sc8280xp: allow using the sc8280xp card with lpass-cpu
        https://git.kernel.org/broonie/sound/c/ae58d1de6244

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

