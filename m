Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499149;
	b=q5b+CppwVlhGB/p0y6aE6aDYo9HI1mTTEnX2C9HER2nUeKa5cUCxyZt/TAtK0sKLDPgP
	 AB5T1gqOhZimNQsMIeuqZCTWXZayOgyDWw/6BuD2aDep2x/P5h1FXxkC/O1lJc1p0PUUw
	 6yQaO2ZYRl7hnOa5SV/4iuSSET5AcWSBfxmDBgJRfWaBLyT89cRUijQYRu7a7P1+iHTOh
	 Lj8KbF3YNwQ/L4s6KSXwFlP9A0XcaCEcg+iyx7c3jDwupNfjwvEq48AVAWGicmB/aD0yN
	 SyUG27/Oueds7z0GPwesmDZ1oEpcDjqLY7rVWbuWQzJw2f6JgOjEtolDrRwaczSitog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499149;
	h=Received:DKIM-Signature:Received:From:To:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=2ZhuRq93KA3JT9chi7cVJ6Pas/85CKmnlsMAgbRcWCk=;
	b=PyPswCDv+UStokQmZnvU2c/5q/g58XDx0ZiaXXU9sCw8GJIWOq7dOQ5F1S+ykIxFqKDB
	 PiQEyaTNzHU7UXED+CFQzbQFmL2IUcijjRr8ItWbKp4bGS9Zaz0Tg7hjdeUfbcXDZ2rfv
	 +xx4uUH2aahInHlUTLTMf8AbHEfPsrMdwJTX+3KuUE1TtuYF9KGXPb7l177hQiLkw1EeK
	 cUKNqJMsLYKupaZKk/h+BZnVuuR/1MXtJ1xikDhIbhk50QgKlU0oM0GAgn6lzxHTxeIXn
	 WvElcFtL1t3pUdTMuoz3M18VYosk8fwvugqZZYAcYlUeYXqV8qj9+kbgT2eZOvp3Wag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a6gpSxQ2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7CF8606A683
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 23:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a6gpSxQ2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 563481F000DE;
	Mon, 28 Dec 2026 23:05:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798499149;
	bh=2ZhuRq93KA3JT9chi7cVJ6Pas/85CKmnlsMAgbRcWCk=;
	h=From:To:In-Reply-To:References:Subject:Date;
	b=a6gpSxQ2NkUw+BC2odoOcf8LR8vGZM1DIkS6RzfvNTRv/grND9L5Wcq8A6yrcOaM3
	 +ejWDztSe9YHlEeAMc5Vd/IEQ8YnqJQ5DyUJIrapxV8sS0MaTPYQIW7vHPLbrcMKaX
	 OR2U9v07v18dQaZcKNjhS0camHtUZaKkvLfZLXhbZy7ZiX+E6B+h7WN/YWnqlMEiUX
	 PTRBjICoBsGA/38gyZUQvcZZW11Cxynf8cCwfGkmaTNHo/0IwEn8G6Dk1Si5SmTcY0
	 KEsphkDPaev93Z9B1l6JpFRBdBhVB3LoiWMnlCMVw8GcSnH/nx28iMhOfH+clqPSCR
	 T5jJUSd2Y1mXw==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 973F843636BB;
	Mon, 28 Dec 2026 23:05:47 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com, 
 linux-sound@vger.kernel.org, shengjiu.wang@oss.nxp.com
In-Reply-To: <20261225092233.8994-1-shengjiu.wang@oss.nxp.com>
References: <20261225092233.8994-1-shengjiu.wang@oss.nxp.com>
Subject: Re: [PATCH] ASoC: ak5558: Wait for register access on runtime
 resume
Message-Id: <179833110003.962067.5959278144993956508.b4-ty@b4>
Date: Sun, 27 Dec 2026 00:25:00 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1143; i=broonie@kernel.org;
 h=from:subject:message-id; bh=WJviIuPsBk5WJWbvPZkMNrBO7WlK/VXzuMNyYdk7a84=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKNXntzmL1WN1bd7/pbqer5Ed/WgrIrbxfsYL/5NfnSA
 anDi9fpdpSyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAifXaMDMcfN879xbrFiXuW
 5Mn2uRcfXbyhahZ3edl730u5S0xfsl5lZNjsEuUu/5X1xZLl593cd9bHl/21MyucNGmml0Hk3gk
 90mwA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Fri, 25 Dec 2026 17:22:33 +0800, shengjiu.wang@oss.nxp.com wrote:
> ASoC: ak5558: Wait for register access on runtime resume

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: ak5558: Wait for register access on runtime resume
      https://git.kernel.org/broonie/sound/c/007f276441a1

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

