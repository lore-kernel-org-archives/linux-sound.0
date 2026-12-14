Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797362732;
	b=Nl3c1Bek6W6AGWbKSPkGfhPcBApsKmZQ2X2OrTV2IbSRyQ2GfJ2P1hJpa4eEk+RUJ+yD
	 et1CtWbFucdiWnx/2m8yktfAZAkjfaCV2O3q4b3LKoeEha9V8gvmxK/nMts3fBxdCBJ3t
	 hO8Q7fi555FK5AizDDDltFWWabBYAXuRq7erY7DRAI4gOKmgA04lysduYKYfu4PeatF+b
	 aJhmMMdTJjBsV4bOIeqWRHDsH1zj/V0Hf2DwmVkkNU5DoHsdlXqWbQQlKHJLE84ANlfhg
	 trr1tGulaiSSPs71oO3WKDAWRWDCeIT9v0p4ueVqEqB3r6See/7eV4L/WGA2nHBWApA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362732;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=5d93l0faOBhRT5sANBGsdyuXPLY8rdFk0eJIBD6SXf4=;
	b=lAndANHK7r+MphY/Bc4bgmIqrPzRY2sLjb3t7lC8UNFtBk/nP3IV9y/1YuI4++DEjWQW
	 13zOJ81m3bt9favcEPRwPdkVsuNNpgrWW6a3xrTyrsie61Vys0YrDuh854lB/FeDv8f8q
	 coJySlc5SERTb6slzHWU5QfMgi+gjAsxNnNnQ7y5ZH4S9tnpNac2JrAncrpvzAMWsOyJK
	 mTNU09PwZQLkoEeXrv8NnuEvWRWJWx9yZAHRKjD82A8zkXjNaqgq8gb+7ikJ+Zq6mIGxF
	 WEnEUAxz9xAg4pI7g9Eoc1g9rJYf38GicwA84UH0Qb6Ype82CJGqpSqfsoxYbadTkNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WHj8qjbC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F8F3606A692;
	Tue, 15 Dec 2026 19:25:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WHj8qjbC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E7071F01568;
	Tue, 15 Dec 2026 19:25:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797362732;
	bh=5d93l0faOBhRT5sANBGsdyuXPLY8rdFk0eJIBD6SXf4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=WHj8qjbCZ/g8uETo1J9HPAxpTGEKJ00ILaIBi9iDAfyzaqGS7c83TsY9xEB5VNs1u
	 twSofEcxr6p1XuJ3MiEzAXkfaXADPE/DQ6XjmCI9JFuZuTfVOMU+qMqEQUJHCCnHG2
	 YO9EK+fS8Jo16EKeYX+HAdZjgKBfA73oNpC9q1rBxlyVmeWTNql76mnKEiDgT1zePG
	 PXnFBYXNo9wy84MMPkOzQCfaGT498XbA9LCaG789SqcVQg1lTrHyfjnoK5mPML5a42
	 MxHd+FiN0WcWfQ/wqwri8mYX96h4ZWbmyhMoURABfyTA82l4BXoi4hWbrdb94CJcfz
	 5bn+Z/mOBYlMQ==
From: Mark Brown <broonie@kernel.org>
To: Richard Fitzgerald <rf@opensource.cirrus.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 patches@opensource.cirrus.com
In-Reply-To: <20261214115518.175744-1-rf@opensource.cirrus.com>
References: <20261214115518.175744-1-rf@opensource.cirrus.com>
Subject: Re: [PATCH 0/5] ASoC: cs35l56: More preparation for SDCA Companion
 Amp
Message-Id: <179727936281.34690.2019086864407622157.b4-ty@b4>
Date: Mon, 14 Dec 2026 20:16:02 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1977; i=broonie@kernel.org;
 h=from:subject:message-id; bh=eLehlz5ItVL9hmo5oEiHPM4Lf1XyMsyXiz9CPOBUt00=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIVp2h2h54+PIXzB6dZQ2+h99Gdyju/bb0VOePu5+TDe
 v4Wbq5xHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZhIXRIjw7NvrDzzDFs9Aj74
 WT0+1XxJ4ZPg7keSkt1qCS3xoqzXeRn+e668494nnWX52qK2aZLs589GKresltw0f20gLHzj05x
 ePgA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 14 Dec 2026 11:55:13 +0000, Richard Fitzgerald wrote:
> ASoC: cs35l56: More preparation for SDCA Companion Amp
> 
> This series is a code cleanup in preparation for the machine driver
> hooking up DP3 as an SDCA OT127 Companion Amp stream.
> 
> The focus of the cleanup is to remove deviation from standard SoundWire
> DAI implementation, where that deviation is obsolete or can be replaced
> by existing helper functions.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/5] ASoC: cs35l56: Remove set_tdm_slot() callback from SoundWire DAI
      https://git.kernel.org/broonie/sound/c/0a49b4ffcb19
[2/5] ASoC: cs35l56: Use snd_sdw_params_to_config()
      https://git.kernel.org/broonie/sound/c/20c1531c1d55
[3/5] ASoC: cs35l56: Merge the SoundWire DAI hw_params() callbacks
      https://git.kernel.org/broonie/sound/c/b391ef03ccb0
[4/5] ASoC: cs35l56: Rename SoundWire DP defines to their SDCA terminal names
      https://git.kernel.org/broonie/sound/c/7fd4a20de9ce
[5/5] ASoC: cs35l56: Remove symmetric_rate on unidirectional DAIs
      https://git.kernel.org/broonie/sound/c/e3fceed2b9d0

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

