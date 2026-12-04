Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641854;
	b=hXixmK+l93l2V4tACmgKNRbjuEiUbyGZt+XH8gSx0cj8YMAm0KOT8VhKF5bryRAAmrVv
	 oVsOTpft63YG6AytWK3xd29yc9OvV03b9sZul+VCDYXRq+ZwEODpPclCrZl+5LQat/y/e
	 vJ3ExmowWfT7llyQFK/Ie9z1D2OZsFzI1dna1N5eJXrQG779pbvZ+ROjAFtylOvwZdfHz
	 mWtvTygbkegZXsKGbWdDd27REDaYkflZged0bTDXANCQJpqkAknXZyIn1xlZOfx0n10gE
	 gOIz54QGZoYrBbzQa3xk9VsgEPENEnntE3EIG3wsxcQMj82e1SBEDv6N/5A66vbvYFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641854;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Sx7fH+ClZAYYD9IZbm0WXRcxBELK2vNr42wr+4jwxso=;
	b=XULTOWMfpDuJey0HMZ4NZ1nI5bCj9DD0Px+/bFWqX1odkDaX+SWt78NjNAL3If6+9Llv
	 57hpScl5dovK4bXt5sGP8WbKfPbDhTUVMVAQjqjj0zlIJjbz0Wf49auRYuq+YgubT+zoD
	 QoZ2m4k1kToa5Je312rw2VsnrSkfljVme1UbG7T23EALjt0rf1qyhKjuRDyzahzprx2hV
	 pEbf3myYPeEJxjZf8e9t7cRI+tZnXX6knQ5Z3YmCW9c1WIkd7RimL6zirVDAV9e9BLUHF
	 i+IQgN9zoqWuqi0bpsKzTPqjQQXe+2Y2/2TVECqkaFnCuYSnpkaimR+Czz3xINwztMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YKW2cI8w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66D26606A31D;
	Mon,  7 Dec 2026 11:10:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YKW2cI8w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D7AB1F00936;
	Mon,  7 Dec 2026 11:10:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796641854;
	bh=Sx7fH+ClZAYYD9IZbm0WXRcxBELK2vNr42wr+4jwxso=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=YKW2cI8wMzC42GjmP+7HUwytbiln3l0+52l+ffTL8kSistPdycxuR1OLZShnlj1Ua
	 DWUmiziQHr5M02rWgGt1z6uX+d3Q5+4kbG6yDEeaNmSK3ITvnrCU8BR+eKqo9OM9aW
	 Add5L8yqgkVcqkGPwZqh57rNrr36AHx8ZfK9JIQ1PouDN/5Nrs39xluWN3o7OQjf3n
	 qgSLMJWKTHnq9CAst1a7mz8V9BO72593jryXxiPaH+Li0SILkFfvNO8nyJiNa6E5nm
	 xgsPz1Ui6n4c+2mpz1U8d8ySkSZ/ztYjNabAv+s9UJf6PwaVkILuoEYEaAiUsdETSs
	 h3snugu9PRSLA==
From: Mark Brown <broonie@kernel.org>
To: Richard Fitzgerald <rf@opensource.cirrus.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 patches@opensource.cirrus.com
In-Reply-To: <20261204130827.2363478-1-rf@opensource.cirrus.com>
References: <20261204130827.2363478-1-rf@opensource.cirrus.com>
Subject: Re: [PATCH] ASoC: cs35l56: Use RUNTIME_PM_OPS() instead of
 SET_RUNTIME_PM_OPS()
Message-Id: <179639622723.164407.380857549553365992.b4-ty@b4>
Date: Fri, 04 Dec 2026 14:57:07 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1158; i=broonie@kernel.org;
 h=from:subject:message-id; bh=Elz+vUMg2VLYfZbdwBjQxKlS7brL04oW59JZ44yRntw=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLFpliHV7FeyvHc8+JUdAvPks0xxXz+q3iNBO2/Fj3QM
 f2xMn5WRykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACby2J/hf218iv/qVPtDKWLN
 7GXsO5hSPhk8yl/+0j6BWYj7bcsVToa/4j+kNgusU/yrcFnFWyjKXFvT9irr3bz2TbaacurWCdt
 YAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Fri, 04 Dec 2026 13:08:27 +0000, Richard Fitzgerald wrote:
> ASoC: cs35l56: Use RUNTIME_PM_OPS() instead of SET_RUNTIME_PM_OPS()

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: cs35l56: Use RUNTIME_PM_OPS() instead of SET_RUNTIME_PM_OPS()
      https://git.kernel.org/broonie/sound/c/d2e32d1f338a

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

