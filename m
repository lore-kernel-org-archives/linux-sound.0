Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798322983;
	b=zvyRZRs1inHaeci3bbfuzQKKLhoi9qrh3B8MLkFlEp5RYNXqMcL0h+BCVodgNKRPel5f
	 X085VPDAJ0xWHhI5rm4d1I6u4Rx8MPsYUHpRIn3D39nFEigMilmVBbzqoZn3w8tLF449V
	 xaYiKCctMmXifo3vDSxXBPBchEX1TJbbBXDo6pZZP7KRcR36hqHzB0yp/Hk2k76ubEkJo
	 NMhNGOVNFD8QR+ki4yZirOk3NSbDadYrGks9FVvmrjO/sQ247YMjYgQ4sLz8c6o5oakOB
	 IvMUJFWz1kV/wjl59IM0dP43BUds3uCTCe3NDCxB2JJwYwyGPp657W1HnZJRbkpHqSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798322983;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=tzL2k1rxN5wrZEKnBqnSnqoagabGs2/Pjy1dSoPF7wk=;
	b=tYaAG7dAKzsk/ZvPlxoo11fTFoRZIL1aAJJA47BRFA0TUY1IOJAJkzCGN+g3KOuTQU36
	 IaV1oHx17+95fUS5DtBmWo6QxT8e0G6OUiw6Ejrn2BkUcIRi/Jsxlhk9Aspn2r9LqNpY/
	 2LbKMVLZnOJAMqra6NQm7e4y42RU/nPTaBtOyNORwaUdVAZP5nUglw9v/SGuxFilbmiWB
	 3IeNARr4dp3Rmf6YNiyiHynhMFbfybHxZPgk60ue1Dnhiz2hWVOusawe5fMgBCgYHBgn3
	 oscyCPGURH3WlXc/MJ1iZ3oA98ns2xaDqgserxz5pOH2uK2hgimA4JJqYm+o2zS2QYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kdnuIaq/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7024606A334;
	Sat, 26 Dec 2026 22:09:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kdnuIaq/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92CD31F000DA;
	Sat, 26 Dec 2026 22:09:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798322983;
	bh=tzL2k1rxN5wrZEKnBqnSnqoagabGs2/Pjy1dSoPF7wk=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=kdnuIaq/gpdUcPBTZSWNEnDjehS12Ss9EJAYn68N0l/8zNMCC0VSUS3ocUxVKvF8d
	 o88gxyztrthYXvvA3qPyfJH7c5WAiYSOxRvPram3ZF+UC8sclkZ4o6tCOGaHnDx+P3
	 ilmL9a9zu+Ltd/FzBESXldkzAPBnXIPcMEWenkTclVQhNcKv3SPc/H3bUPjwD0TRur
	 9nzuuSetbSy9hkXD+KElrb+XWEdCxFRl/emOiWl0np91SzCCeR0yf1gbogWzWAw2NP
	 ribkA9MpKmrxtfJ2F88TFpBu1Dt5wcCjt5yoXzQ2j7s6kiZbMN3gseXJLLB1TF47C2
	 bMURPt4ZH3gFw==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id DD7493EE080D;
	Sat, 26 Dec 2026 22:09:41 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: srini@kernel.org, Yong Zhang <zy349931@163.com>
Cc: lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com, 
 linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261213140729.11981-1-zy349931@163.com>
References: <20261213140729.11981-1-zy349931@163.com>
Subject: Re: [PATCH] ASoC: codecs: wcd938x: quiet impedance ramp errors
Message-Id: <179812847501.962067.11948638127197482929.b4-ty@b4>
Date: Thu, 24 Dec 2026 16:07:55 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1116; i=broonie@kernel.org;
 h=from:subject:message-id; bh=Js9R0iX1T6HauBLQRz6UxyNeRmdPOyj32sK+BfMskiY=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLINrFXnH2bVPfqJeWqJCLNlVfea6WKBsTnzpxSoFvd8v
 iekclOvo5SFQYyLQVZMkSUui/tlfcnrNXwHF7bBzGFlAhnCwMUpABNZv4zhr+CGw5XlDtpPBTTt
 OvqzvFWd842bo67IGR8yaL9lOy9NjeF/5dr+dCfFdae43DuyTskUu05Pet81u5jJzV2O3dz51TN
 +AA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sun, 13 Dec 2026 22:07:29 +0800, Yong Zhang wrote:
> ASoC: codecs: wcd938x: quiet impedance ramp errors

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: codecs: wcd938x: quiet impedance ramp errors
      https://git.kernel.org/broonie/sound/c/f0c110f765ce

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

