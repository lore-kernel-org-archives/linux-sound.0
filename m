Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667559;
	b=5Dfe62P6UL/Sw1RPUJWt8Plak/Fa3XL9Dg4ssMTVd5dpTgn4Joq26JOthi8lENCQCL1o
	 kFJBXKDlinW4VZSwq0trbwBxF4WUrnUs4r876xNUOhs7BQY2e6Kvsvqe8DVUTUL7uc1/1
	 S3vQcJY5MCW+RXf+AlT67jmrdv3wV8dJPd8YXKQc7zSapZW+zSh4Ch5jzAYSZP2GOkLSO
	 rPCZRT7fcoIl56IOdJ9B2ZKxXyDxOxoDT/1F3mo/OGob8L7TboZRFmS7lIvlERL3qLbyt
	 GjY4MoyoNcdxd8pYEHI0r8ux9b+oe3fxefTve7b6SsFr3Sd+vWMRb16n50aIWRQUoug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667559;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=pnA6ljF2nGJvAYYKWGR6oXjaA00ekHZcgv8NgKFlYxA=;
	b=d+3cacPapQjCqr/hu3e6jKXNpb74RJDrE/jX/lZsUDsQnf8y6GU4yHJzLoMV+vasS3Z0
	 xhWXsVUGTI9d1Ivigi/sR+052EMHjgInBR5xnjSib5Wc4SwzRYYtpuDO1ezEOHVdQgQfY
	 zoiq1UEB7+3BFjV+qygrCBHhk1/ihBOhfQ2IG9qwveRFxn/miEHBGRXh6XOszPSElaIb/
	 sfKRLiyXUbZlLX7f83DRJ44geNXLiRtU37XBdNsPOP6WjxOEV6qDldBlmdbECtG0r/zHz
	 gEL1nlJ/Vy9TnGlHJuXbMuAI+QUypcylNWKWZjrXQ6fizOVHJW+JMI39heaChxGdzSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qzr2fchc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F23C5606A695;
	Mon,  7 Dec 2026 18:19:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qzr2fchc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03AA21F00A07;
	Mon,  7 Dec 2026 18:19:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796667558;
	bh=pnA6ljF2nGJvAYYKWGR6oXjaA00ekHZcgv8NgKFlYxA=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Qzr2fchcI1VwrVwpJ/15n5DHHG3AddPT4x287ziJVxRTHOPrHy/hViMb5873qq17O
	 sZ7f4FO+ilqN7fZ+zOcdsmWR6+MrJA6f3K6tfwsaLuL1nSu1uspFpghYY3EZt2rSMc
	 JKj3M8hGozHsRIXO21WoVfeO5Td2cVjOqt5D7R7swVEcQFGUo0jfSiAsW8WOw1IBhS
	 UfB9qdmW4lMbe0tqvCQUSelyYEeXuf6UF7Ol6boWyPR7572yGhzkmoQX6E392+WtHz
	 MGYQQEbr/+lwOUNfKP4zW4Q/fq7Y+ol3J1XKgZMwyzKced+K7BB1qgjJpcLFZebPqa
	 vP4+Bmx4WMc6Q==
From: Mark Brown <broonie@kernel.org>
To: Richard Fitzgerald <rf@opensource.cirrus.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 patches@opensource.cirrus.com
In-Reply-To: <20261207105206.21760-1-rf@opensource.cirrus.com>
References: <20261207105206.21760-1-rf@opensource.cirrus.com>
Subject: Re: [PATCH] ASoC: cs35l56: Delete bogus dev_err() in
 cs35l56_runtime_resume_common()
Message-Id: <179665408978.222727.6889927151170368951.b4-ty@b4>
Date: Mon, 07 Dec 2026 14:34:49 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1168; i=broonie@kernel.org;
 h=from:subject:message-id; bh=782mEXCoOhIhJZFoW3XxOaSFEHlDbr5YDzFqRsThfO8=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLFfiw5rFt54ZJW22XBF9d3Kv6do/L8jkbjhP46id8ay
 ps//3o2v6OUhUGMi0FWTJElLov7ZX3J6zV8Bxe2wcxhZQIZwsDFKQATuRHF8M/6d5LHib6729PN
 Zbd2BZatnfHi7vkXK9XaYk6+nF932oyF4b/L253nl3aF5ctqHU5m2517/L/XnLInoo0hX+Um7Q1
 sPMwJAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 07 Dec 2026 10:52:06 +0000, Richard Fitzgerald wrote:
> ASoC: cs35l56: Delete bogus dev_err() in cs35l56_runtime_resume_common()

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: cs35l56: Delete bogus dev_err() in cs35l56_runtime_resume_common()
      https://git.kernel.org/broonie/sound/c/f1c6daf51d39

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

