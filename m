Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227688;
	b=kmkFk0V3cG2Dp3ROVRZMDNm6w40ugmYXdr7O7bPW8zWmAGzQFudt7OFxnQq8J6YzNHXP
	 96y81CEVYcZ1fKCEZbvlmOtpRexBGj6U4FuxBK5iaFVum/zh61DcZIhz9bR3evhfroPgQ
	 5PKQCqSDadnUxPBDroiMs7LpyPDL4NK+Z/Xq1OssSMx4elarpWcNJ9MibTcx+us0PJEEr
	 HffGBdBal2xhWaxoyVXdsRpIQEkp0HyjOcSZ4FvRBb7Tum+XHJojWTaiSFrVFE2NPt32H
	 DWg5xdYAm4SSBNR+Cqjnugh0Gb5oJO0/xjTbytkbmG5htkJNvmL+6d7ItFV9t/E4H1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227688;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=4977vK5gLBWL92UpJNIdLsvl5xduTpn0JP6NITUqhpM=;
	b=JVDt02LOQBW+qb+GE9TFGNygcJgTNHjUrLSjnUaUtbaAHU7ubVwRv8xV+QVHSrVtOuWK
	 mXWSPFfMy1nHqUW8uKHbwmUr1CRVYFPOLQskdQww5u1MFXIhqJX2K4y742BO7b0frSYWC
	 tSw39B7gqqDhiZyp6OoJ8q1XNpBbapkw824OBU8wTEI3WV1ZV/weBpYFCOpAp9V0A5DyF
	 gZMTdllxknN1zu8xFMhvVo8R4YXQvPm+2aq5CjrOQ/rJFUub+hTI39K2OuqtkIk1WtkC3
	 LqOU8LNyrT+8MZC2FXE7OTMzoT4zwHX54/1wo9L2HngghVeZvEwepxuEIIksSavCokw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZOhsZpMz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C4DE606A31A;
	Wed,  2 Dec 2026 16:08:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZOhsZpMz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F2071F000C1;
	Wed,  2 Dec 2026 16:08:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796227688;
	bh=4977vK5gLBWL92UpJNIdLsvl5xduTpn0JP6NITUqhpM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ZOhsZpMzOJbTuX3cE3ABsro6I2SI1U3K0O6CloFyJMVstsDpruMD5H4R3wdaujqWM
	 fyd4SDsSKKByVcYH4HAmjJ3zn1DTAjZUbBdIuiZ0UkUqPHW1FC6d1N8iuzAVwKtOY4
	 MmMozRfF65A1Xlt8sicXXjHm37tQvQikSooH9urhg9ej9nauwNtmHQI98tk5Jqqxht
	 JPK30Y6WNs2AquBiCFkzw1szbk7tBxw+ccO7arKIoq2hXoG1R79ZuqGmKTbsLVKBfL
	 xPxzslk1tCyWH31Vp/2sIV/7HR7c7KfkbRs+MBVh3Zs8DlS81Nfilys27+c6yHa5Lj
	 icn3489AshnHA==
From: Mark Brown <broonie@kernel.org>
To: tiwai@suse.com, Richard Fitzgerald <rf@opensource.cirrus.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 patches@opensource.cirrus.com
In-Reply-To: <20261202114333.816138-1-rf@opensource.cirrus.com>
References: <20261202114333.816138-1-rf@opensource.cirrus.com>
Subject: Re: [PATCH] ASoC: cs35l56: Add module parameter to allow factory
 calibration
Message-Id: <179621672897.5852.1002563918173912331.b4-ty@b4>
Date: Wed, 02 Dec 2026 13:05:28 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1152; i=broonie@kernel.org;
 h=from:subject:message-id; bh=Mh2rOhRa1aEwbYo+4HUEPhGKqYlO9gezLyD1j8g7+eM=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIFnFL+6byesc5L2H7PfpeLJr/ZGx2evuixvTU1W0dMa
 NKNFW4XOkpZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCR1kyG/1W1i/u3vjYyc7Ts
 4WA9bWoVePjwd/+7Sr7T/ZtX/6vc/IWR4aXo6bve+282/1gw893t17fdOQT17zX4rZJSr/mj4GC
 /mhEA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Wed, 02 Dec 2026 11:43:33 +0000, Richard Fitzgerald wrote:
> ASoC: cs35l56: Add module parameter to allow factory calibration

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: cs35l56: Add module parameter to allow factory calibration
      https://git.kernel.org/broonie/sound/c/d8d4f9e00b06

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

