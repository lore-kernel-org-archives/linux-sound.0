Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648127;
	b=Zfdj4cRZ0IlbMtsVMFkn97qUDw/0r2poaQR2sS8OLPYoYfNXhIbg6OrNCrPRE65Ja58x
	 REpguecOJ/93lIlyBIRVLUJI1cJHLskR0u8PcajQIwewsfn9YJ1F2sAbxwMPexFMqulb3
	 14b9KUeUICHCWm/v5yRzdvxp4jkbZHc1yInmURJhvNWXjGT1XLB6oZ4x8SKjV6+zNIG8y
	 kZnTYHkSmDldWH0ftzHmHX2jXRqpN9Uxz/AHESGwGHxmPBivVICEtmeTmCQUxjdA07XP0
	 ikXyNOHnpQ+MrsUnomrP6rPxUhcJ0f0oQwwQZCVPKlsb+U+reGJqlQVfSteAUMeC9Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648127;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=kXFx5AuVFXR/47Yst9RnQJ/w0rCrmqSUyQugPcl5x0M=;
	b=pRt0i4qNISlbIHl0fr32rc3mqmU8VSe9rNATLpUPqWEBb3QCTuzi4fkN8gRc6xB/J6aQ
	 4kPCBypWa0NL+Zg8FPReW87ZBFZetaveOjWQQaXraDUZbaFcxVa2PSWO87UscueH9pUTH
	 g5NCrsVemOaeJuan6iH44KHViLktw3eSe9B1+rIoNb5dWXAP1bqaEzi/5ErgeYpUQryz/
	 yGj+Cxq6zn2iFeu8fmoxYYVdYwKbKDhq0SjQDqV19rQ5FVKupy+Q5SBLrmGIXySHgGieT
	 gRQZht7X8yG6dFWU8EbA3rYp/xfwR4ixCUQx9VOSBo+tR2KwCCv9CRUc2u6FBtVWy9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BiPdWW0e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0E26606A31D
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 12:55:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BiPdWW0e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45AD41F00936;
	Mon,  7 Dec 2026 12:55:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648127;
	bh=kXFx5AuVFXR/47Yst9RnQJ/w0rCrmqSUyQugPcl5x0M=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=BiPdWW0er/tSk5ZynpgXVbR1i7mz6kBszs1KtHOgqoPmiK+uGZLprcWPRQz6otdsl
	 FYmo3XrWtRi7tK8outC/ROmAGEr3FHsf74qlaPrcFvcYjCkdVHB5tk7Z/Xi8jxiPfZ
	 m8lLIAp3F721h6Kd2HXLnFnYvpPGqh6rPVmHVwg/bPL3hhzrA4ajcYH1qsyNegS8wY
	 A4npjw64q4jXi5l4jAFkQzCj4/jZCDjp/Yj1w0drdwILbj5fR6NpnH7AhmkqRxWZSl
	 RQ+E780Hpr7pppabbhLZDIQObY0OK0CxRXSvQO/0C+cYV9zdSsxgxRU0eH2A0uIh1Q
	 bjs2Cs3tDXmJg==
From: Mark Brown <broonie@kernel.org>
To: lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com, 
 kuninori.morimoto.gx@renesas.com, 
 Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261130-7242f82796-u03-0@mail.sdu.edu.cn>
References: <20261130-7242f82796-u03-0@mail.sdu.edu.cn>
Subject: Re: [PATCH] ASoC: ak4642: Release the output clock provider on
 teardown
Message-Id: <179641010314.164407.4459471257939287587.b4-ty@b4>
Date: Fri, 04 Dec 2026 18:48:23 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1136; i=broonie@kernel.org;
 h=from:subject:message-id; bh=ReCjYQ7C7cbtUqGT0G4ZgQcOpj7zPc5uoT3QJA+0J4E=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF1uzZUpUr2fyx/ZLD236jRW6m3ey71sjnPhU+ZtkWf
 NtR3GZpRykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACYyoYaR4cJMT/sV8d97uG+z
 q3frr9s7dXb0pHC/7auX9m1vOaH0NZ7hD7crQyjPi+MrxMUvbp3Ps/hYt/lcg8kbws09++u5Noj
 ycgEA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 30 Nov 2026 00:28:23 +0800, Guangshuo Li wrote:
> ASoC: ak4642: Release the output clock provider on teardown

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: ak4642: Release the output clock provider on teardown
      https://git.kernel.org/broonie/sound/c/aea588b18cd5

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

