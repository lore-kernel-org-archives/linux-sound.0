Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828644;
	b=WhBH31/6cSfOo8cBnwC34/K1JstnKrAvScq1cCdEgcC9gnxxRyPu7plWOhVwFLz7Clbw
	 9enONjD78AtRxJFoHAVs+byST2CPgImFN51hO3t4qVqtSAWSxngDlb6gaG426AQZ6Of/k
	 muYsOAO8RLbkKCDHFK+t789Hct19+rltB7L7RnQdVzQaDDH2u6y9/TxOw/Gp6iB6v7IjA
	 22cx+tP2y1n/qHhdnQ7HjoDvHbm/e9sKScWHuGx3nrW1WJ3No8cpkWI5k0zT6eBY+WKla
	 d/9TvEP80TS445gObtF+lkOqyjoaTnFPWXD1OFIvXAnkja3VLcm5XzAcgZ3x1VkTEyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828644;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=HvMzJXNklTQUtpFRo4SnkU7h27xoAFKsEdBdQGtFliM=;
	b=XmvH0CpYhpjWK1ttMDaTtNAUE9onB/Af2X5zaaQFC+ViVfGZfskJoAOtMgRtQWx8CbD3
	 hbj5zn1ZmZtYIjW3grc+zsRl+DuRTezVtwZ9BwJcyIp/4VsfUZgKd6FKFwOoBuYtRwMYm
	 nraKESNdQzJhK+kdV6aU+wZBdqSKUxbgIrNlVShTlaoLx4mjb//npIuWJEIMmxyIawj7F
	 WtWgdawE728mZqZ+vGmPQhNsT2p6SYQzUt3lwtIJZTjF39CBxnI822dUOvhBdzlI7AdOm
	 8pmxFobx0zLPWxdZ5Z1I9BuEpT6TQXIn0igwtDncv3lGb21f3fgRD8hAGhiHXnAgb7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MJweohfP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC017606A31D;
	Wed,  9 Dec 2026 15:04:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MJweohfP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB5CA1F00936;
	Wed,  9 Dec 2026 15:04:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796828644;
	bh=HvMzJXNklTQUtpFRo4SnkU7h27xoAFKsEdBdQGtFliM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=MJweohfPsz2ReirwcJ5EcUOvf+Pq9Vkf4qYrSX9d2f6KPGREINpEKPEI0Dm83CRpC
	 /xmb9Hfp54g5/6hec3UF2ERlnfsqLr+UFPArxdJaBJ7wzVwUn1K9cqq2gmwXLSOcRN
	 LgBS1TS9/bVTA2V5GsyLS4bcXRO8YKw+hUA+GWzFOHdxttpUl4bRW/6bh0csQ3xDGJ
	 dMQjxcZRFQe5AjIz9SS14bwrBH7yuGS7ZH0qIhyKh74y2ix5hSjj4RJOutSEFsqgSX
	 puWghSBJcJXiD9N7nl+GcWM5T+vrZ/LPRBRnwBSivXHm0RNbXGdGq26sr0FiRDnon7
	 xyFiHFoNWvZOg==
From: Mark Brown <broonie@kernel.org>
To: Richard Fitzgerald <rf@opensource.cirrus.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 patches@opensource.cirrus.com
In-Reply-To: <20261209114841.1379634-1-rf@opensource.cirrus.com>
References: <20261209114841.1379634-1-rf@opensource.cirrus.com>
Subject: Re: [PATCH RESEND] firmware: cs_dsp: Split coeff block header and
 footer into separate structs
Message-Id: <179682551561.65207.6341041299480711116.b4-ty@b4>
Date: Wed, 09 Dec 2026 14:11:55 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1174; i=broonie@kernel.org;
 h=from:subject:message-id; bh=bFO6hqbRnom0UL4oU7MwPVF+o/6wwlvbu1Bdz8gbh5U=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIlcx9WvlGxiTpx3y9mYdDMNGb2hfnVLLFGLA9L4g6v+
 5AdcV2wo5SFQYyLQVZMkSUui/tlfcnrNXwHF7bBzGFlAhnCwMUpABMR1GdkuJ28fqN34o7ITavf
 BVpxh/VeXub+QfTK2huNClf+9pSpXGBkuHFL36zIpzJkrjNbs+O/B39mdXzoT14pzZ8+1arl19M
 CbgA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Wed, 09 Dec 2026 11:48:41 +0000, Richard Fitzgerald wrote:
> firmware: cs_dsp: Split coeff block header and footer into separate structs

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] firmware: cs_dsp: Split coeff block header and footer into separate structs
      https://git.kernel.org/broonie/sound/c/6b1ea5f01552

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

