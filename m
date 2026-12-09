Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936744;
	b=NV5aPy5DpnqYe87ejl4fFR3TtOTpK0MAHwthYb2Ptsd510maSs6pT5pddWXgGlEZ6fkO
	 by/RbTv3ByB3sUVCUt6l8HOYp7z5oJt+qArQc+BUGNvmV1OdjjtClvC5QIWmciO0cMjSq
	 I1Gi1oMgrIczka8LPJn0Zz0LsYQRZCUQ0iyIxgTWeH8ztQrAL5zFfTAqOe68oLL1p91Wx
	 DBc0WkEMxjQEpHYS14+PehcxRv95XNxEQPujqKX9H0D+a+iR8lnwMyPlSjSFTA/Fc2XfN
	 3Cxh0KFwvx6LFTtWfDsPR6duFaRXpxmFxfFWd9VQNpzE7lUActBR92WXZpt1TAjomiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936744;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=wQyjuEqsxfQrI72g1ovpsT+p4q4eX5ozrF1Nw0Tk/Sg=;
	b=dyH/waNRSV4L6gZyGyL8IFU8IIJs3h8DK/DCCFANxV3BWLvU4+Av7MYTFkDjUmGvLff2
	 yE6HkYbIpQyo//1wKTJhJ4Jln3MGDYVqHwWvkGuPBFSIURoIZzZlV+5xyotX3Mu7LjPA6
	 UWMiR+EGV/ngGfFHAgRrLYdLtyrFCkY+rCJObGCkYu0ozb1WZq9PkWag0em7COOw2EQiP
	 NX/SlVICYHAHqM1Q89YlDrrhjRmfNkXrwKhRXLII7fhoahGVvjEbVUzsdO4qZ3KwkxaiV
	 amsCk5HvD+9+E4sQgwjmhAjZo3z4bneGipOToXBP+G8z5abGGEKubnu4tGcHAwDLcXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ctTUqJs0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44018606AE06;
	Thu, 10 Dec 2026 21:05:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ctTUqJs0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1F3E1F00A1A;
	Thu, 10 Dec 2026 21:05:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796936743;
	bh=wQyjuEqsxfQrI72g1ovpsT+p4q4eX5ozrF1Nw0Tk/Sg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ctTUqJs0PK6lTiPZXNRyCmmHyiZfiqlG4Qb9T/S8A1k4hZ+Dv1vaZwNqASNRbGFYo
	 JIbYJaqx72PHGAwbRPfU3BfTTaHPrJoWKTBvd6aDUTppdvhDD6fPDoUBsODwefLo95
	 qUTzlozs0QK8lUpo7T6Rs6kBG4ye0RSa4gZ8JtppbvEEPPku1wcgSVI1j5uuY4K+Zs
	 88yyYkk4Div39NXqs7lnfBtsM/DEPNGS2bC70Kr9PxjzNlPRaMR/pyUe4CWQchKft4
	 FbCKNZN3cN2wykqZ45HTjt++/MXoCmIPS5Eq600ueuq8SimV8NKqfm59VPTyWXuuva
	 ZDvy3uhz55F8A==
From: Mark Brown <broonie@kernel.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>, 
 Ravi Hothi <ravi.hothi@oss.qualcomm.com>, 
 Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>, 
 Sarath Ganapathiraju <sarath.ganapathiraju@oss.qualcomm.com>
In-Reply-To: <20261207-add_shikra_support-v9-0-0de030b0b6d0@oss.qualcomm.com>
References: <20261207-add_shikra_support-v9-0-0de030b0b6d0@oss.qualcomm.com>
Subject: Re: [PATCH v9 0/9] ASoC: qcom: Add shikra and Hawi LPASS macro
 support
Message-Id: <179686018094.65207.18330060267911457258.b4-ty@b4>
Date: Wed, 09 Dec 2026 23:49:40 +0000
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
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2657; i=broonie@kernel.org;
 h=from:subject:message-id; bh=OcxN+ncmcC7i+3SsgecArpbxkgJFD+vjkS5zZyS8Bvw=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKlRZQeC2Zt4LKdmTmZMzvHSGa3laMN/1p/FjbVkP072
 pV3b7rUUcrCIMbFICumyBKXxf2yvuT1Gr6DC9tg5rAygQxh4OIUgIlM+c7IsDBPM1zM9VW9iYdn
 qb6ugvE6v+WMV9eZ/BbbsWEzR5v/S0aGO4+v7XYTrtgV3bfebIbnlr7GBSnzzpt3RK7cLfBqUvM
 sPgA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 07 Dec 2026 23:31:38 +0530, Mohammad Rafi Shaik wrote:
> ASoC: qcom: Add shikra and Hawi LPASS macro support
> 
> This series adds audio support for two Qualcomm SoC platforms — Shikra
> and Hawi — by extending the LPASS codec macro drivers for version 4.0,
> and by adding SoundWire microphone capture support to the VA macro.
> 
> Shikra (LPASS codec v4.0)
> --------------------------
> The first part of the series targets the Shikra platform, which
> integrates LPASS codec version 4.0. This is not backwards-compatible
> with previously described compatibles, so new DT bindings and
> standalone compatibles are introduced for the RX and VA macros.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/9] ASoC: dt-bindings: qcom: Add Shikra RX and VA macro codecs
      https://git.kernel.org/broonie/sound/c/b458e973947f
[2/9] ASoC: qcom: lpass-macro-common: Add missing v2.9 version string
      https://git.kernel.org/broonie/sound/c/bd0b9c6a53a0
[3/9] ASoC: qcom: lpass-rx-macro: Add shikra compatible
      https://git.kernel.org/broonie/sound/c/19e774f07485
[4/9] ASoC: qcom: lpass-va-macro: Add shikra compatible
      https://git.kernel.org/broonie/sound/c/864a85b74ba4
[5/9] ASoC: qcom: lpass-va-macro: Add SoundWire microphone support
      https://git.kernel.org/broonie/sound/c/7ae4e8bbf366
[6/9] ASoC: dt-bindings: qcom: Add Hawi LPASS macro codecs
      https://git.kernel.org/broonie/sound/c/0492f141ea07
[7/9] ASoC: dt-bindings: qcom: Add Maili LPASS macro codecs
      https://git.kernel.org/broonie/sound/c/d9fb04259876
[8/9] ASoC: qcom: lpass-tx-macro: Add support for Hawi
      https://git.kernel.org/broonie/sound/c/8569a217a23c
[9/9] ASoC: qcom: lpass: Add support for Hawi
      https://git.kernel.org/broonie/sound/c/44a253183f87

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

