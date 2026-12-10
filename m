Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942372;
	b=jGEN0TJpz5K3kMw3U7H4+Tlhho357b3gsVXj+VgU4Kq8DPFC6uoK6IE521kdyDxVw5YI
	 wMnyBKU07WDAjVJAOr29eZ7DiRQGK1CISEt14/NHGEGq434Ftzho0RevluApxD1WIyKmA
	 /+cIWRuuc9H7xe4l5nz8pABgHDpLvV1lQxdCxnixcoSh+agb2A9QF832cZRfiI66jtFl0
	 a5yWQWxhPB7zhTpEL0zQftHKjR/Lkvh2NMlAoIxmkJRSjZ2lH8KNg3+xONvnaxTnUfzYj
	 49aKhFNNnWAl/1xYQDQAagE1qnBOnanVezd2w++I1LTWwu64/Lkq6EqTyXVL+OeGhTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942372;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=bjXDuaQKDgrCNKciLLRYyJ0hfBqrH8fZcugE9bxXSs8=;
	b=Ei1kLYvFLexA+omeOy312BdhbDtSdwMZkDB2HK6N9Ccc8Svo8UPCG2ACXfi7i47qiIl/
	 5ghu+o5/1Zst+YzFYacve4TRQTohxR++9Ya9tCZSk8bjhbHEWwG4i11RKIpVIamSvRcOs
	 cG4YoOUHHZHSSnrmrryJKwGIc/kWYsZxNuZOfu64NOyZl07SZsWWTxAimreMeMZHquhD8
	 p3qV1WXHcwGs7szJic7/2t3sj4lF40Sgj4jvbbGltCabNBdwh7AwrMjTVH7wnY7UXjlpW
	 DWIfChpkmEOp+b3D3sC9jkC1T5CA+YmgHC4o7jAdoGrNA3z7kxuJMYbEhJJdNwMyDRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T1DnYgX7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 542EA606A32D;
	Thu, 10 Dec 2026 22:39:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T1DnYgX7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 900641F0092B;
	Thu, 10 Dec 2026 22:39:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796942372;
	bh=bjXDuaQKDgrCNKciLLRYyJ0hfBqrH8fZcugE9bxXSs8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=T1DnYgX7YqTHRAXL/+Pd3D/fwc+4JQ8dHi648qszT4EQhAAjtTNZ5KIr64z4dctcx
	 /GKTaaxd9307rRqkA53RhuJyqnEsv86hpPSkWdeOiPIirpXfo3f5ZYR/TNl+6TYrcH
	 nNXH7twNMAhywZAxxN7k8tsXJwkqoWdbi3aX4+m6qzqCLQpcDAKrkmvS+S4xynqBEw
	 5jm318CBH6AeF3kX2LSltmwLG4/mu1eGtqUSP4qbIDJD/eRzQPLnqur8oaVGbQu4if
	 2IuaDnPY8Sr2sWwdvXatg1kNd6HkOyVVuFGpEWqPLELuYnulotrlE+RsUSf3OSWaok
	 TQ07jchYvE9TA==
From: Mark Brown <broonie@kernel.org>
To: Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Vinod Koul <vkoul@kernel.org>, 
 Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: Bard Liao <yung-chuan.liao@linux.intel.com>, 
 Jaroslav Kysela <perex@perex.cz>, Liam Girdwood <lgirdwood@gmail.com>, 
 Maciej Strozek <mstrozek@opensource.cirrus.com>, 
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, 
 Sanyog Kale <sanyog.r.kale@intel.com>, Takashi Iwai <tiwai@suse.com>, 
 patches@opensource.cirrus.com, linux-sound@vger.kernel.org, 
 alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261208134543.76920-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261208134543.76920-1-srinivas.kandagatla@oss.qualcomm.com>
Subject: Re: [PATCH v2 0/2] ASoC: SDCA: PDM data-port terminal support
Message-Id: <179691961429.176092.17801189284692629588.b4-ty@b4>
Date: Thu, 10 Dec 2026 16:20:14 +0000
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

On Tue, 08 Dec 2026 13:45:41 +0000, Srinivas Kandagatla wrote:
> ASoC: SDCA: PDM data-port terminal support
> 
> Leftovers from the v1 series [1]. Patches 1-3 landed via
> sound-fix-7.4-rc1 and patch 5 ("soundwire: stream: skip bps mismatch
> check for PDM streams") landed via soundwire-next as afd88e7ad781.
> What remains is patch 4 (the sdca_asoc_dai_is_pdm() helper) and
> patch 6 (the SDCA class_function tag that uses it); reposting the
> pair so the branch can pick them up.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: SDCA: add sdca_asoc_dai_is_pdm() helper
      https://git.kernel.org/broonie/sound/c/eaba8a7e396c
[2/2] ASoC: SDCA: class_function: mark PDM data-port terminals
      https://git.kernel.org/broonie/sound/c/d43ae3ee0a10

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

