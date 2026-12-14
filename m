Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332394;
	b=PAK5EsE4wkD0+yhP+Kzfkj/wWevnBvLMb81hjpW+/wmVjijQ8X4o+1zNqYoROpJa4FmO
	 /XALQuKIswRNo0fvnIoqrfHdLJU2kqPQ72cjxbfQ1bI9ttv8P9uGYtsey1ln0PC9/MHnO
	 jVQ5Oq5f4XUWRFzGgYlx374K1kxKMJGuf3udm2c1Ca8fb9Pvj2LtQU4K6GuErjMaoXAxY
	 MsDJ87qz6dUy6zQo2B+94SJDsYWchk8QALHPDYZ4HfE0a/BbR4C9CBO2ag4ZId7QPU+52
	 fqVUgrDckxWwY+jz9sOQZr0G1Tg7nYSTTzr8iL1qYuhRtxAKpG02KYI35mX9d3lD8Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332394;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=LvTvDqY8PMCGIuQfosLAzzwElSzHFE2Mzt6bC7DFcug=;
	b=2Yb5CByQnT6TgZsstaE1Tss7u2vDVBICgvHKKnpX6Q8po5hp8tHDkLoflsoHwFD2H4CX
	 wtUYoKaCb60zIMMuvhfNG6ahYtd14YyzOFw9XrXjG/gj6YtHzASHCQ6Z9qj0Fwl0Xb/Fn
	 u4x9xVYUT+/y1sKFh9l2WPyq78fTKZpHLbqkI96cQwm8rZN3jpLKonPnPEXRse3QoD/kD
	 Gb38CaLcy2ZovkXQFci1WqrOIl3XzwPOvpw6eSO4iHodz8dRDJJjxyfk5DcpdxRnTa5eH
	 BUzMA37/0qZayJ3voIag2PPS9EU2LnU0m9D02f7TVMOuYiQs1ltWhb+mMIvAnYHZM0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l7dt2gur;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E150606A31D
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 10:59:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l7dt2gur
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06A561F01569;
	Tue, 15 Dec 2026 10:59:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797332394;
	bh=LvTvDqY8PMCGIuQfosLAzzwElSzHFE2Mzt6bC7DFcug=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=l7dt2gurxa5xmodOzp+aIXFYFp6KFWsiZw5PikrR8mtIFUs0MnwZCEzGuUSRhM89i
	 oBPpbi0l6I5O8gAvlqO0J11WHmQxQ95vAEJ9oJkJO+6QyDRXyxVfX3TuvMhkl/db45
	 t8ICSo+rXs2k2Y2ibMAGFXG39FrytZpRKxaq0H9Z6rCxqnzW5OK3bBfheWkv0pJV5m
	 2cit3UByzAyEAjUoGTe8CQz/PD1xP2OY0gT9ABDqG6oPzuanyfK577M8g7loNEzB9f
	 IgkwfcsVQxZ76M0Xql8YIq/M2istv/3+9etQsKzqZgmXyYyEQq5PsTx4ExBkU1oCO0
	 HpQfwWGOo9rDg==
From: Mark Brown <broonie@kernel.org>
To: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Amelie Delaunay <amelie.delaunay@foss.st.com>, 
 Olivier Moysan <olivier.moysan@foss.st.com>
Cc: linux-sound@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261209-for-next-v1-1-d6202f37668f@foss.st.com>
References: <20261209-for-next-v1-1-d6202f37668f@foss.st.com>
Subject: Re: [PATCH] ASoC: stm32: spdifrx: Stop control DMA before
 disabling kclk
Message-Id: <179727093647.34690.8352018158908462768.b4-ty@b4>
Date: Mon, 14 Dec 2026 17:55:36 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1140; i=broonie@kernel.org;
 h=from:subject:message-id; bh=F3XSVQhUDk/W7mITg3qmpos5h7JmnoJJvvaSAG8D4Eg=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIVZZdNNMu8vFziU+SFudO0V+85GT+hu/fo2zmn4gyOn
 N9f/OTJ6o5SFgYxLgZZMUWWuCzul/Ulr9fwHVzYBjOHlQlkCAMXpwBMpNuWkWH/XrlfWWtjT2Zs
 vn8nRdVWwX9G7ObEVQVdd8X+38wXrOhm+O9RanFb9/U6HbOPq5puXZJLmatuxlwb9ijizKqCs/l
 RFewA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Wed, 09 Dec 2026 10:53:33 +0100, Olivier Moysan wrote:
> ASoC: stm32: spdifrx: Stop control DMA before disabling kclk

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: stm32: spdifrx: Stop control DMA before disabling kclk
      https://git.kernel.org/broonie/sound/c/641c2feae748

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

