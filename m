Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797029535;
	b=jE8Qq2MHA8Q9U3bJnAcxziZ8ykHyut2Vuc18AqW+dPZO8pxegNX7BTxWfjhleq6aq6+q
	 5KKKlXcyQ7KJYt9WuaLog3BP69dBoVTY30pEuRwVI2V3tYq4dynllJKy9d678gy0AVItf
	 iRL5eDAm5UyIaFybF6RMfOqKtDOLDmej+YgT5lvshYsinSW5M+fzYqXVvnXTDEAujTQdM
	 A7+Xe3wi24q9QomoiJnVH/pxG6Od1aH6O8p5gq0BQoOD+5QUAGc2Q5+8wX+30Hisyytgq
	 pi95DmdwxoaMl4l1vT3T6vv8lAc1RV+2hbxq233WfE0lSsQgJEnH8JQKq4htTf+FCfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029535;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=lbMH8W3vqYqCUIXDlJOO/GsMOfYn0lf/LEplcV71xOE=;
	b=JOd8z0aVRFuuh64X+ewQe9x0LCLlo40dou7S0sWE4IP/2XibO4JGWCknp2KsvasMoI1h
	 rAVYhXKK+H5/DhLR9M148C6c8SjTrxbq0vZ6E3uy7ZQS6a38RR+7BWy6A4+Qzrv5V0qdX
	 w4CaSVRd1CoUp0tvIw/z2ipI8Gh4vInnWNE6PFRYAUTCpiezu/fBRvV6N5R9WkC7+wQK9
	 qm/I5SkpUvd7Eegz34Ib+MC8HmPOR0BeuO05FmSA+Yx6LZemqEGKbPlMP71G1jiBM5Yqt
	 Jdv4o4NmHG1mBCris0QGZA1WL7m4dch5y0M8vLf/Viws9wJROo02u1YZDDSybja6dJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VoHvohLq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85AB8606A31D;
	Fri, 11 Dec 2026 22:52:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VoHvohLq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15F6B1F01562;
	Fri, 11 Dec 2026 22:52:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797029535;
	bh=lbMH8W3vqYqCUIXDlJOO/GsMOfYn0lf/LEplcV71xOE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=VoHvohLq32cknSqNvyza63dA2N23Z6I0cHOWhAnYUZjzLGsXt4+AAbKl7Tej4Zel/
	 6Up/kizZqJv6UrLSKWgsiCETrluBtW5RoKajdZluojCHPDvaUFhLHCZfJISFrvUWh/
	 a/MAWwWXUmbpRTERv2EHwIascQpBJfBhTe5QdyxYMrvyQbXiT8u+kbBxkRuhgcCgFG
	 c6qhVRZCLxym7uTgMMgpweR7PADz4MZPuXf71XjXRQL6lsbh0fGdCZ3boYud4rbzWQ
	 VKg0+ZtM6WpvLj7xl2KeGffUKWSLLLjwBaL/2kvfDdTJUS/xZSs8RlBINEM0CSi1fz
	 pLua+6Mev1iLg==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 37CC6369EBE4;
	Fri, 11 Dec 2026 22:52:10 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Charles Keepax <ckeepax@opensource.cirrus.com>
Cc: lgirdwood@gmail.com, yung-chuan.liao@linux.intel.com, 
 pierre-louis.bossart@linux.dev, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org, patches@opensource.cirrus.com
In-Reply-To: <20261211113925.1155794-1-ckeepax@opensource.cirrus.com>
References: <20261211113925.1155794-1-ckeepax@opensource.cirrus.com>
Subject: Re: [PATCH] ASoC: sdw_utils: Add support for Line In/Out jacks on
 cs42l45
Message-Id: <179701088183.1909172.14598514533480049885.b4-ty@b4>
Date: Fri, 11 Dec 2026 17:41:21 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1142; i=broonie@kernel.org;
 h=from:subject:message-id; bh=PKAGxO2Dh15lyCpyrha9jKswKyKag6xXHBMs4kMJaMA=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJl6mYd2duayne0Qe/jlKP/D3f9m73pv0mmL7uT0uL3B
 XyXWtScO0pZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCRPT2MDGeXZRdvF565hJNP
 k/3WkUa3RzETWfas1XjbHC8jUtDJGs/wP1yq0CSsMLG5pfPT9OnJjDuLnm/N1X0u9Wntzy0LOzc
 v5AMA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Fri, 11 Dec 2026 11:39:25 +0000, Charles Keepax wrote:
> ASoC: sdw_utils: Add support for Line In/Out jacks on cs42l45

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: sdw_utils: Add support for Line In/Out jacks on cs42l45
      https://git.kernel.org/broonie/sound/c/9a871be8288c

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

