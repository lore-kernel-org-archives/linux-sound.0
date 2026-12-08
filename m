Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756232;
	b=bTHJg5KszJPHC+1jZ1qdyu+iAOTVp9Ui/vvTiJmd1CKv2ZaPypKAarWBMioyy0Lk6T7N
	 2KY+2ZTg3AK8fXNwOo6Np/+EqgQl8lbNMJoRb0c4u7AzbzR5mkEWkzlRsKv6LMa3km0Nk
	 yIrcmm8J3iImkrDBB3rxyuRO3V1ZORN3nAODSO4fp+FFLj47rgOizg+clgyWNGlKKWMbp
	 ZPzq8HxYvZ05tDu3fg4LrukjFQ1bKfIodF+6H3I4WAXNe1gTOu2QTa+UY70IrLFJ/geJQ
	 tCprxF+DnbKekFwV3Va8lMkg3B1ZjmG1AQed56+Pk5+G2PCV2BCuQ/BWjtmY2n8KRVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756232;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=FFrozymnWbmFZkLGXSHUuvS+Ij6GpVn/FocLns4TTeA=;
	b=yxXkO/VlQVtV4/MFLw3MmSMFmhdQld6x6LlmE9evGdgydWVQSIsPeoRSb+gXgTinGJsw
	 BGCYIwXwrojwEg9aZa5JYy22NJKQbJGlDRR76AFYsxodM+Z20uV+5nrbmfluzAqbWFb4d
	 b1M0XvaaYifqDw2070KQKvePDYxF2SaV0pOk2LJcgEgwKYBFvoJmbC5QpVRN2tqR9Q8r3
	 MmWO5eecq1ofuYVaSsnDpJBOCOUwuSm/L1KURPZdl7XaLMhB3QVd+9yBuNtMJxXfc1MVB
	 iU6uIvRrEOwFJ+ez2xnpm/2G5eh/zGr5noElFlttfYIWQx0PjNW4VAyRxG/PKBBMuZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VWa3rYxb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A74D606A32F;
	Tue,  8 Dec 2026 18:57:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VWa3rYxb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4805A1F0092B;
	Tue,  8 Dec 2026 18:57:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756232;
	bh=FFrozymnWbmFZkLGXSHUuvS+Ij6GpVn/FocLns4TTeA=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=VWa3rYxbS2Q7aZcVq/tKCeLjSiWRA8QMkmm42Ov1vu3hzs4NoeHOp46q4IZ8jaRZL
	 wnEgxVk9zqj2YKhL90trp610Fwyt0rB7AU15ZOtM4CK99uRzq5QE0MQjJSUEXMGnur
	 YAIHJ4+SyOmkT6KR662Y8AnzWH2Jsq+VWzpcFkEZeITRXLRGmnC5Tp9Lv/YkMP+Bqv
	 0vF2afNphnyEt4hWnEAMW0HEhV2jd9eginNgehd1eDRu96wUbS7LZLnUvg/d29pz+O
	 QRiCjx9c6dUnjfKX07Rk3b8XLcFt8q/T6HukHmzCysX2C4RhGW3Tav2PZFagjMEkJc
	 cnA8zhZ2V6rAQ==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, linux-sound@vger.kernel.org, 
 Lee Mann <leepaulmann@gmail.com>
Cc: Baojun Xu <baojun.xu@ti.com>, Shenghao Ding <shenghao-ding@ti.com>, 
 Niranjan H Y <niranjan.hy@ti.com>, Waldemar Hamm <waldemarhamm@gmail.com>, 
 Antoine Monnet <antoine@montane.tech>, 
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, 
 Matthew Schwartz <matthew.schwartz@linux.dev>, linux-kernel@vger.kernel.org
In-Reply-To: <20261207195132.12285-1-leepaulmann@gmail.com>
References: <20261207195132.12285-1-leepaulmann@gmail.com>
Subject: Re: [PATCH] ASoC: tas2783-sdw: only split the stereo stream when
 the amps share a link
Message-Id: <179674801826.6344.7954764304855035555.b4-ty@b4>
Date: Tue, 08 Dec 2026 16:40:18 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1162; i=broonie@kernel.org;
 h=from:subject:message-id; bh=jHbHi1WV/V+/uHutwhpkgUySQae0BouZpkRQQVtrRBE=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIlglnE/qiXV+yOfDCb2fh0eOfRK1Xn3nKH1d2VmD/5a
 IoYY+a6jlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEykbyfDf4e+PyE8AWfMr/bI
 zYmcNU9lV3Oxb7r7q56lZQ9PL2vcUcbIMGvzFwPfQyt872TfOh494XskR/a0SZ8WnX6wuHjFGva
 9bnwA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 07 Dec 2026 19:51:32 +0000, Lee Mann wrote:
> ASoC: tas2783-sdw: only split the stereo stream when the amps share a link

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.4

Thanks!

[1/1] ASoC: tas2783-sdw: only split the stereo stream when the amps share a link
      https://git.kernel.org/broonie/sound/c/29993a4d8c8d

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

