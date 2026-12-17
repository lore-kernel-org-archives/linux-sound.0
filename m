Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797988305;
	b=UCMV+b+MJB5mpxIhsYSmTTPqOoptFQI0Y0Qt1ctz+xVU2B6mk6fTFnY9RLvSZraXQJqu
	 JcBTB/1mSj2beBOloy3cizUx0mY3vL8CrjmoEkEpzqtHzx7w7pI03XJlS7uGGzkTBOiwG
	 UGp7qyrLLabGUPHrwSomFT5RDLwOOGfYoFg8KShi1UkUYZX7m+hwfXCvG0SBcUsAlaeGH
	 heHcliqVgqAEGJwf2PRIbiup6Xcdx5mbPDLy3lvdMWA0LqXQ0gRJq2TjMzE4j2nqzB7VR
	 DMVHg8czpdr+8oBj9KeEVtvuaYP+qHGZbiedpnwJ40UDxTAqCTJFYJWRLR1SlGB5PFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797988305;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=bbKkWR2xic9DYLR9iYfQa3zE+H9Ywc8d0eFkgJtspdc=;
	b=rmU84HGnY68UpU7IRaQIZkVWObElaad5WoLkzzYB0l71PPsQkFhPkg1j+d0id5DbJmut
	 xMEBdqHvNX3Eh4mQWF+Cm3+/hHblzBcblta5BiYzxC98YGpY4MaP6aihxUDLwin75jdNk
	 aYjetBd6bHS4Y1jUPl6UIdW6gI5LgpstCO8Ml2LsWNUbYBZcZFhdz6B0U+/vgVI5PhLAA
	 eMbjfeFG9c9X5oqUJglRRfYmPFsk6YZglqSlo4vberQhlAEaOWIde/nBYzUMd5Vpiu1K+
	 5jF3n0MZ8Lx7yxL3vRVcFBH/jGMDkBA6efi6bI9UyAndZhP3CzhEiIi4t9wfTiaMc9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E5Hziaeb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96A1F606A336;
	Wed, 23 Dec 2026 01:11:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E5Hziaeb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 547691F000DA;
	Wed, 23 Dec 2026 01:11:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797988305;
	bh=bbKkWR2xic9DYLR9iYfQa3zE+H9Ywc8d0eFkgJtspdc=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=E5HziaebHNU609TIS6q38Ddr/BwCsH6atV3ORdbSxGu8mXH5f4YyGkYYVNzTGxXzU
	 W1MBPsWO1hVa3TudY/ppjS65V7F3vN1oLSSo59Rp7iXAuIA/OSRU3RrGlZHIVc0PFE
	 Yj1pBikGCZQlYb5D0RcwBrOtoMufLoerFaICLn+MItrQTIwfGE3O47ZqRfPdKCbq7a
	 o1TtfsRRA0dlZZY/kkeBz5npvFHhfw5N616jfih0Ev/T9eTSv3K7ZVTIvJeB6jZdck
	 F2A36SpiW5qnHjG/lW8MSfc1U2Pvx4WWHzj+fyxHU4uqPXFJjC13etcbEHlkoRL+rP
	 /UQ6tHrDSsAIQ==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 86B463AC6313;
	Wed, 23 Dec 2026 01:11:43 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Cezary Rojewski <cezary.rojewski@intel.com>, 
 Liam Girdwood <liam.r.girdwood@linux.intel.com>, 
 Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, 
 Bard Liao <yung-chuan.liao@linux.intel.com>, 
 Kai Vehmanen <kai.vehmanen@linux.intel.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Tim Helgeson <timrs2998@gmail.com>
Cc: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, amade@asmblr.net, 
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <94f943a5-3432-464d-8b22-d155a3998157@gmail.com>
References: <94f943a5-3432-464d-8b22-d155a3998157@gmail.com>
Subject: Re: [PATCH] ASoC: Intel: avs: Limit volume module lookup to the
 control's widget
Message-Id: <179752971361.285774.7647821249493532580.b4-ty@b4>
Date: Thu, 17 Dec 2026 17:48:33 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1154; i=broonie@kernel.org;
 h=from:subject:message-id; bh=+ospYMw0CIts4JDwGVOazF313P1K1wu54jM7y08bbOY=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLK15c8/DIvQ9Jtbcor9/geZW0dWbZ/HHXreq3Fe61VJk
 32vVq4T6ShlYRDjYpAVU2SJy+J+WV/yeg3fwYVtMHNYmUCGMHBxCsBErjoxMsx683H/oruWy5h1
 Yuf/iVo0//Npq/bP+U8tRHfujWgWuJ/C8FfqP3ONwQ7RlgaN7mf5f2yeeXwO3Dll12Hv08y5E2T
 4PzMDAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Wed, 16 Dec 2026 10:33:06 -0600, Tim Helgeson wrote:
> ASoC: Intel: avs: Limit volume module lookup to the control's widget

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: Intel: avs: Limit volume module lookup to the control's widget
      https://git.kernel.org/broonie/sound/c/29f33ff14321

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

