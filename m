Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342382;
	b=1ujYOe8ksTIzi2Z3JHiTXWnH4fETXyrtbiAShFYyBUnL8lJVBOJ7pHDOB/f3FHQ6YUnq
	 SL0L3CsY4zNcXtA4EWZ9MCEdXfnQ0g/mBWxhk+9alP85EaaYbya2eeb+1oHlSp+opji6g
	 5u/e4q07aaAcICEC3ilNW7SAkm6yn9hnyE3C3gjQBXkt6BZZ4WIHdLTXa1qrLtVxYw7Wx
	 uIilrpL7OpzZQC36cFG0DFhbCW0NVTqUEWP7EzNppLFpVj35GXRy6eyaLPJBcmzuvKZAQ
	 Zknam8R8mQgHbb5rpAxHuS7PkRxmxv/yYOQ0Dx/DrOx1sMepoISAQoAAr8G+aoIY+ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342382;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=lgthl/U7A96VldrPd/AB5xxxw5h6NpMMlgEeRXLD7bA=;
	b=at5FNrMwYAx6cr7K68YenZjP/49mhUgxmKRvOVHXZl2/dZn7zvR4dLusdTGeRgBinpzt
	 sOyDZVJdyKMPWb/JbO0CE02ncWYy5EJ4p+If6i+6Uv8SlwaROCgW60U067/KNSKggfE+m
	 YETyRg7V0R1u6YDN3rO4U463s0YYr8mTeikOghO1y4gHncIJ3ce3wP2labQ1cd6J8u/61
	 qUCmC5a9t+eZYEgGYnVI2sbCOgFjH5ipZL8wmo8AC8WLPZKlSfFnZpiue8pUV6KtHerny
	 sHsPQyQWf+YgI23glQF4aOrfNcoutLHQJmSJ24u8bbWLXR1silm9XTnDlOPujDMu2IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ht0dJRPP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2D2D606A31D;
	Tue, 15 Dec 2026 13:46:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ht0dJRPP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 193781F00936;
	Tue, 15 Dec 2026 13:46:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797342381;
	bh=lgthl/U7A96VldrPd/AB5xxxw5h6NpMMlgEeRXLD7bA=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Ht0dJRPPfG0qOlelzdBluvioXSN0xpd9xezpdOn9qQuL9vkwiroPp/VQin9yA2N/e
	 S/pfDIiI7C+UVHyd9KrkrUtKjt2XPaLt2sw6b23EAkev6tld0fmwIOGIQCevXeUlzC
	 O6O84Uc5t6xnfpVE51E8tJLccVugF2vTSbrDqAyz2PsSEkQgWFYF7MAS7IgyXapwTb
	 Utpw28XApNJP2B3Xe0GFqKvZkPmOQlxf7F9Q3yZM46QG+HRUZZLdrJ5299n8SBi17R
	 g1iwCdEbbsacG/1zkNeL+PKEdfcjxfu2do5RdHuLmU1DdbtO6i8Rj6GvPRR8Y4itHT
	 h0kKqdNviIfMA==
From: Mark Brown <broonie@kernel.org>
To: Oder Chiou <oder_chiou@realtek.com>, phucduc.bui@gmail.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 u.kleine-koenig@baylibre.com, Takashi Sakamoto <o-takashi@sakamocchi.jp>, 
 Kees Cook <kees+treewide@kernel.org>, Pengpeng Hou <pengpeng@iscas.ac.cn>, 
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261207114039.491528-1-phucduc.bui@gmail.com>
References: <20261207114039.491528-1-phucduc.bui@gmail.com>
Subject: Re: [PATCH 0/9] ASoC: codecs: Use devm_pm_runtime_enable() for
 SoundWire codecs
Message-Id: <179727503786.34690.2216982014319966424.b4-ty@b4>
Date: Mon, 14 Dec 2026 19:03:57 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2353; i=broonie@kernel.org;
 h=from:subject:message-id; bh=eXiYvH9u09qqqQNB06L0+VCFz/u4tIq5dAhmeiIL20o=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIVXVaur5rP9W/bYm7XU5q/jZTyxA96CfHyCgnwzA689
 6JCiOleRykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTAG4yD8Mv5nXbVzucrXRgWep7
 9OMeiSjLWI6D3yKSpgfO+ZTky7U9jOF/jVzuapvP7ixTjvqbN+bqf73mkuge6XyrKXWhlqTznC4
 eAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 07 Dec 2026 18:40:30 +0700, phucduc.bui@gmail.com wrote:
> ASoC: codecs: Use devm_pm_runtime_enable() for SoundWire codecs
> 
> From: bui duc phuc <phucduc.bui@gmail.com>
> 
> Hi all,
> 
> Use devm_pm_runtime_enable() to handle runtime PM cleanup
> automatically in SoundWire codec drivers, allowing their
> remove callbacks to be removed.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/9] ASoC: codecs: max98373-sdw: Use devm_pm_runtime_enable()
      https://git.kernel.org/broonie/sound/c/c6bf25c6ef79
[2/9] ASoC: codecs: rt1308-sdw: Use devm_pm_runtime_enable()
      https://git.kernel.org/broonie/sound/c/022c6c0c5675
[3/9] ASoC: codecs: rt1316-sdw: Use devm_pm_runtime_enable()
      https://git.kernel.org/broonie/sound/c/415a81a090e3
[4/9] ASoC: codecs: rt1318-sdw: Use devm_pm_runtime_enable()
      https://git.kernel.org/broonie/sound/c/da55346d84a0
[5/9] ASoC: codecs: rt712-sdca-dmic: Use devm_pm_runtime_enable()
      https://git.kernel.org/broonie/sound/c/316632ceee09
[6/9] ASoC: codecs: rt715-sdca: Use devm_pm_runtime_enable()
      https://git.kernel.org/broonie/sound/c/d7020d5b2ffc
[7/9] ASoC: codecs: rt715: Use devm_pm_runtime_enable()
      https://git.kernel.org/broonie/sound/c/ba6762de7712
[8/9] ASoC: codecs: rt766-sdca: Use devm_pm_runtime_enable()
      https://git.kernel.org/broonie/sound/c/4e06cb039cfb
[9/9] ASoC: codecs: rt766-sdca: Remove redundant devm cleanup
      https://git.kernel.org/broonie/sound/c/1fd507fda070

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

