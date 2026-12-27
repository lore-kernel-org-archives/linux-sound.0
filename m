Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499144;
	b=O8jvXEViqO8gKNwfApZZYdNAvwfR3vhwoiFhlmtCSPnQmeCo51y7ngIpqAfJJanSVp6d
	 KW+Zhj8WmJKPZmn3mBHOVhv23NhzWAjC1uCTsfg0lZieLGGY6zPSZGDQZWwSE5U/zOtOs
	 zk3zyXH4WPvFAhI/tp+W+4MQUR5YDr/qKuw5hcbMVkj/HLgxn/F2ABzfq2jxIHBG/o4ne
	 lA5rVYFfn9+F+h32lolep8FUXkqlZgryEwLNdXv/yUo48LKJ5uc0zUv+C7yjOW3rjQJst
	 1gLiOaJCw0FKOATTwh5FmxMbMB648051/QlYkwlyGgzOXsnnvBEdiSL6DZF30LTDYJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499144;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=isnGMsiJPGalq2+yuiw+W81rcaebGQZIpR/6dKqwaas=;
	b=njRNSP9YYm2W0E+JsLhbhi9rGOj4lHM8zoQX4SiNQhfWcxwC6R7WsFcx+RSqAY42TPKw
	 NDuQt/jymxs1uzaONQ41uhGU/t1cDCUdhXxz7GqEWWuNDvKyxEwjrHD1490jN93taPh4+
	 Wv6Nhwrdg7yoCtCa3OpzEPGNKiMCMZtspF/BArxyyORDeIlX+Ah5e2mDqU2qdGiCmed1i
	 3JyJDdvzagT1iYHAZ4+PKIFzvrS8h+7m5u7+xH+IYfHT6cHc91QLk/veP7fEoQMH42+XP
	 xP4E++R/XA3xVbjv6VJ8aU3ChzjVwI4f/cZn5pTeWmcsBVS0x96a/VTqAvUiM6vzdzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lamoQKYz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D78E1606A691
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 23:05:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lamoQKYz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99A621F000E7;
	Mon, 28 Dec 2026 23:05:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798499144;
	bh=isnGMsiJPGalq2+yuiw+W81rcaebGQZIpR/6dKqwaas=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=lamoQKYz/sV4mXShj92trWlyZfCBHoUC7flwReUZ0SQUf4HXicF/lWcNBdAoxv730
	 u5lcK14PB/Hx+VEJWb0y/WyLXaUx50goI4kteIcthiEWbEevdR2dPMCI7+fZn8uUwx
	 1TXSvMxbhutUuWvoNdL6blZjUsDF/W/hCaSW15/aOOB2THm3ukBKxmQ52L/1JtMax3
	 1NbuPtsYluReELCN+xbaYWEhRdry3Zhhs3pgG+Bj88ie3NGbjGOGoY/iOrm70fGNM4
	 ICQkOECjdxwgGNXcn11ZUQm+tNHMiUx0FcyMRBRo6ZTK/kyP3Wz6hKbBA2cfEwy3aP
	 4oNlNwJlJLYRA==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id BDD054363667;
	Mon, 28 Dec 2026 23:05:42 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Shengjiu Wang <shengjiu.wang@gmail.com>, Xiubo Li <Xiubo.Lee@gmail.com>, 
 Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org, 
 linuxppc-dev@lists.ozlabs.org, shengjiu.wang@oss.nxp.com
Cc: Shengjiu Wang <shengjiu.wang@nxp.com>
In-Reply-To: <20261218103217.3394647-1-shengjiu.wang@oss.nxp.com>
References: <20261218103217.3394647-1-shengjiu.wang@oss.nxp.com>
Subject: Re: [PATCH] ASoC: fsl-asoc-card: Exclude S20_3LE for S/PDIF
Message-Id: <179833437158.962067.2773671426398456039.b4-ty@b4>
Date: Sun, 27 Dec 2026 01:19:31 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1125; i=broonie@kernel.org;
 h=from:subject:message-id; bh=q3i/Vr7jz18par34UU5UvNnRLeMJkaZ9P4vEYvQRcS0=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKNXrs9apIr5ZfNqD4hLsJqvea0cWwS83puvdeL329iu
 5lSvCe9o5SFQYyLQVZMkSUui/tlfcnrNXwHF7bBzGFlAhnCwMUpABPR4WRk6PD8IK5xemNP74Uy
 2Zj2ygtPLbO5NP0WanbempGQtjgpiOGvoB83X1XePsmrpZPC9Z+cMkh/+yrL8OznVSmca92vRl9
 lBwA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Fri, 18 Dec 2026 18:32:15 +0800, shengjiu.wang@oss.nxp.com wrote:
> ASoC: fsl-asoc-card: Exclude S20_3LE for S/PDIF

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: fsl-asoc-card: Exclude S20_3LE for S/PDIF
      https://git.kernel.org/broonie/sound/c/bab809c3e077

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

