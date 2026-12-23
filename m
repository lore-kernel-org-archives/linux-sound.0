Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798072060;
	b=HX8cxzlFuUwlfFIpc6w2E7R3Q4B9d/Uf3XuyH+AnoI1Eod9NbUFC8iFzE7Q1rkGJMLMS
	 fQjXE4p3ZvjYrUOSZiQG4XK+2dukwZ39IRhGafuatz1oCsUanI+CqiegZ1XxUTUQEMdqN
	 bb/E5juCzmvt6FXyIhJVI6Tzm5xTYhgLPz+hVaeoKfNKlh/7U7AEbG0yRBQxZF5fkuSk2
	 7nlKxWoT8z9Q7FcLlDg+4QnzDxSWjETirLt7+zD3/xV9dCnfS6l/eRpL3/+7pp56nTyvn
	 zWGCSmVraUQyW3wjCZMzCDv2weXQ65bOzJsRzvwSmdzdOYLXDsxbM1nAaZPktz99wPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798072060;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=6n/Si9m/yprXBr4QtSKiB1bTj/4iPnh4zsV9otDoomo=;
	b=1/aFw83RSH+R6o2JsSLP6tx5j3XkbcHIk+Gc8cHUP4Vi1U4rLq0JSESUVeNJR2RqweHe
	 cKwpzR5uzbuKawHrajF7i1oO5j/BA+Hzvt7nnsmgvIv70qmkC9xDyF/48erwBEqcbhHaJ
	 FuSJSqRkrJ1dsaV11weS5CZ1T5bhL685rsE9Hc0J17b2KwM/jWuy5NZ3kmQFaOEkQkryW
	 bJXq8LDgDbwD2NHPWZuZnxK3sZMmqWbHb+/lY1Io/HxANUTnvdpKZGStyx6ZAKp6l1wVb
	 2QrpeRBEw+JBN35MthocLkDb66NhWtT57095n+aA7aZnWoT7vIULmN5UzaEImm6c8WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oL9qpf1r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48664606A680;
	Thu, 24 Dec 2026 00:27:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oL9qpf1r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F01421F000DA;
	Thu, 24 Dec 2026 00:27:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798072060;
	bh=6n/Si9m/yprXBr4QtSKiB1bTj/4iPnh4zsV9otDoomo=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=oL9qpf1rI/v+qSdzTDlztHRFByR2hfcfxpRCMKkGraOiHxQJuv5uComvxbacWJZfa
	 ognwT9/efs+ew2NCtG03oJqJqAVldvLFHs1gjjF6Yb/lxN2S86vIezGHbXMCQPWyUt
	 tL+pzyI5j/vnkCJLp8Jv2vwsYkU/g24fm1UrLT4Srh8W9VoupoUYOb4g9NjTaAqRsm
	 APmUpltklmcatuPKXFurS3pWVbxQqOBOso2z5xawLpLOqqrbcO32jY+N88duPRBncT
	 xjZxs2KoP23tVlFNRoVnua3DMUtrrIDKXbn6tl8R5VpkuBe8s0Khidy6529ev6nFGn
	 3/CW4FkFgMYYQ==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id EEC0B3C1C991;
	Thu, 24 Dec 2026 00:27:37 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Cezary Rojewski <cezary.rojewski@intel.com>, 
 Liam Girdwood <liam.r.girdwood@linux.intel.com>, 
 Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, 
 Bard Liao <yung-chuan.liao@linux.intel.com>, 
 Kai Vehmanen <kai.vehmanen@linux.intel.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Maciej Strozek <mstrozek@opensource.cirrus.com>, 
 Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, 
 Ranjani Sridharan <ranjani.sridharan@linux.intel.com>, 
 HyeongJun An <sammiee5311@gmail.com>, Deep Harsora <Deep_Harsora@dell.com>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Luyao Bai <bailuyao1997@gmail.com>
Cc: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, 
 Jairaj Arava <jairaj.arava@intel.com>, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261221235621.1020808-1-bailuyao1997@gmail.com>
References: <20261221235621.1020808-1-bailuyao1997@gmail.com>
Subject: Re: [PATCH] ASoC: Intel: sof_sdw: Fix sof_ends leak on aux
 allocation failure
Message-Id: <179806094873.962067.11109432310408647639.b4-ty@b4>
Date: Wed, 23 Dec 2026 21:22:28 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1145; i=broonie@kernel.org;
 h=from:subject:message-id; bh=SDMwBlfqpVk9aFM7cGksz/3GPPO4ZtwuMaKsTcutkYI=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ10n7u6kwKOSbBVz7p50W9yaaFL4uC5l6Q+6XMKm7d8
 tnvc0hkRykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACbCMIOR4TW3z8ed2ixOL1Rc
 Zyqtf6t4luVqaYdp94Qr3v4/5i76ZsDwT7FMzUnp5wxvcfvua58iE0KWc8zvM1FzcDCqPTPhwPc
 nbAA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 21 Dec 2026 23:56:21 +0000, Luyao Bai wrote:
> ASoC: Intel: sof_sdw: Fix sof_ends leak on aux allocation failure

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: Intel: sof_sdw: Fix sof_ends leak on aux allocation failure
      https://git.kernel.org/broonie/sound/c/7a0582e0c1e8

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

