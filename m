Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798322987;
	b=ylKzo0MakUUvG31yDnFe0Z+0B9gVVCEl9AMwc4X/tSfAmpUUISWm+7yHp9zakYCW1zVv
	 1L5jhzTy/aUQq0TYYi+X9AzdcFxdHLC91ehNVSaV0kuU7pwQM24/kiN/1e8NIP9kTjTAD
	 Cm64z2mtsexqR7qKHFmUlMw6ptuhyu2weHMfGvHmI0rEnOZ9jtMaDboegzUTWr/aFnEgS
	 NtbX8Oe2zZEXuT6GNQyoBWzOVQe4fj7AzHbtMA+LvlVFC00aZZL2ev7n96oBtXv3Vbah8
	 y22diV0ZfHbvOYDUx5CjLhpasH2VVLAEwmEPyCMes+I9szPaZyw60Bizj+wAY7wEB1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798322987;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=nglev8t2/fZeL1EwXIql/ehQsxWmy6OF+rLmCmkkXnw=;
	b=T4+ORMmvK6Lbb1xmINkCZFXWnWemqQLYodG3w3txUpw9SBNF/PjiTa1Ov7DLjBSZZ5IT
	 yo8VAbgyGlEWiE/4fQSXZpaz+qL0rMLGYN5gvvQv2BmhanZ+H1yLb6pezWcreM09sCH7f
	 qFwfbH6+pSerAb9UAKA63wqY7OUuU1FwAB+QFJQ7uKzhh7B3fPSPLVeF98Zu1DR3IiR7G
	 P3OZCBkqjYh7eehGAnEKByI4Rc2KzDf/InbgOB1xnfPgkU2TntjrWshN/kGAbQ8qX54za
	 7t32vZEefJTQGtppswgkZTngaclOdh55WPEziF6slOEVNIs7hec0drktszxrM4l4rqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eT3kca4m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35DC8606A320;
	Sat, 26 Dec 2026 22:09:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eT3kca4m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E23601F000DD;
	Sat, 26 Dec 2026 22:09:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798322987;
	bh=nglev8t2/fZeL1EwXIql/ehQsxWmy6OF+rLmCmkkXnw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=eT3kca4m2uFOJwh98CTuI2oSYIvOrKDtwaff3miKuVmY++wTGi25C0P6tFmz7ZmWw
	 OG/Q+b806oMo/O4fgDk7j9SJWjGuF0hf4GIpXmjaplYkYy0VwBb1i7ykxgE9/Gf/Hh
	 Q21G4NPHhJPu64uI+GbAmjxnb8jminusjxYIq+ByVby1t6roDU2kUYs1MxC310Fh/Q
	 Z5v2PRWmztisimtqr+vMtpBgNi3J60QFbEU/lS8pQ2W8G1S1FBRGAkmaLrAMPcqZxJ
	 9GfL3OviTw9c1gfjuF+7AyeI9mEpyeTLfMMg6Z562NXv/mbZkrz9XwaVg4g1Ul8zPX
	 Xpwj0wl55sz1w==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 28F483EE0832;
	Sat, 26 Dec 2026 22:09:45 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
Cc: marco_giunta@outlook.it, lgirdwood@gmail.com, robh@kernel.org, 
 krzk+dt@kernel.org, conor+dt@kernel.org, perex@perex.cz, tiwai@suse.com, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261224044129.2437022-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261224044129.2437022-1-xiaqinghuan@mail.ustc.edu.cn>
Subject: Re: [PATCH] ASoC: codecs: aw88461: power down when recovery replay
 fails
Message-Id: <179812477693.962067.13895106851547680464.b4-ty@b4>
Date: Thu, 24 Dec 2026 15:06:16 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1136; i=broonie@kernel.org;
 h=from:subject:message-id; bh=Vww1HLr4ZtascEPQZ8smjQ44cpazAtiqwk8+UAcBs+A=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLINrDXvzgjiWLj6fKvPJfWmnDmqYtH+ZX0T3LZ7HN+Tz
 m7ry3mto5SFQYyLQVZMkSUui/tlfcnrNXwHF7bBzGFlAhnCwMUpABOZnMTwz96O1dJgTUaX3Vv7
 eeKs3FJLH758qVvHWXA2JGUhY2T8BUaGL0HVrncmNj7rvtzmcpGz47KS8KMta2Qtl3xQS/NaO1W
 TBwA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Thu, 24 Dec 2026 12:41:29 +0800, Qianhui Xu wrote:
> ASoC: codecs: aw88461: power down when recovery replay fails

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: codecs: aw88461: power down when recovery replay fails
      https://git.kernel.org/broonie/sound/c/daa6b7e7c20d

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

