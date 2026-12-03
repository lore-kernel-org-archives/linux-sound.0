Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796328675;
	b=mK8MoHLpgbVYCPQM/SaJ4LaCXUc6Hdq/+pK9WnqjYVTyBDbGzmDR84nRnhHKsnLpK8Ba
	 9y5/Ef3p0TiJQN+/h8s5+ruQEiRW3yl3GI/x/CmTJUESRTxeAVT1fmWJA+braBP9HrYEG
	 /+11cTIT7aLZcoMA/hX9OmE/XK2v0h+iTFeM/KXXWZIdSkc+iqJNOUCHfpEjqdYqoEzcn
	 Z/xe1WJWkFhPcvBHvi+lUNO+K0mlUEERaaGgvkZXB8soH6ff5DZJ7wZgbID+X+DDwtT3X
	 +084XIo15Ri0QOXG9TDhyQe/UfNLt7bTQ7Lsp13eZtAA+LCIpIX4mlvK8ySW/vuGzkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796328675;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=EaJSsIf/ySfr8MEEbgxsX623zDw/lR7zgrPhs76oeW0=;
	b=00lqrO33p1zB66EZAmGGo6XgAzrVnzjMSDPHRcU18EzQEK+WS0Kg4zipcRLT0WyBa1PX
	 JsASvs4wJEc5meyZBc7VIMWp8xG/NmVBumpHixKeaU7kI3sVjdS8SQ0sivTLkUsK1JkCc
	 hzJctvXw0ai4fWaL4dYphhzXRo+2aq+igqmsXIP7RnpeOhhM5cNNIc+6C8cysMNpXKao+
	 hroyFS3nyPV4Ca6wGxYkLG8CFNFWb3FfI3Y7RK+Rs2iL+S+PN25KJBuCHNU/4IQ9EiOZX
	 /Nh/Cua20aRFDDLYw7jh5dmuMKXU9ccCt04oNh8dL7lymUwid4sxu8F7i2413fh6m8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NNXtaBST;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8389C606A322;
	Thu,  3 Dec 2026 20:11:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NNXtaBST
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC0D31F00936;
	Thu,  3 Dec 2026 20:11:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796328674;
	bh=EaJSsIf/ySfr8MEEbgxsX623zDw/lR7zgrPhs76oeW0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=NNXtaBSTbKHc4P4fadA7OsCFFiPhyBtj8Buu2Qgz7PKy7ZjGreztQpU3LEHzpjX0+
	 PXO6NdydYlFAqED2zc6d9w2RBBHcSXZfLiLsxEeFJdER2s04z/bfUR6OWLi7CQBe4s
	 lsWZ4DqBFgrNdFYD2HGtfGGqukNfZNuaiD3rS9h1qbKUVX/xxOVVQBpwoqI9XoTykb
	 QnpR9Wa50uyZA95qVfHfkJp4Y+/ZpO14UkweNffO2/8/YXyCpInmFR+sHhyhr8COKJ
	 XzVV+MnPwmFTi03USJ2V6KozCFOMK8hTxhHsmfJiUKMt6Tc+z6skePHRkaLNMFHj3q
	 8B6ka2blqwhmw==
From: Mark Brown <broonie@kernel.org>
To: David Rhodes <david.rhodes@cirrus.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Ricardo Rivera-Matos <rriveram@opensource.cirrus.com>
Cc: linux-sound@vger.kernel.org, patches@opensource.cirrus.com, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261118-bpe-dt-cleanup-v1-1-a242f0cd0e8f@opensource.cirrus.com>
References: <20261118-bpe-dt-cleanup-v1-1-a242f0cd0e8f@opensource.cirrus.com>
Subject: Re: [PATCH] ASoC: dt-bindings: cs35l45: Tidy up BPE changes
Message-Id: <179631039909.72655.1943496483260559529.b4-ty@b4>
Date: Thu, 03 Dec 2026 15:06:39 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1120; i=broonie@kernel.org;
 h=from:subject:message-id; bh=VLlbRc9RqeA9cp+a+bFsAVzmVoqCTe4McHdfntlTWL4=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIFz9yxrX593vn3ullCHlvUgh8t9Gl0EDXPatl88rQia
 6hf4OG4jlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEzkkigjw+wQzj0ZUc1Zodff
 zD2xc8V7plJ7uQns5o67Ra5q/dko/JLhf0X/CqYZbQ0GZtaz/2042utsdfeyaHSZj8RhO+VOv69
 xbAA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Wed, 18 Nov 2026 10:31:23 -0600, Ricardo Rivera-Matos wrote:
> ASoC: dt-bindings: cs35l45: Tidy up BPE changes

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: dt-bindings: cs35l45: Tidy up BPE changes
      https://git.kernel.org/broonie/sound/c/4eff51876525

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

