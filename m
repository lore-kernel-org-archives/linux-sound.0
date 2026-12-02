Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300203;
	b=2F3pATuQjk8tGo5rz9UilL2ByWrdSyVWtp/1Vx3AZjto0jA9nfiK/ulOlbrqT8ULfy+h
	 nXk0pbZ4SOWe80+fkNOnSXl6H/YYpc0O2xyA4n5iicMBEYXVvZlhUxyr/ObMV+jFIY/1D
	 uqlGlhCApjwtTBiseeefdP+0P8HhzMG7D52VcvcXcBlehqQobwaqyasxpboPQJo3cbiWB
	 6oWZ/Dwkhn3xR9YKa67SoOPoM1KyWqdLPXHjyV5qHjExPXBZ2Rc6H5zqOup8JMIuXCfZP
	 5u9vM8lo6VFpscKEGJGcp09QLJW0PUEjd4lSQfwLcQEMAQjvIGl8bjnCFgMyCsgBgWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300203;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=K91W2iotJvkeUUyueZt5HH6KePP1hnsoCDJNUR5+nyc=;
	b=uRjohZ3t0q+h+ftJBqDkbmmdbVSVzux2elWUaWEAN8ZNpSibPy8cfpyS7IG6imGZlx/f
	 8si3t+hBIiNq1NLpNbmndjmiMTlyR/dtll1SPM0wHI4C+rUUZH4QMVTFEZ+KPTqSNMtza
	 VhSGBeydoqPx5OdsZwvfHcVd/vCbK2XT7pFAdwGPghYBcA2IKwsPUPTV9yXj/eKVnTNlH
	 22ZKbps4DkcAqC3evqb7hq0tkTq1dxzAfiwSsbKSMqL6jp+udOTPzD1DEhIjY3UGPLloq
	 btsXkFSB2iLMh6179uoB+FoJDoqxg+QZj71YNOg9Jzz6Di7ckPE7ZjWJcuusycnV6Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A3NFNPOv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68FE9606A336
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 12:16:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A3NFNPOv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D64461F00923;
	Thu,  3 Dec 2026 12:16:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796300203;
	bh=K91W2iotJvkeUUyueZt5HH6KePP1hnsoCDJNUR5+nyc=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=A3NFNPOv68wRLDlynH5lPO5Ys5ol5pvNwECOZm6D5lpjJhDroLoeVgHFhNsoKfYQD
	 i/qipEH+Ha6avn5AM//uC24vMCwfrR7DcgK0ynkCRcJzI4yyyhuVB50U5rI3HmwFuq
	 9/KiIz72pmtuNBbwzfbxt27c+boLmYEXCRCiVVDmFihIeTPxVl9usCuuPYhxahPYFF
	 sPsfrJ9LMtG/0xgQCGoIv+JFDYPKiK7mv+hqYcus6mPKYgy+ow7m1qMUOQN26ejTQP
	 okl2bOdzAz/zazi+mw6qngb+6qfRpgJQrrtzgBhbaJD0ulGEo07BLEi1TUJK9eSeq4
	 OSsX8l0AIsw+Q==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 13B9C35AFBAF;
	Thu, 03 Dec 2026 12:16:41 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: lgirdwood@gmail.com, peter.ujfalusi@linux.intel.com, 
 yung-chuan.liao@linux.intel.com, daniel.baluta@nxp.com, 
 kai.vehmanen@linux.intel.com, pierre-louis.bossart@linux.dev, 
 Vijendar.Mukunda@amd.com, perex@perex.cz, tiwai@suse.com, 
 chao.song@linux.intel.com, rander.wang@intel.com, 
 Haoxiang Li <haoxiang_li2024@163.com>
Cc: linux-sound@vger.kernel.org, sound-open-firmware@alsa-project.org
In-Reply-To: <20261202121553.104928-1-haoxiang_li2024@163.com>
References: <20261202121553.104928-1-haoxiang_li2024@163.com>
Subject: Re: [PATCH] ASoC: SOF: Free pin bindings on widget setup failure
Message-Id: <179623188063.888730.15555151336992770302.b4-ty@b4>
Date: Wed, 02 Dec 2026 17:18:00 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1121; i=broonie@kernel.org;
 h=from:subject:message-id; bh=UCCKfkZ1x8bSjyjfOa7pbsXi1fij60XMIPagogdLZQA=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIFY1cwBRxeE/PhSHN9+r1TjUFzGxr/X6tbNFk04qKwk
 ULHU8E/HaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZjIojOMDBvvbTm5ICMy5Lt3
 wiqtWn77WfeZ5a3qTtrXbwqSFksysWFkWLM4ZN5z0Wn3GKr5elYcODf96s6Cp/+9Yp/8+HaKsXL
 vDFYA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Wed, 02 Dec 2026 20:15:53 +0800, Haoxiang Li wrote:
> ASoC: SOF: Free pin bindings on widget setup failure

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: SOF: Free pin bindings on widget setup failure
      https://git.kernel.org/broonie/sound/c/16b4c621221c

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

