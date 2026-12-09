Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902597;
	b=suIFiQWViAJS/byPf3Id0G7I/LrmgLS7QZLGlI70Q66alXGvhaOtkzFg1PFrt48LTYGV
	 kG966QXJ7dyF6kVWgvQc5qgRUlNRjokBoG0Pre5jW0mjpmuvT9b+dDS5wB2fOkl6NhG4/
	 NZZAsLAvUcG6fTvEUQmQv631tq8Z5EQ9nAo3rjS1izP6f16HRRpZTg3Jspa3UGMYSjA7O
	 r+DDP3jr7dB+8FUzmFBAkT3gLdhORfBD85M6GHSCZQR+FYlT2/fJbfmj3wRPq3Z3VvVRy
	 S7l7QK6yMSIstb3YbuiY7DhzZ36nRKrBPCu1c/L4MizCNnuwN4hq0lgspD/pvaROKMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902597;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=7oA7lHgRXhEyEYqL4isxx6ket6YGPl+A+jK+GFsiTSk=;
	b=kVctzEmTuWLHzjfdOmf5m786JpPrhz9e8ot7j3NkViNsPgsavJMysBRCSjQpLRd7uxWR
	 cqh6vhXujPkJeLPHKFps17f4p7MYQhCaA/+5BcbI9Exz6SNrJmxVRa7z0noyL+77saLBv
	 J5Jj6H8UGsHYXpx0kskbn4M2OIoC6BEehqQ6H92irOzRR1dSZ1MF+cazwC1zyEDZHleBB
	 r9Pds+Z3vjt0SIMD8JtzaLYF3mXqdlQhAbNRc/6BO5ZRLZsmE+YJIMZYPQ2T3ubTT+fiE
	 OWTAb7FSmNerbuuZnWj3rioLEV9J2qL4bmKwORIxZtR3hVlPQupQO0joVf5TO2n5JdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OfGMm4Pd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90EFF606A68E;
	Thu, 10 Dec 2026 11:36:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OfGMm4Pd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 120911F0092B;
	Thu, 10 Dec 2026 11:36:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796902597;
	bh=7oA7lHgRXhEyEYqL4isxx6ket6YGPl+A+jK+GFsiTSk=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=OfGMm4PdhMfVgT0MrEQR5EPyTR9Z48qdsgAYfWUEo3PrLpFVlJvQaeTpumo4kip9d
	 7XoHHqfVbWBrM5Vjf3uUz+SapzFFjKsDc7MCv1KCyUTC/Yzm3oDRJsbdt928kV4h1Y
	 JsYw+iObDgPBMv6ha+NmvDbYPzut0hUesOqSA+RB3L/NoKbBK3JtpBcvjgJmY04l1+
	 9qp94PMJLDpJF7wfTdCHHbZ1BURNuO2AonVZeUQ0BQAUsY+tckLXpgkc6D/+BCuzGM
	 +s0UWCLDKbhVQkU24OAGbHybqCr/3eomZq29yIebrOUWLf/XE7ZPf7fBZaxJt5Wxe9
	 nsHFHlR2PagUw==
From: Mark Brown <broonie@kernel.org>
To: Haowen Tu <tuhaowen@uniontech.com>
Cc: lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com, 
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <BE10026BE8A8E412+20261202030932.2673173-1-tuhaowen@uniontech.com>
References: <BE10026BE8A8E412+20261202030932.2673173-1-tuhaowen@uniontech.com>
Subject: Re: [PATCH] ASoC: ak4619: Turn off DAC de-emphasis when disabling
 it
Message-Id: <179685749617.65207.3395493699060679817.b4-ty@b4>
Date: Wed, 09 Dec 2026 23:04:56 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1127; i=broonie@kernel.org;
 h=from:subject:message-id; bh=bfI9dNAER3snZex/XcXdk9yHzQ9i57ZyX4T1IRhWRr4=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKl+g7l//50vYNVtvDk7yxBrU8H/725HJk853d8++HqP
 9OCr4WxdZSyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAiNu8YGb4di5o2fWJYYsmj
 xxc+iKUHRqm6vD4aX3rh3cwrhziPzm9h+F8j/TelwVml2MN0bUDasclpZQvetq+za75ps2uyCnO
 +MC8A
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Wed, 02 Dec 2026 11:09:32 +0800, Haowen Tu wrote:
> ASoC: ak4619: Turn off DAC de-emphasis when disabling it

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: ak4619: Turn off DAC de-emphasis when disabling it
      https://git.kernel.org/broonie/sound/c/0748f1928286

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

