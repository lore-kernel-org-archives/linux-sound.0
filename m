Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667550;
	b=RULESky5lVveszOfZQFrA5VusIDrVbBUCJ1xtuRuDyiXN71xyBya1rz3mNvkYM6hpO/O
	 5FJZdnI9v0xLMdtIGxn70zxt5RY9j1CcxM5S7p34lwzWZnEQxeh70T0lepuDF1LlAJX7y
	 Y4UNqUrLlV9W5jM6gU1jTqELDYcCSuDv0Fp/wLjOgSENXYbk8oBPr3CBl+bxnFZTXblZF
	 LtpMHudz/ODYGXBip/tVaEwGV5feRqogCYsKzYauhOMPCqRdIEqYAsdQlLUUoI4AYp0m6
	 KIKkyFSKmmIr3RUJ/fhErjTZ6wxyEK+SEhVlt3yol2T2EF1WhuI/m1fWHhwS51Wsj2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667550;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=4QuL57kue+VO7JM1wVy6mshRaDdBuI3b9XTzlJw7ND0=;
	b=Lm9AQw1SKe/fpRU3AFEDmRZ8flXye05AE6KkBmKFMmtSQ3ibdoQC8tlEce7l3YB/bvly
	 V74nyN6zAsz+q9uKBW6aKoOxC6J7t8qZIrF3nrhnsAbn2wsW9lZgNMBqpz9CQRTPSGHuV
	 wl1bQv+QKJZJXvzkwx+VDuF0fLPQGyEsu/OH4MS1qK0dE4z0fgBHvKvxoUwPkIXvA7V8y
	 ldSMzn/Qz4xdV0E5NKc2lYD9FUZj7LdMUErmhXWQHe/rYVmcpHKDH3f2N8VKXb3tyQFv1
	 nQeqASjYUE+1bX+bgg5az/c0QuDPi6toi4xc90YvB8G1/piTcZsb7gbeFKL3YuiccOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GxwXb5kC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B422C606A68C
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 18:19:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GxwXb5kC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDF291F00A10;
	Mon,  7 Dec 2026 18:19:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796667550;
	bh=4QuL57kue+VO7JM1wVy6mshRaDdBuI3b9XTzlJw7ND0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=GxwXb5kChBeX30iK4mU92YcdLDR7ugbw5JUGs8C6XBEkP6XNeN3hWrKiwQ4nzhhxD
	 0iD5JwbhwG9vDoaWb4X87LNZ/A5nB8HwnoRD8TTfRwXjYRzTVhoqrAS8izv1og4rhN
	 HMXQ1Bq/XkKIPcQTVlxX8AxZ0haxJdPqP/h1vWajxl3K3pC718tscTNEclUUNm8Z7a
	 qJpU+/l42X46uMoGPibV87zMN6rvqQWZvqZ0sjduzhkoB3s0o7aUf+QXAx79etmBWt
	 0HV2glulXMcERCWyME9WuHfOTb+MmSRlvPOtD+TEk2MgNNZALdP3WLydqV1fMUSVnr
	 owIJ59XTwtkwQ==
From: Mark Brown <broonie@kernel.org>
To: Shenghao Ding <shenghao-ding@ti.com>
Cc: tiwai@suse.de, 13916275206@139.com, perex@perex.cz, lgirdwood@gmail.com, 
 linux-sound@vger.kernel.org, baojun.xu@ti.com, k-lu@ti.com
In-Reply-To: <20261205064605.511-1-shenghao-ding@ti.com>
References: <20261205064605.511-1-shenghao-ding@ti.com>
Subject: Re: [PATCH v1] ASoC: tas2781: Add TDM detection status to
 calibration status dump
Message-Id: <179665567498.222727.3589272210701421489.b4-ty@b4>
Date: Mon, 07 Dec 2026 15:01:14 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1151; i=broonie@kernel.org;
 h=from:subject:message-id; bh=7hV2n9Ii+oz0tfYBN1zitt9Og5yamOhGFLCQjvqrDo0=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLFfsx2dDnyzE/r9emJ7CdnOxj+0t/zt/vd7surdyx4z
 qP+zbJlZUcpC4MYF4OsmCJLXBb3y/qS12v4Di5sg5nDygQyhIGLUwAmYtXK8N/zHMsxp5YX2iZb
 0zd4GYjbHA1RUAqumb7vVN+CD9NKZPQY/lns4NKPSPcw8sv3D6teHLN8vd5JBpZnp3PTFromnWw
 LZAcA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sat, 05 Dec 2026 14:46:04 +0800, Shenghao Ding wrote:
> ASoC: tas2781: Add TDM detection status to calibration status dump

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: tas2781: Add TDM detection status to calibration status dump
      https://git.kernel.org/broonie/sound/c/949040f170e5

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

